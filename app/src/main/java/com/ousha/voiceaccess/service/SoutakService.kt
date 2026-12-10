package com.ousha.voiceaccess.service

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent

/**
 * Stage 1 stub. The real implementation (ScreenReader, overlays, grid,
 * gestures, command router — ARCHITECTURE.md `service/`) comes in stage 3.
 * For now it does minimal work: it connects and reports nothing.
 */
class SoutakService : AccessibilityService() {

    override fun onServiceConnected() {
        super.onServiceConnected()
        // Stage 3 wires ScreenReader / OverlayManager / CommandRouter here.
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        // Stage 3: re-read the window tree and re-number elements here.
    }

    override fun onInterrupt() {
        // Nothing to interrupt yet.
    }
}
