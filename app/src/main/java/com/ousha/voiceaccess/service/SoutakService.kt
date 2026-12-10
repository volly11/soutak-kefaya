package com.ousha.voiceaccess.service

import android.accessibilityservice.AccessibilityService
import android.accessibilityservice.AccessibilityButtonController
import android.content.ComponentName
import android.content.Intent
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.view.accessibility.AccessibilityEvent
import com.ousha.voiceaccess.data.SoutakPrefs
import com.ousha.voiceaccess.data.TaughtStore
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

/**
 * «صوتك كفايه» — AccessibilityService (PLAN §6 steps 1–4, 7–12).
 *
 * Config (flags + capabilities) is declared in
 * res/xml/accessibility_service_config.xml — typeAllMask, feedbackGeneric,
 * flagDefault | flagReportViewIds | flagRequestAccessibilityButton |
 * flagRequestFilterKeyEvents | flagRetrieveInteractiveWindows, and all five
 * can* capabilities (retrieve window content, filter key events, control
 * magnification, perform gestures, take screenshot).
 *
 * Behaviour:
 * - TYPE_WINDOW_STATE_CHANGED / TYPE_WINDOW_CONTENT_CHANGED → re-read the
 *   window tree via [ScreenReader] and move the overlays (PLAN §6 step 4).
 *   Number labels persist until «اخفي الأرقام»; name labels auto-hide as
 *   soon as the content changes (PLAN §4.3).
 * - Password windows/nodes are NEVER read ([ScreenReader] skips any node
 *   with isPassword == true). «اظهر كلمة السر» is therefore answered with
 *   a hint, never by reading the password (see CommandRouter).
 * - [dispatch] is the single entry point for actions (from CommandRouter,
 *   from ListeningService, later from the UI). It marshals to the main
 *   thread and returns whether the action really ran.
 *
 * Accessibility button: registered via
 * AccessibilityButtonController.registerAccessibilityButtonCallback (API 26)
 * — there is no AccessibilityService.onAccessibilityButtonClicked() to
 * override. It toggles listening. The flag
 * flagRequestAccessibilityButton is already in the config. The
 * notification actions in ListeningService are the RELIABLE toggle — the
 * system button only exists if the user enabled the accessibility shortcut
 * in system settings.
 */
enum class Direction { UP, DOWN, LEFT, RIGHT, FORWARD, BACK }

/**
 * Every action the voice router (or later the UI) can ask this service to
 * perform. Executed by [ActionDispatcher] / [OverlayManager] inside
 * [SoutakService.dispatch].
 */
