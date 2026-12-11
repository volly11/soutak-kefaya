package com.ousha.voiceaccess.fix;

import android.content.Context;
import android.telephony.TelephonyManager;
import com.ousha.voiceaccess.engine.RegistryMatcher;

/**
 * 1.0.9 StreamAligner state + gate logic, kept in Java so the smali
 * hooks stay one-instruction thin.
 *  - applyFullText: cumulative = normalize(full) minus consumed base
 *    prefix (CTC revision replaces, never appends/duplicates).
 *  - gate: early-fire stability + BACK prefix-hold + call-kind gate.
 *  - pollPending: release a held match after N unchanged chunks.
 */
public final class Aligner109 {
    private static String baseNorm = "";
    private static String lastFullNorm = "";

    public static volatile RegistryMatcher.MatchResult pendingResult;
    public static volatile boolean callActive;

    private static RegistryMatcher.MatchResult pendingMatch;
    private static String pendingCmd;
    public static String pendingNorm;
    private static int pendingHold;
    private static int pendingStable;

    private Aligner109() {}

    public static String applyFullText(String full) {
        if (full == null) return null;
        String norm = FlexMatch.normalize(full);
        lastFullNorm = norm;
        String cum = norm;
        if (baseNorm.length() > 0 && norm.startsWith(baseNorm)) {
            cum = norm.substring(baseNorm.length());
        }
        if (cum.length() > 120) cum = cum.substring(cum.length() - 120);
        return cum;
    }

    public static void onFire() {
        baseNorm = lastFullNorm;
        clearPending();
    }

    public static void onWakeToCommand() {
        baseNorm = lastFullNorm;
        clearPending();
    }

    public static void resetState() {
        baseNorm = "";
        lastFullNorm = "";
        pendingResult = null;
        clearPending();
    }

    public static void onLatchRelease() {
        baseNorm = lastFullNorm;
        clearPending();
    }

    public static void clearPending() {
        pendingMatch = null;
        pendingCmd = null;
        pendingNorm = null;
        pendingHold = 0;
        pendingStable = 0;
    }

    public static boolean isCallActive(Context ctx) {
        try {
            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            return tm != null && tm.getCallState() != TelephonyManager.CALL_STATE_IDLE;
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Early-fire gate for command mode.
     * @return 1 = fire now (pendingResult set), 0 = do not fire.
     */
    public static void adoptLastResult() { pendingResult = MatchWorker.lastResult; }

    public static int gate(String cumulative, String kind) {
        RegistryMatcher.MatchResult result = MatchWorker.lastResult;
        if (result == null || result.getCommand() == null) {
            clearPending();
            return 0;
        }
        String cmd = result.getCommand();
        // Call commands never early-fire without an active/ringing call;
        // flush + allowInWake still route a real ringing answer.
        if ("call".equals(kind)) {
            if (callActive) {
                pendingResult = result;
                clearPending();
                return 1;
            }
            clearPending();
            return 0;
        }
        int hold = 2;
        boolean prefixHold = false;
        if ("ACTION:BACK".equals(cmd)) {
            String form = result.getMatchedForm();
            int formLen = form == null ? 99 : form.length();
            if (formLen <= 5 && cumulative.length() <= 6) {
                hold = 4;
                prefixHold = true;
            }
        }
        // Exempt: exact taught/built-in, long form, high score — no
        // regression on the taught-open command that works.
        double score = MatchWorker.capScore;
        String form = result.getMatchedForm();
        int formLen = form == null ? 0 : form.length();
        if (!prefixHold && score >= 0.92 && formLen >= 6
                && ("taught".equals(kind) || "taught-exact".equals(kind) || "built-in".equals(kind))) {
            pendingResult = result;
            clearPending();
            return 1;
        }
        // Changed-partial confirmation (not for prefix-hold).
        if (!prefixHold && pendingCmd != null && pendingCmd.equals(cmd)) {
            pendingResult = result;
            clearPending();
            return 1;
        }
        pendingMatch = result;
        pendingCmd = cmd;
        pendingNorm = cumulative;
        pendingHold = hold;
        pendingStable = 0;
        return 0;
    }

    /**
     * Called on unchanged-cumulative chunks. Returns the held result
     * when it has been stable for pendingHold chunks (command mode
     * only), applying the same last-fire dedupe as StreamAligner.
     * Caller fires with pendingNorm text; pendingResult is set.
     */
    public static RegistryMatcher.MatchResult pollPending(int mode, String cumulative,
                                                          String lastFireNorm, long lastFireAtMs) {
        if (pendingMatch == null || mode != 1) return null;
        if (pendingNorm == null || !pendingNorm.equals(cumulative)) return null;
        pendingStable++;
        if (pendingStable < pendingHold) return null;
        if (pendingNorm.equals(lastFireNorm)
                && System.currentTimeMillis() - lastFireAtMs < 3000) {
            clearPending();
            return null;
        }
        RegistryMatcher.MatchResult r = pendingMatch;
        pendingResult = r;
        return r;
    }
}
