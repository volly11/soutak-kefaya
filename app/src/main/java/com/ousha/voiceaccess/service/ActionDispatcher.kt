package com.ousha.voiceaccess.service

import android.accessibilityservice.AccessibilityService
import android.bluetooth.BluetoothManager
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Path
import android.graphics.Point
import android.graphics.Rect
import android.media.AudioManager
import android.net.Uri
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Bundle
import android.provider.MediaStore
import android.provider.Settings
import android.telecom.TelecomManager
import android.view.KeyEvent
import android.view.accessibility.AccessibilityNodeInfo
import android.accessibilityservice.GestureDescription
import androidx.core.content.ContextCompat
import com.ousha.voiceaccess.engine.PhonemeNormalizer

/**
 * ActionDispatcher — PLAN §6 step 7: turns a [ServiceAction] into the real
 * Android call (node action, dispatchGesture, global action, set-text,
 * magnification, device toggle, dial).
 *
 * Resilience rule: a node action that returns false (stale/recycled node,
 * action unsupported) falls back to a gesture at the node's recorded
 * bounds centre, and a gesture that cannot be dispatched returns false —
 * the router then says so honestly instead of claiming success.
 *
 * Undo/redo: Android exposes no node undo action, so the dispatcher keeps
 * the previous text of the last set-text on the focused editable field and
 * restores it (best effort, documented — not a system undo).
 */
