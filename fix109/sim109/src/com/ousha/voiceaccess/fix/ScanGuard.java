package com.ousha.voiceaccess.fix;

/**
 * 1.0.9 short built-in guards for RegistryMatcher.scanInternal registry
 * loop (learned forms exempt — his own enrollment). Embedding-aware:
 * solo proven forms (كس=9, ستت=6, مست=5) still fire; the same forms
 * buried inside a longer word do not.
 */
public final class ScanGuard {
    private static final String[] CLOSE_PREFIXES = {
        "اقفل", "ءقفل", "نقفل", "قفل", "اغلق", "ءغلق", "غلق", "تغلق", "اكفل", "فلعلي"
    };

    private ScanGuard() {}

    public static boolean hasCloseVerb(String text) {
        if (text == null) return false;
        String head = text.length() > 10 ? text.substring(0, 10) : text;
        for (String p : CLOSE_PREFIXES) {
            if (head.startsWith(p)) return true;
        }
        // «فل على X» with dropped قاف, and leading فل + long tail.
        if (text.startsWith("فلعلي")) return true;
        if (text.startsWith("فل") && text.length() > 6) return true;
        return false;
    }

    /** @return true if this registry candidate match must be rejected
     *  (advance index, do not blank). */
    public static boolean reject(String command, String form, String text, int index) {
        if (command == null || form == null || text == null) return false;
        int formLen = form.length();
        int tail = text.length() - (index + formLen);
        if (command.startsWith("OPEN_") && hasCloseVerb(text)) return true;
        if (formLen == 2) {
            if (!(index <= 1 && tail <= 1)) return true;
        } else if (formLen == 3) {
            boolean solo = index <= 1 && tail <= 2;
            boolean openAllow = command.startsWith("OPEN_") && index <= 6 && tail <= 2;
            if (!solo && !openAllow) return true;
        }
        if (command.startsWith("NUM_") && text.length() > formLen + 3) return true;
        return false;
    }
}
