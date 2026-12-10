package com.ousha.voiceaccess.service

import android.accessibilityservice.AccessibilityService
import android.graphics.Rect
import android.view.accessibility.AccessibilityNodeInfo
import android.view.accessibility.AccessibilityWindowInfo

/**
 * ScreenReader — PLAN §6 steps 2–4.
 *
 * Traverses the [AccessibilityNodeInfo] trees of ALL windows (app, keyboard,
 * popups, notification shade) and collects every interactable node:
 * clickable, long-clickable, scrollable, editable, checkable. Each gets a
 * stable number 1–99, sorted top-to-bottom, then left-to-right, so the
 * numbers match what the user sees.
 *
 * PASSWORD RULE (hard): any node with isPassword == true is skipped
 * entirely — its text is never read, never numbered, never labelled.
 * Windows whose content cannot be read (e.g. FLAG_SECURE banking screens)
 * simply return a null root and contribute nothing; that is an Android
 * limit Voice Access itself has (PLAN §15.1).
 *
 * Node references are owned here: [refresh] recycles the previous run's
 * nodes before collecting new ones. Callers must use a node promptly —
 * after the next refresh the old node may be recycled, in which case
 * performAction() returns false and ActionDispatcher falls back to a
 * gesture tap at the recorded bounds.
 */
data class ScreenNode(
    val number: Int,
    val text: String?,
    val contentDescription: String?,
    val bounds: Rect,
    val node: AccessibilityNodeInfo,
    val isEditable: Boolean,
    val isScrollable: Boolean,
    val isClickable: Boolean,
    val isLongClickable: Boolean,
    val isCheckable: Boolean,
    val isChecked: Boolean,
    val isFocused: Boolean,
    val className: String?,
) {
    /** Best spoken/written label: text, else content description, else class. */
    fun label(): String =
        text?.trim()?.takeIf { it.isNotEmpty() }
            ?: contentDescription?.toString()?.trim()?.takeIf { it.isNotEmpty() }
            ?: (className?.substringAfterLast('.') ?: "")

    /** Short description for «إيه رقم N؟» / «اوامر N». */
    fun describe(): String {
        val l = label()
        return when {
            l.isNotEmpty() -> l
            isEditable -> "خانة كتابة"
            isScrollable -> "منطقة بتتمرّر"
            isCheckable -> "صندوق اختيار"
            else -> "عنصر"
        }
    }
}

class ScreenReader(private val service: AccessibilityService) {

    companion object {
        /** PLAN §15.1: only numbers 1–99 in phase 1; crowded screens use labels/grid. */
        const val MAX_NUMBERS = 99
    }

    private var currentNodes: List<ScreenNode> = emptyList()

    /** Re-read every window and return the fresh numbered list. */
    fun refresh(): List<ScreenNode> {
        // Recycle the previous run's nodes first.
        for (n in currentNodes) {
            try {
                n.node.recycle()
            } catch (e: Exception) {
                // Already recycled — ignore.
            }
        }
        val found = ArrayList<AccessibilityNodeInfo>()
        val seenRoots = HashSet<Int>()
        val roots = ArrayList<AccessibilityNodeInfo>()
        try {
            for (w in service.windows ?: emptyList()) {
                val root = w.root ?: continue
                if (seenRoots.add(System.identityHashCode(root))) roots.add(root)
            }
        } catch (e: Exception) {
            // getWindows() can fail while windows change — fall through.
        }
        try {
            service.rootInActiveWindow?.let { root ->
                if (seenRoots.add(System.identityHashCode(root))) roots.add(root)
            }
        } catch (e: Exception) {
            // Same as above.
        }
        for (root in roots) {
            collect(root, found)
        }
        // Sort top-to-bottom, then left-to-right for stable numbering.
        val bounds = Rect()
        val sorted = found.sortedWith { a, b ->
            a.getBoundsInScreen(bounds)
            val aTop = bounds.top
            val aLeft = bounds.left
            b.getBoundsInScreen(bounds)
            val bTop = bounds.top
            val bLeft = bounds.left
            if (aTop != bTop) aTop - bTop else aLeft - bLeft
        }
        val nodes = ArrayList<ScreenNode>()
        val kept = HashSet<Int>()
        var number = 1
        for (info in sorted) {
            if (number > MAX_NUMBERS) break
            // Password nodes are skipped in collect(); this is a second
            // guard in case a node reports password only after traversal.
            if (info.isPassword) continue
            val r = Rect()
            info.getBoundsInScreen(r)
            nodes.add(
                ScreenNode(
                    number = number,
                    text = info.text?.toString(),
                    contentDescription = info.contentDescription?.toString(),
                    bounds = r,
                    node = info,
                    isEditable = info.isEditable,
                    isScrollable = info.isScrollable,
                    isClickable = info.isClickable,
                    isLongClickable = info.isLongClickable,
                    isCheckable = info.isCheckable,
                    isChecked = info.isChecked,
                    isFocused = info.isFocused,
                    className = info.className?.toString(),
                )
            )
            kept.add(System.identityHashCode(info))
            number++
        }
        // Recycle the collected nodes we did NOT keep (beyond 99 / skipped).
        for (info in sorted) {
            if (!kept.contains(System.identityHashCode(info))) {
                try {
                    info.recycle()
                } catch (e: Exception) {
                    // Ignore.
                }
            }
        }
        currentNodes = nodes
        return nodes
    }