sealed class ServiceAction {
    data class ClickNumber(val number: Int) : ServiceAction()
    data class LongClickNumber(val number: Int) : ServiceAction()
    data class ClickLabel(val label: String) : ServiceAction()
    data class LongClickLabel(val label: String) : ServiceAction()
    data class TapPoint(val x: Int, val y: Int) : ServiceAction()
    data class LongPressPoint(val x: Int, val y: Int) : ServiceAction()
    data class Scroll(val direction: Direction, val nodeNumber: Int? = null, val toEnd: Boolean = false) : ServiceAction()
    data class Swipe(val direction: Direction, val nodeNumber: Int? = null, val fromEdge: Boolean = false) : ServiceAction()
    data class Pinch(val zoomIn: Boolean, val nodeNumber: Int? = null, val x: Int? = null, val y: Int? = null) : ServiceAction()
    data class Global(val action: Int) : ServiceAction()
    data class SetText(val text: String, val nodeNumber: Int? = null) : ServiceAction()
    data class InsertText(val text: String, val nodeNumber: Int? = null) : ServiceAction()
    object Copy : ServiceAction()
    object Cut : ServiceAction()
    object Paste : ServiceAction()
    object SelectAll : ServiceAction()
    object ClearSelection : ServiceAction()
    object SelectToStart : ServiceAction()
    object SelectToEnd : ServiceAction()
    object DeleteSelection : ServiceAction()
    object DeleteAll : ServiceAction()
    object MoveCursorStart : ServiceAction()
    object MoveCursorEnd : ServiceAction()
    data class MoveCursor(val direction: Direction, val count: Int, val byWord: Boolean) : ServiceAction()
    data class DeleteWords(val count: Int) : ServiceAction()
    object Undo : ServiceAction()
    object Redo : ServiceAction()
    object ShowKeyboard : ServiceAction()
    object HideKeyboard : ServiceAction()
    object CopyPhoneNumber : ServiceAction()
    object ShowNumbers : ServiceAction()
    object HideNumbers : ServiceAction()
    object ShowLabels : ServiceAction()
    object HideLabels : ServiceAction()
    object ShowGrid : ServiceAction()
    object HideGrid : ServiceAction()
    object GridMore : ServiceAction()
    object GridFewer : ServiceAction()
    data class GridZoom(val cell: Int) : ServiceAction()
    data class GridTap(val cell: Int) : ServiceAction()
    data class DescribeNumber(val number: Int) : ServiceAction()
    data class CommandsFor(val number: Int) : ServiceAction()
    object MagnifyStart : ServiceAction()
    object MagnifyStop : ServiceAction()
    object MagnifyIn : ServiceAction()
    object MagnifyOut : ServiceAction()
    data class MagnifyMove(val direction: Direction) : ServiceAction()
    data class OpenApp(val packageName: String) : ServiceAction()
    data class OpenAppByLabel(val label: String) : ServiceAction()
    object OpenAppDrawer : ServiceAction()
    object OpenSystemSettings : ServiceAction()
    object OpenSettings : ServiceAction()
    object OpenCommands : ServiceAction()
    object OpenTutorial : ServiceAction()
    object OpenNotes : ServiceAction()
    object OpenCamera : ServiceAction()
    object OpenStore : ServiceAction()
    data class Dial(val number: String) : ServiceAction()
    object AnswerCall : ServiceAction()
    object VolumeUp : ServiceAction()
    object VolumeDown : ServiceAction()
    object Mute : ServiceAction()
    object Unmute : ServiceAction()
    object MediaPlayPause : ServiceAction()
    data class ToggleBluetooth(val on: Boolean) : ServiceAction()
    data class ToggleWifi(val on: Boolean) : ServiceAction()
    object UnlockScreen : ServiceAction()
    object StopListening : ServiceAction()
    object StartDictation : ServiceAction()
    object StopDictation : ServiceAction()
    object RepeatLast : ServiceAction()
    object Cancel : ServiceAction()
}

class SoutakService : AccessibilityService() {

    companion object {
        /** In-process singleton: ListeningService / router reach the service here. */
        @Volatile
        var instance: SoutakService? = null
            private set
    }

    private val mainHandler = Handler(Looper.getMainLooper())

    lateinit var screenReader: ScreenReader
        private set
    lateinit var overlays: OverlayManager
        private set
    lateinit var dispatcher: ActionDispatcher
        private set
    lateinit var router: CommandRouter
        private set

    /** Last action that really ran — «تاني» (repeat) re-dispatches it. */
    var lastAction: ServiceAction? = null
        private set

    private val refreshRunnable = Runnable { refreshScreenNow() }

    override fun onServiceConnected() {
        super.onServiceConnected()
        instance = this
        screenReader = ScreenReader(this)
        overlays = OverlayManager(this)
        dispatcher = ActionDispatcher(this, screenReader)
        // Learned lookup wired to TaughtStore (SQLite `alias` table): the
        // router resolves taught apps / the wake word / enrolled numbers
        // through this hook (see CommandRouter).
        val taughtStore = TaughtStore(this)
        router = CommandRouter(this) { form -> taughtStore.findLearned(form) }
        // Start listening per the user's screen-wake preference (Settings
        // writes the same data.SoutakPrefs keys — single source of truth).
        // Default behaviour is "last_state": start now unless the user
        // asked to stop before.
        val prefs = SoutakPrefs.shared(this)
        val enabled = prefs.getBoolean(SoutakPrefs.KEY_LISTENING_ENABLED, true)
        val behaviour = prefs.getString(
            SoutakPrefs.KEY_LISTENING_ON_WAKE, SoutakPrefs.LISTEN_LAST_STATE
        )
        if (enabled && behaviour != SoutakPrefs.LISTEN_NEVER) {
            ListeningService.start(this)
        }
        registerAccessibilityButtonCallback()
    }