class ActionDispatcher(
    private val service: SoutakService,
    private val screenReader: ScreenReader,
) {

    sealed class LaunchResult {
        data class Single(val packageName: String, val label: String) : LaunchResult()
        data class Multiple(val options: List<AppOption>) : LaunchResult()
        object None : LaunchResult()
    }

    data class AppOption(val label: String, val packageName: String)

    // ---- Undo/redo memory (best effort, see class doc) ----
    private var lastTextBeforeSet: String? = null
    private var lastUndoneText: String? = null

    // ---- Node clicks ----

    fun clickNumber(n: Int): Boolean {
        val node = screenReader.nodeByNumber(n) ?: return false
        return clickNode(node.node, node.bounds)
    }

    fun longClickNumber(n: Int): Boolean {
        val node = screenReader.nodeByNumber(n) ?: return false
        if (node.node.performAction(AccessibilityNodeInfo.ACTION_LONG_CLICK)) return true
        return longPressPoint(node.bounds.centerX(), node.bounds.centerY())
    }

    fun clickLabel(label: String): Boolean {
        val node = screenReader.findByLabel(label) ?: return false
        return clickNode(node.node, node.bounds)
    }

    fun longClickLabel(label: String): Boolean {
        val node = screenReader.findByLabel(label) ?: return false
        if (node.node.performAction(AccessibilityNodeInfo.ACTION_LONG_CLICK)) return true
        return longPressPoint(node.bounds.centerX(), node.bounds.centerY())
    }

    private fun clickNode(node: AccessibilityNodeInfo, bounds: Rect): Boolean {
        return try {
            if (node.performAction(AccessibilityNodeInfo.ACTION_CLICK)) true
            else tapPoint(bounds.centerX(), bounds.centerY())
        } catch (e: Exception) {
            tapPoint(bounds.centerX(), bounds.centerY())
        }
    }

    // ---- Gestures ----

    fun tapPoint(x: Int, y: Int): Boolean {
        val path = Path().apply { moveTo(x.toFloat(), y.toFloat()) }
        val gesture = GestureDescription.Builder()
            .addStroke(GestureDescription.StrokeDescription(path, 0, 80))
            .build()
        return service.dispatchGesture(gesture, null, null)
    }

    fun longPressPoint(x: Int, y: Int): Boolean {
        val path = Path().apply { moveTo(x.toFloat(), y.toFloat()) }
        val gesture = GestureDescription.Builder()
            .addStroke(GestureDescription.StrokeDescription(path, 0, 800))
            .build()
        return service.dispatchGesture(gesture, null, null)
    }

    private fun displaySize(): Point {
        val wm = service.getSystemService(Context.WINDOW_SERVICE) as android.view.WindowManager
        val p = Point()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val b = wm.currentWindowMetrics.bounds
            p.set(b.width(), b.height())
        } else {
            @Suppress("DEPRECATION")
            wm.defaultDisplay.getSize(p)
        }
        return p
    }

    private fun swipePath(fromX: Int, fromY: Int, toX: Int, toY: Int, durationMs: Long = 300): Boolean {
        val path = Path().apply {
            moveTo(fromX.toFloat(), fromY.toFloat())
            lineTo(toX.toFloat(), toY.toFloat())
        }
        val gesture = GestureDescription.Builder()
            .addStroke(GestureDescription.StrokeDescription(path, 0, durationMs))
            .build()
        return service.dispatchGesture(gesture, null, null)
    }

    fun scroll(nodeNumber: Int?, direction: Direction, toEnd: Boolean): Boolean {
        val node = nodeNumber?.let { screenReader.nodeByNumber(it) }
        if (node != null) {
            // LEFT/RIGHT have no int-constant node action — they are
            // AccessibilityAction instances (API 23+); use their ids.
            // Unsupported nodes return false and fall back to a swipe.
            val action = when (direction) {
                Direction.UP -> AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD
                Direction.DOWN -> AccessibilityNodeInfo.ACTION_SCROLL_FORWARD
                Direction.LEFT -> AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_LEFT.id
                Direction.RIGHT -> AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_RIGHT.id
                Direction.FORWARD -> AccessibilityNodeInfo.ACTION_SCROLL_FORWARD
                Direction.BACK -> AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD
            }
            var ok = node.node.performAction(action)
            // «مرّر للآخر»: repeat a few times (best effort, no sleep on
            // the main thread — five quick scrolls reach the bottom of
            // most lists).
            if (toEnd) {
                repeat(5) {
                    if (!node.node.performAction(action)) return@repeat
                    ok = true
                }
            }
            if (ok) return true
            // Fall back to a swipe on the node.
            return swipeOnRect(node.bounds, direction)
        }
        // No node: swipe the whole screen.
        return swipe(direction, null, false)
    }

    fun swipe(direction: Direction, nodeNumber: Int?, fromEdge: Boolean): Boolean {
        val size = displaySize()
        val node = nodeNumber?.let { screenReader.nodeByNumber(it) }
        if (node != null) return swipeOnRect(node.bounds, direction)
        val (sx, sy, ex, ey) = when (direction) {
            Direction.UP -> intArrayOf(size.x / 2, size.y * 3 / 4, size.x / 2, size.y / 4)
            Direction.DOWN -> intArrayOf(size.x / 2, size.y / 4, size.x / 2, size.y * 3 / 4)
            Direction.LEFT -> intArrayOf(size.x * 3 / 4, size.y / 2, size.x / 4, size.y / 2)
            Direction.RIGHT -> intArrayOf(size.x / 4, size.y / 2, size.x * 3 / 4, size.y / 2)
            Direction.FORWARD -> intArrayOf(size.x * 3 / 4, size.y / 2, size.x / 4, size.y / 2)
            Direction.BACK -> intArrayOf(size.x / 4, size.y / 2, size.x * 3 / 4, size.y / 2)
        }.let { a -> Quad(a[0], a[1], a[2], a[3]) }
        if (fromEdge) {
            val (fx, fy, tx, ty) = when (direction) {
                Direction.UP -> Quad(size.x / 2, size.y - 10, size.x / 2, size.y / 2)
                Direction.DOWN -> Quad(size.x / 2, 10, size.x / 2, size.y / 2)
                Direction.LEFT -> Quad(size.x - 10, size.y / 2, size.x / 2, size.y / 2)
                Direction.RIGHT -> Quad(10, size.y / 2, size.x / 2, size.y / 2)
                Direction.FORWARD -> Quad(size.x - 10, size.y / 2, size.x / 2, size.y / 2)
                Direction.BACK -> Quad(10, size.y / 2, size.x / 2, size.y / 2)
            }
            return swipePath(fx, fy, tx, ty)
        }
        return swipePath(sx, sy, ex, ey)
    }

    private data class Quad(val a: Int, val b: Int, val c: Int, val d: Int)

    private fun swipeOnRect(bounds: Rect, direction: Direction): Boolean {
        val cx = bounds.centerX()
        val cy = bounds.centerY()
        val (sx, sy, ex, ey) = when (direction) {
            Direction.UP -> Quad(cx, bounds.bottom - 10, cx, bounds.top + 10)
            Direction.DOWN -> Quad(cx, bounds.top + 10, cx, bounds.bottom - 10)
            Direction.LEFT -> Quad(bounds.right - 10, cy, bounds.left + 10, cy)
            Direction.RIGHT -> Quad(bounds.left + 10, cy, bounds.right - 10, cy)
            Direction.FORWARD -> Quad(bounds.right - 10, cy, bounds.left + 10, cy)
            Direction.BACK -> Quad(bounds.left + 10, cy, bounds.right - 10, cy)
        }
        return swipePath(sx, sy, ex, ey)
    }

    /** Two-finger pinch: zoomIn = fingers move apart, zoomOut = together. */
    fun pinch(zoomIn: Boolean, nodeNumber: Int?, x: Int?, y: Int?): Boolean {
        val size = displaySize()
        val node = nodeNumber?.let { screenReader.nodeByNumber(it) }
        val cx = x ?: node?.bounds?.centerX() ?: size.x / 2
        val cy = y ?: node?.bounds?.centerY() ?: size.y / 2
        val near = 80
        val far = 260
        val (q1, q2) = if (zoomIn) {
            Quad(cx - near, cy, cx - far, cy) to Quad(cx + near, cy, cx + far, cy)
        } else {
            Quad(cx - far, cy, cx - near, cy) to Quad(cx + far, cy, cx + near, cy)
        }
        val p1 = Path().apply { moveTo(q1.a.toFloat(), q1.b.toFloat()); lineTo(q1.c.toFloat(), q1.d.toFloat()) }
        val p2 = Path().apply { moveTo(q2.a.toFloat(), q2.b.toFloat()); lineTo(q2.c.toFloat(), q2.d.toFloat()) }
        val gesture = GestureDescription.Builder()
            .addStroke(GestureDescription.StrokeDescription(p1, 0, 500))
            .addStroke(GestureDescription.StrokeDescription(p2, 0, 500))
            .build()
        return service.dispatchGesture(gesture, null, null)
    }

    // ---- Global actions ----

    fun performGlobalAction(action: Int): Boolean =
        service.performGlobalAction(action)

    // ---- Text editing ----

    private fun focusedEditableNode(number: Int?): AccessibilityNodeInfo? {
        if (number != null) {
            val n = screenReader.nodeByNumber(number)
            if (n != null && n.isEditable) return n.node
        }
        return screenReader.focusedEditable()?.node
    }

    fun setText(text: String, nodeNumber: Int?): Boolean {
        val node = focusedEditableNode(nodeNumber) ?: return false
        lastTextBeforeSet = node.text?.toString()
        lastUndoneText = null
        val args = Bundle().apply {
            putCharSequence(
                AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE, text
            )
        }
        val ok = node.performAction(AccessibilityNodeInfo.ACTION_SET_TEXT, args)
        if (ok) {
            // Put the cursor at the end of the new text.
            val sel = Bundle().apply {
                putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_START_INT, text.length)
                putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_END_INT, text.length)
            }
            node.performAction(AccessibilityNodeInfo.ACTION_SET_SELECTION, sel)
        }
        return ok
    }

    fun insertText(text: String, nodeNumber: Int?): Boolean {
        val node = focusedEditableNode(nodeNumber) ?: return false
        val current = node.text?.toString() ?: ""
        return setText(current + text, nodeNumber)
    }

    private fun editAction(action: Int, nodeNumber: Int? = null): Boolean {
        val node = focusedEditableNode(nodeNumber) ?: return false
        return node.performAction(action)
    }

    fun copy(): Boolean = editAction(AccessibilityNodeInfo.ACTION_COPY)
    fun cut(): Boolean = editAction(AccessibilityNodeInfo.ACTION_CUT)
    fun paste(): Boolean = editAction(AccessibilityNodeInfo.ACTION_PASTE)

    fun selectAll(): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        val len = node.text?.length ?: 0
        val args = Bundle().apply {
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_START_INT, 0)
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_END_INT, len)
        }
        return node.node.performAction(AccessibilityNodeInfo.ACTION_SET_SELECTION, args)
    }

    fun clearSelection(): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        val pos = node.node.textSelectionStart.takeIf { it >= 0 } ?: (node.text?.length ?: 0)
        val args = Bundle().apply {
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_START_INT, pos)
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_END_INT, pos)
        }
        return node.node.performAction(AccessibilityNodeInfo.ACTION_SET_SELECTION, args)
    }

    fun selectToStart(): Boolean = selectTo(edge = 0)
    fun selectToEnd(): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        return selectTo(edge = node.text?.length ?: 0)
    }

    private fun selectTo(edge: Int): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        val cursor = node.node.textSelectionStart.takeIf { it >= 0 } ?: (node.text?.length ?: 0)
        val args = Bundle().apply {
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_START_INT, minOf(cursor, edge))
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_END_INT, maxOf(cursor, edge))
        }
        return node.node.performAction(AccessibilityNodeInfo.ACTION_SET_SELECTION, args)
    }

    fun deleteSelection(): Boolean {
        val sn = screenReader.focusedEditable() ?: return false
        val node = sn.node
        val start = node.textSelectionStart
        val end = node.textSelectionEnd
        if (start < 0 || end < 0 || start == end) return false
        val text = node.text?.toString() ?: return false
        val lo = minOf(start, end)
        val hi = maxOf(start, end)
        return setText(text.removeRange(lo, hi), null)
    }

    /** Bare «امسح»: delete the selection if any, else the last word. */
    fun deleteOrBackspace(): Boolean = if (deleteSelection()) true else deleteWords(1)

    fun deleteAll(): Boolean = setText("", null)

    fun deleteWords(count: Int): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        val text = node.text?.toString() ?: return false
        val trimmed = text.trimEnd()
        if (trimmed.isEmpty()) return false
        var end = trimmed.length
        var remaining = count
        while (remaining > 0 && end > 0) {
            while (end > 0 && trimmed[end - 1] == ' ') end--
            while (end > 0 && trimmed[end - 1] != ' ') end--
            remaining--
        }
        return setText(trimmed.substring(0, end), null)
    }

    fun moveCursorStart(): Boolean = moveCursorTo(0)
    fun moveCursorEnd(): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        return moveCursorTo(node.text?.length ?: 0)
    }

    private fun moveCursorTo(pos: Int): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        val args = Bundle().apply {
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_START_INT, pos)
            putInt(AccessibilityNodeInfo.ACTION_ARGUMENT_SELECTION_END_INT, pos)
        }
        return node.node.performAction(AccessibilityNodeInfo.ACTION_SET_SELECTION, args)
    }

    fun moveCursor(direction: Direction, count: Int, byWord: Boolean): Boolean {
        val sn = screenReader.focusedEditable() ?: return false
        val text = sn.text ?: ""
        var pos = sn.node.textSelectionStart.takeIf { it >= 0 } ?: text.length
        repeat(count) {
            pos = when (direction) {
                Direction.LEFT, Direction.BACK -> if (byWord) prevWordStart(text, pos) else (pos - 1).coerceAtLeast(0)
                else -> if (byWord) nextWordStart(text, pos) else (pos + 1).coerceAtMost(text.length)
            }
        }
        return moveCursorTo(pos)
    }

    private fun prevWordStart(text: String, pos: Int): Int {
        var p = pos
        while (p > 0 && text[p - 1] == ' ') p--
        while (p > 0 && text[p - 1] != ' ') p--
        return p
    }

    private fun nextWordStart(text: String, pos: Int): Int {
        var p = pos
        while (p < text.length && text[p] != ' ') p++
        while (p < text.length && text[p] == ' ') p++
        return p
    }

    fun undo(): Boolean {
        val prev = lastTextBeforeSet ?: return false
        val current = screenReader.focusedEditable()?.text ?: ""
        lastTextBeforeSet = null
        val ok = setText(prev, null)
        // setText() clears lastUndoneText — restore it so redo works.
        if (ok) lastUndoneText = current
        return ok
    }

    fun redo(): Boolean {
        val text = lastUndoneText ?: return false
        lastUndoneText = null
        return setText(text, null)
    }

    fun showKeyboard(): Boolean {
        // Focusing an editable field brings the IME up (no direct
        // showSoftInput token is available from a service).
        val node = screenReader.focusedEditable() ?: return false
        return node.node.performAction(AccessibilityNodeInfo.ACTION_FOCUS)
    }

    fun hideKeyboard(): Boolean {
        val node = screenReader.focusedEditable() ?: return false
        if (node.node.performAction(AccessibilityNodeInfo.ACTION_CLEAR_FOCUS)) return true
        return service.performGlobalAction(AccessibilityService.GLOBAL_ACTION_BACK)
    }

    /** Last phone candidates found, for the router's ambiguity question. */
    var lastPhoneCandidates: List<String> = emptyList()
        private set

    fun copyPhoneNumber(): Boolean {
        val candidates = screenReader.phoneNumberCandidates()
        lastPhoneCandidates = candidates
        if (candidates.size != 1) return false
        return copyToClipboard(candidates.first())
    }

    fun copyToClipboard(text: String): Boolean {
        return try {
            val cm = service.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
            cm.setPrimaryClip(ClipData.newPlainText("soutak", text))
            true
        } catch (e: Exception) {
            false
        }
    }

    fun copyPhoneCandidate(text: String): Boolean = copyToClipboard(text)

    // ---- Checkable / slider / notification nodes ----

    fun setCheckedByLabel(label: String, checked: Boolean): Boolean {
        val node = screenReader.findByLabel(label) ?: return false
        if (!node.isCheckable) return false
        return if (node.isChecked != checked) {
            clickNode(node.node, node.bounds)
        } else true
    }

    fun adjustSlider(nodeNumber: Int, up: Boolean): Boolean {
        val sn = screenReader.nodeByNumber(nodeNumber) ?: return false
        val info = sn.node
        val range = info.rangeInfo ?: return false
        val step = (range.max - range.min) / 20f
        val value = (range.current + if (up) step else -step).coerceIn(range.min, range.max)
        val args = Bundle().apply {
            putFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE, value)
        }
        // ACTION_SET_PROGRESS is an AccessibilityAction instance (API 24+),
        // not an int constant — use its id.
        return info.performAction(
            AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS.id, args
        )
    }

    fun expandNode(nodeNumber: Int): Boolean {
        val sn = screenReader.nodeByNumber(nodeNumber) ?: return false
        return sn.node.performAction(AccessibilityNodeInfo.ACTION_EXPAND)
    }

    /** Expand the first expandable node (a notification row). */
    fun expandFirstNotification(): Boolean {
        val sn = screenReader.firstExpandableNode() ?: return false
        return sn.node.performAction(AccessibilityNodeInfo.ACTION_EXPAND)
    }

    /** Collapse the first collapsible node (an expanded notification). */
    fun collapseFirstNotification(): Boolean {
        val sn = screenReader.firstCollapsibleNode() ?: return false
        return sn.node.performAction(AccessibilityNodeInfo.ACTION_COLLAPSE)
    }

    fun collapseNode(nodeNumber: Int): Boolean {
        val sn = screenReader.nodeByNumber(nodeNumber) ?: return false
        return sn.node.performAction(AccessibilityNodeInfo.ACTION_COLLAPSE)
    }

    fun dismissNode(nodeNumber: Int): Boolean {
        val sn = screenReader.nodeByNumber(nodeNumber) ?: return false
        if (sn.node.performAction(AccessibilityNodeInfo.ACTION_DISMISS)) return true
        // Fallback: swipe the notification away.
        return swipeOnRect(sn.bounds, Direction.LEFT)
    }

    // ---- Magnification (MagnificationController, API 29 = our minSdk) ----

    private fun magnificationController() =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                service.magnificationController
            } catch (e: Exception) {
                null
            }
        } else null

    fun magnifyStart(): Boolean {
        val c = magnificationController() ?: return false
        val size = displaySize()
        return try {
            c.setCenter(size.x / 2f, size.y / 2f, true) && c.setScale(2.0f, true)
        } catch (e: Exception) {
            false
        }
    }

    fun magnifyStop(): Boolean {
        val c = magnificationController() ?: return false
        return try {
            c.reset(true)
        } catch (e: Exception) {
            false
        }
    }

    fun magnifyIn(): Boolean = magnifyStep(+0.5f)
    fun magnifyOut(): Boolean = magnifyStep(-0.5f)

    private fun magnifyStep(delta: Float): Boolean {
        val c = magnificationController() ?: return false
        return try {
            val next = (c.scale + delta).coerceIn(1.0f, 8.0f)
            c.setScale(next, true)
        } catch (e: Exception) {
            false
        }
    }

    fun magnifyMove(direction: Direction): Boolean {
        val c = magnificationController() ?: return false
        return try {
            val step = 100f
            val (x, y) = when (direction) {
                Direction.UP -> c.centerX to c.centerY - step
                Direction.DOWN -> c.centerX to c.centerY + step
                Direction.LEFT -> c.centerX - step to c.centerY
                Direction.RIGHT -> c.centerX + step to c.centerY
                Direction.FORWARD -> c.centerX to c.centerY - step
                Direction.BACK -> c.centerX to c.centerY + step
            }
            c.setCenter(x, y, true)
        } catch (e: Exception) {
            false
        }
    }

    // ---- Device: volume / media / bluetooth / wifi / calls ----

    private fun audioManager(): AudioManager =
        service.getSystemService(Context.AUDIO_SERVICE) as AudioManager

    fun volumeUp(): Boolean {
        return try {
            audioManager().adjustVolume(AudioManager.ADJUST_RAISE, AudioManager.FLAG_SHOW_UI)
            true
        } catch (e: Exception) {
            false
        }
    }

    fun volumeDown(): Boolean {
        return try {
            audioManager().adjustVolume(AudioManager.ADJUST_LOWER, AudioManager.FLAG_SHOW_UI)
            true
        } catch (e: Exception) {
            false
        }
    }

    fun mute(): Boolean {
        return try {
            audioManager().adjustVolume(AudioManager.ADJUST_MUTE, AudioManager.FLAG_SHOW_UI)
            true
        } catch (e: Exception) {
            false
        }
    }

    fun unmute(): Boolean {
        return try {
            audioManager().adjustVolume(AudioManager.ADJUST_UNMUTE, AudioManager.FLAG_SHOW_UI)
            true
        } catch (e: Exception) {
            false
        }
    }

    fun mediaPlayPause(): Boolean {
        return try {
            val am = audioManager()
            val down = KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE)
            val up = KeyEvent(KeyEvent.ACTION_UP, KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE)
            am.dispatchMediaKeyEvent(down)
            am.dispatchMediaKeyEvent(up)
            true
        } catch (e: Exception) {
            false
        }
    }

    fun toggleBluetooth(on: Boolean): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val perm = ContextCompat.checkSelfPermission(
                service, android.Manifest.permission.BLUETOOTH_CONNECT
            )
            if (perm != PackageManager.PERMISSION_GRANTED) return false
        }
        return try {
            val manager = service.getSystemService(Context.BLUETOOTH_SERVICE) as BluetoothManager
            val adapter = manager.adapter ?: return false
            if (on) adapter.enable() else adapter.disable()
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Wi-Fi toggle. NOTE (Android limit): WifiManager.setWifiEnabled() is
     * deprecated and silently refuses for apps on API 29+ — the platform
     * only lets the user toggle Wi-Fi from the system panel. On API 29+
     * we therefore open the Wi-Fi settings panel and return false (the
     * router says so in the hint instead of claiming success).
     */
    fun toggleWifi(on: Boolean): Boolean {
        return try {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
                @Suppress("DEPRECATION")
                val wifi = service.applicationContext
                    .getSystemService(Context.WIFI_SERVICE) as WifiManager
                @Suppress("DEPRECATION")
                wifi.setWifiEnabled(on)
            } else {
                val intent = Intent(Settings.Panel.ACTION_WIFI).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                service.startActivity(intent)
                false
            }
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Answer an incoming call via TelecomManager. NOTE: this needs
     * ANSWER_PHONE_CALLS, which is NOT in the 20-permission manifest
     * (PLAN §7) — until that permission is added, this returns false.
     * Flagged as an open question for integration.
     */
    fun answerCall(): Boolean {
        val perm = ContextCompat.checkSelfPermission(
            service, android.Manifest.permission.ANSWER_PHONE_CALLS
        )
        if (perm != PackageManager.PERMISSION_GRANTED) return false
        return try {
            val tm = service.getSystemService(Context.TELECOM_SERVICE) as TelecomManager
            tm.acceptRingingCall()
            true
        } catch (e: Exception) {
            false
        }
    }

    fun dial(number: String): Boolean {
        val perm = ContextCompat.checkSelfPermission(
            service, android.Manifest.permission.CALL_PHONE
        )
        val intent = if (perm == PackageManager.PERMISSION_GRANTED) {
            Intent(Intent.ACTION_CALL, Uri.parse("tel:$number"))
        } else {
            // No runtime permission: open the dialer with the number typed.
            Intent(Intent.ACTION_DIAL, Uri.parse("tel:$number"))
        }
        return try {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            service.startActivity(intent)
            true
        } catch (e: Exception) {
            false
        }
    }

    // ---- App opening ----

    fun launchApp(packageName: String): Boolean {
        return try {
            val intent = service.packageManager.getLaunchIntentForPackage(packageName)
                ?: return false
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            service.startActivity(intent)
            true
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Label lookup over launchable apps: exact label → prefix → contains,
     * normalized with the engine normalizer (diacritics / ة-ه-ت unified),
     * so «واتساب» matches the Arabic label and «فيسبوك» matches Facebook's.
     */
    fun launchAppByLabel(label: String): LaunchResult {
        val query = PhonemeNormalizer.normalize(label).trim()
        if (query.isEmpty()) return LaunchResult.None
        val main = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
        val resolved = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            service.packageManager.queryIntentActivities(
                main, PackageManager.ResolveInfoFlags.of(0)
            )
        } else {
            @Suppress("DEPRECATION")
            service.packageManager.queryIntentActivities(main, 0)
        }
        data class Hit(val labelText: String, val pkg: String, val rank: Int)
        val hits = ArrayList<Hit>()
        for (ri in resolved) {
            val appLabel = ri.loadLabel(service.packageManager)?.toString() ?: continue
            val norm = PhonemeNormalizer.normalize(appLabel)
            val pkg = ri.activityInfo.packageName
            val rank = when {
                norm == query -> 0
                norm.startsWith(query) || query.startsWith(norm) -> 1
                norm.contains(query) || query.contains(norm) -> 2
                else -> continue
            }
            hits.add(Hit(appLabel, pkg, rank))
        }
        if (hits.isEmpty()) return LaunchResult.None
        val best = hits.minByOrNull { it.rank }!!.rank
        val bestHits = hits.filter { it.rank == best }
            .distinctBy { it.pkg }
        return when {
            bestHits.size == 1 -> LaunchResult.Single(bestHits[0].pkg, bestHits[0].labelText)
            else -> LaunchResult.Multiple(bestHits.map { AppOption(it.labelText, it.pkg) })
        }
    }

    /** Camera per the stage-3 spec: MediaStore.ACTION_IMAGE_CAPTURE intent. */
    fun openCamera(): Boolean {
        return try {
            val intent = Intent(MediaStore.ACTION_IMAGE_CAPTURE).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            if (intent.resolveActivity(service.packageManager) == null) {
                // No camera activity: fall back to the camera app by label.
                return when (val r = launchAppByLabel("كاميرا")) {
                    is LaunchResult.Single -> launchApp(r.packageName)
                    else -> false
                }
            }
            service.startActivity(intent)
            true
        } catch (e: Exception) {
            false
        }
    }

    /** Play Store per the stage-3 spec: market:// intent, with fallback. */
    fun openStore(): Boolean {
        return try {
            val market = Intent(Intent.ACTION_VIEW, Uri.parse("market://")).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            if (market.resolveActivity(service.packageManager) != null) {
                service.startActivity(market)
                true
            } else {
                launchApp("com.android.vending")
            }
        } catch (e: Exception) {
            launchApp("com.android.vending")
        }
    }

    fun openSystemSettings(): Boolean {
        return try {
            val intent = Intent(Settings.ACTION_SETTINGS).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            service.startActivity(intent)
            true
        } catch (e: Exception) {
            false
        }
    }

    /**
     * App drawer. LIMIT: Android exposes no intent that opens the
     * launcher's drawer. Best effort: go Home (the drawer is one tap
     * from there) and say so in the feedback bar.
     */
    fun openAppDrawer(): Boolean {
        val ok = service.performGlobalAction(AccessibilityService.GLOBAL_ACTION_HOME)
        if (ok) service.showFeedback("افتح درج التطبيقات بالسحب لفوق من الرئيسية")
        return ok
    }

    @Suppress("UNUSED")
    fun actionListForNode(node: ScreenNode): List<String> {
        val out = ArrayList<String>()
        if (node.isClickable) out.add("اضغط")
        if (node.isLongClickable) out.add("اضغط مطولًا")
        if (node.isScrollable) out.add("مرّر")
        if (node.isEditable) out.add("اكتب")
        if (node.isCheckable) out.add("علّم")
        return out
    }
}