    private fun collect(node: AccessibilityNodeInfo, out: MutableList<AccessibilityNodeInfo>) {
        // Never descend into a password field at all.
        if (node.isPassword) return
        val r = Rect()
        node.getBoundsInScreen(r)
        val usable = r.width() > 0 && r.height() > 0 && node.isVisibleToUser
        val interactable = node.isClickable || node.isLongClickable ||
            node.isScrollable || node.isEditable || node.isCheckable
        if (usable && interactable) out.add(node)
        for (i in 0 until node.childCount) {
            val child = node.getChild(i) ?: continue
            collect(child, out)
        }
    }

    fun nodeByNumber(n: Int): ScreenNode? = currentNodes.firstOrNull { it.number == n }

    /** All nodes whose label matches [name] (exact first, then contains). */
    fun findByLabelAll(name: String): List<ScreenNode> {
        val q = name.trim()
        if (q.isEmpty()) return emptyList()
        val exact = currentNodes.filter { it.label().equals(q, ignoreCase = true) }
        if (exact.isNotEmpty()) return exact
        return currentNodes.filter { it.label().contains(q, ignoreCase = true) }
    }

    fun findByLabel(name: String): ScreenNode? = findByLabelAll(name).firstOrNull()

    /** The focused editable field, else the first editable field on screen. */
    fun focusedEditable(): ScreenNode? =
        currentNodes.firstOrNull { it.isEditable && it.isFocused }
            ?: currentNodes.firstOrNull { it.isEditable }

    /** Phone-like strings visible on screen (for «انسخ رقم التليفون»). */
    fun phoneNumberCandidates(): List<String> {
        val pattern = Regex("[+0-9٠-٩][0-9٠-٩ \\-]{6,14}[0-9٠-٩]")
        val out = LinkedHashSet<String>()
        for (n in currentNodes) {
            val text = n.text ?: continue
            for (m in pattern.findAll(text)) {
                val digits = m.value.filter { it.isDigit() }
                if (digits.length >= 7) out.add(m.value.trim())
            }
        }
        return out.toList()
    }

    /** First node that supports ACTION_EXPAND (a notification row). */
    fun firstExpandableNode(): ScreenNode? = currentNodes.firstOrNull { sn ->
        sn.node.actionList.any {
            it.id == AccessibilityNodeInfo.AccessibilityAction.ACTION_EXPAND.id
        }
    }

    /** First node that supports ACTION_COLLAPSE (an expanded notification). */
    fun firstCollapsibleNode(): ScreenNode? = currentNodes.firstOrNull { sn ->
        sn.node.actionList.any {
            it.id == AccessibilityNodeInfo.AccessibilityAction.ACTION_COLLAPSE.id
        }
    }

    /** True if the given node is a password field (never acted on by voice). */
    fun isPasswordNode(node: AccessibilityNodeInfo): Boolean = try {
        node.isPassword
    } catch (e: Exception) {
        false
    }

    @Suppress("UNUSED")
    fun windowCount(): Int = try {
        service.windows?.size ?: 0
    } catch (e: Exception) {
        0
    }

    @Suppress("UNUSED")
    fun hasSecureWindow(): Boolean = try {
        service.windows?.any { it.type == AccessibilityWindowInfo.TYPE_SYSTEM } == true
    } catch (e: Exception) {
        false
    }
}