    /**
     * Accessibility button (API 26): toggles listening. There is NO
     * AccessibilityService.onAccessibilityButtonClicked() method to
     * override — the button is delivered through
     * [AccessibilityButtonController.registerAccessibilityButtonCallback].
     * The button itself only exists if the user enabled the accessibility
     * shortcut in system settings; the notification actions are the
     * reliable toggle.
     */
    private fun registerAccessibilityButtonCallback() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        try {
            accessibilityButtonController?.registerAccessibilityButtonCallback(
                object : AccessibilityButtonController.AccessibilityButtonCallback() {
                    override fun onClicked(controller: AccessibilityButtonController) {
                        ListeningService.toggle(this@SoutakService)
                    }

                    override fun onAvailabilityChanged(
                        controller: AccessibilityButtonController,
                        available: Boolean,
                    ) {
                        // Nothing to do: the notification toggle always works,
                        // with or without the system button.
                    }
                }
            )
        } catch (e: Exception) {
            // Controller unavailable — the notification toggle still works.
        }
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        when (event?.eventType) {
            AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED -> {
                // New window: re-read + re-show numbers/labels if visible.
                scheduleRefresh()
            }
            AccessibilityEvent.TYPE_WINDOW_CONTENT_CHANGED -> {
                // Content changed: labels auto-hide (PLAN §4.3); numbers
                // stay but must move to the new positions.
                overlays.hideLabels()
                scheduleRefresh()
            }
        }
    }

    override fun onInterrupt() {
        overlays.hideHint()
    }

    override fun onDestroy() {
        super.onDestroy()
        mainHandler.removeCallbacks(refreshRunnable)
        overlays.hideAll()
        if (instance === this) instance = null
        // The accessibility service going away means voice control is off:
        // stop listening as well.
        ListeningService.stop(this)
    }

    private fun scheduleRefresh() {
        mainHandler.removeCallbacks(refreshRunnable)
        mainHandler.postDelayed(refreshRunnable, 200)
    }

    /** Re-read the screen and move visible overlays. Main thread only. */
    fun refreshScreenNow() {
        if (!::screenReader.isInitialized) return
        val nodes = screenReader.refresh()
        if (::overlays.isInitialized) {
            if (overlays.numbersVisible) overlays.showNumbers(nodes)
            if (overlays.labelsVisible) overlays.showLabels(nodes)
        }
    }

    /** Execute [action]. Safe to call from any thread; returns real success. */
    fun dispatch(action: ServiceAction): Boolean {
        if (Looper.myLooper() == Looper.getMainLooper()) return dispatchNow(action)
        val latch = CountDownLatch(1)
        var result = false
        mainHandler.post {
            try {
                result = dispatchNow(action)
            } finally {
                latch.countDown()
            }
        }
        latch.await(3, TimeUnit.SECONDS)
        return result
    }

    private fun dispatchNow(action: ServiceAction): Boolean {
        val ok = when (action) {
            is ServiceAction.ClickNumber -> dispatcher.clickNumber(action.number)
            is ServiceAction.LongClickNumber -> dispatcher.longClickNumber(action.number)
            is ServiceAction.ClickLabel -> dispatcher.clickLabel(action.label)
            is ServiceAction.LongClickLabel -> dispatcher.longClickLabel(action.label)
            is ServiceAction.TapPoint -> dispatcher.tapPoint(action.x, action.y)
            is ServiceAction.LongPressPoint -> dispatcher.longPressPoint(action.x, action.y)
            is ServiceAction.Scroll -> dispatcher.scroll(action.nodeNumber, action.direction, action.toEnd)
            is ServiceAction.Swipe -> dispatcher.swipe(action.direction, action.nodeNumber, action.fromEdge)
            is ServiceAction.Pinch -> dispatcher.pinch(action.zoomIn, action.nodeNumber, action.x, action.y)
            is ServiceAction.Global -> dispatcher.performGlobalAction(action.action)
            is ServiceAction.SetText -> dispatcher.setText(action.text, action.nodeNumber)
            is ServiceAction.InsertText -> dispatcher.insertText(action.text, action.nodeNumber)
            ServiceAction.Copy -> dispatcher.copy()
            ServiceAction.Cut -> dispatcher.cut()
            ServiceAction.Paste -> dispatcher.paste()
            ServiceAction.SelectAll -> dispatcher.selectAll()
            ServiceAction.ClearSelection -> dispatcher.clearSelection()
            ServiceAction.SelectToStart -> dispatcher.selectToStart()
            ServiceAction.SelectToEnd -> dispatcher.selectToEnd()
            ServiceAction.DeleteSelection -> dispatcher.deleteSelection()
            ServiceAction.DeleteAll -> dispatcher.deleteAll()
            ServiceAction.MoveCursorStart -> dispatcher.moveCursorStart()
            ServiceAction.MoveCursorEnd -> dispatcher.moveCursorEnd()
            is ServiceAction.MoveCursor -> dispatcher.moveCursor(action.direction, action.count, action.byWord)
            is ServiceAction.DeleteWords -> dispatcher.deleteWords(action.count)
            ServiceAction.Undo -> dispatcher.undo()
            ServiceAction.Redo -> dispatcher.redo()
            ServiceAction.ShowKeyboard -> dispatcher.showKeyboard()
            ServiceAction.HideKeyboard -> dispatcher.hideKeyboard()
            ServiceAction.CopyPhoneNumber -> dispatcher.copyPhoneNumber()
            ServiceAction.ShowNumbers -> {
                val nodes = screenReader.refresh()
                overlays.showNumbers(nodes)
                true
            }
            ServiceAction.HideNumbers -> {
                overlays.hideNumbers()
                true
            }
            ServiceAction.ShowLabels -> {
                val nodes = screenReader.refresh()
                overlays.showLabels(nodes)
                true
            }
            ServiceAction.HideLabels -> {
                overlays.hideLabels()
                true
            }
            ServiceAction.ShowGrid -> {
                overlays.showGrid()
                true
            }
            ServiceAction.HideGrid -> {
                overlays.hideGrid()
                true
            }
            ServiceAction.GridMore -> overlays.changeGridSize(+1)
            ServiceAction.GridFewer -> overlays.changeGridSize(-1)
            is ServiceAction.GridZoom -> {
                // Deepest level: a tap on the cell instead of zooming.
                if (!overlays.zoomGrid(action.cell)) {
                    val c = overlays.gridCellCenter(action.cell)
                    c != null && dispatcher.tapPoint(c.x, c.y)
                } else true
            }
            is ServiceAction.GridTap -> {
                val c = overlays.gridCellCenter(action.cell)
                c != null && dispatcher.tapPoint(c.x, c.y)
            }
            is ServiceAction.DescribeNumber -> {
                val node = screenReader.nodeByNumber(action.number)
                if (node != null) {
                    showFeedback("رقم ${action.number}: ${node.describe()}")
                    true
                } else false
            }
            is ServiceAction.CommandsFor -> {
                val node = screenReader.nodeByNumber(action.number)
                if (node != null) {
                    showFeedback(
                        "رقم ${action.number} (${node.describe()}): " +
                            "اضغط، اضغط مطولًا، مرّر عليه، انسخ، حدّد"
                    )
                    true
                } else false
            }
            ServiceAction.MagnifyStart -> dispatcher.magnifyStart()
            ServiceAction.MagnifyStop -> dispatcher.magnifyStop()
            ServiceAction.MagnifyIn -> dispatcher.magnifyIn()
            ServiceAction.MagnifyOut -> dispatcher.magnifyOut()
            is ServiceAction.MagnifyMove -> dispatcher.magnifyMove(action.direction)
            is ServiceAction.OpenApp -> dispatcher.launchApp(action.packageName)
            is ServiceAction.OpenAppByLabel -> when (val r = dispatcher.launchAppByLabel(action.label)) {
                is ActionDispatcher.LaunchResult.Single -> dispatcher.launchApp(r.packageName)
                else -> false
            }
            ServiceAction.OpenAppDrawer -> dispatcher.openAppDrawer()
            ServiceAction.OpenSystemSettings -> dispatcher.openSystemSettings()
            ServiceAction.OpenSettings -> openOurScreen("com.ousha.voiceaccess.ui.SettingsActivity")
            ServiceAction.OpenCommands -> openOurScreen("com.ousha.voiceaccess.ui.CommandsActivity")
            ServiceAction.OpenTutorial -> openOurScreen("com.ousha.voiceaccess.ui.SetupWizardActivity")
            ServiceAction.OpenNotes -> openOurScreen("com.ousha.voiceaccess.ui.NotesActivity")
            ServiceAction.OpenCamera -> dispatcher.openCamera()
            ServiceAction.OpenStore -> dispatcher.openStore()
            is ServiceAction.Dial -> dispatcher.dial(action.number)
            ServiceAction.AnswerCall -> dispatcher.answerCall()
            ServiceAction.VolumeUp -> dispatcher.volumeUp()
            ServiceAction.VolumeDown -> dispatcher.volumeDown()
            ServiceAction.Mute -> dispatcher.mute()
            ServiceAction.Unmute -> dispatcher.unmute()
            ServiceAction.MediaPlayPause -> dispatcher.mediaPlayPause()
            is ServiceAction.ToggleBluetooth -> dispatcher.toggleBluetooth(action.on)
            is ServiceAction.ToggleWifi -> dispatcher.toggleWifi(action.on)
            ServiceAction.UnlockScreen -> {
                ListeningService.unlockScreen(this)
                true
            }
            ServiceAction.StopListening -> {
                ListeningService.pause(this)
                true
            }
            ServiceAction.StartDictation -> {
                ListeningService.instance?.startDictation() ?: run {
                    ListeningService.startDictation(this)
                    false
                }
                true
            }
            ServiceAction.StopDictation -> {
                ListeningService.instance?.stopDictation() ?: run {
                    ListeningService.stopDictation(this)
                    false
                }
                true
            }
            ServiceAction.RepeatLast -> {
                val last = lastAction
                if (last != null && last !is ServiceAction.RepeatLast) dispatchNow(last) else false
            }
            ServiceAction.Cancel -> {
                if (::router.isInitialized) router.clearPending()
                overlays.hideHint()
                overlays.hideGrid()
                true
            }
        }
        if (ok && action !is ServiceAction.RepeatLast) lastAction = action
        return ok
    }

    /**
     * Open one of our own (Worker D) screens by class name. All 7 are
     * registered in the manifest (stage 5); if a component ever cannot be
     * resolved we say so in the feedback bar instead of claiming success.
     */
    private fun openOurScreen(className: String): Boolean {
        return try {
            val intent = Intent().apply {
                component = ComponentName(packageName, className)
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            if (intent.resolveActivity(packageManager) != null) {
                startActivity(intent)
                true
            } else {
                showFeedback("الشاشة دي لسه بتتجهز في المرحلة الجاية")
                true
            }
        } catch (e: Exception) {
            showFeedback("الشاشة دي لسه بتتجهز في المرحلة الجاية")
            true
        }
    }

    // ---- Feedback-bar passthroughs (safe from any thread) ----

    fun setHeard(text: String) {
        if (::overlays.isInitialized) overlays.setHeard(text)
    }

    fun showFeedback(text: String) {
        if (::overlays.isInitialized) overlays.setResult(text)
    }

    fun showHint(text: String) {
        if (::overlays.isInitialized) overlays.setHint(text)
    }

    fun setListening(active: Boolean) {
        if (::overlays.isInitialized) overlays.setListening(active)
    }
}
