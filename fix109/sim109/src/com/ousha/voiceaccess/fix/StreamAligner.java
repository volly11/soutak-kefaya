package com.ousha.voiceaccess.fix;

import android.util.Log;
import androidx.core.app.NotificationCompat;
import com.ousha.voiceaccess.engine.MisbarEngine;
import com.ousha.voiceaccess.engine.RegistryMatcher;

/** Cleaned from jadx --show-bad-code decompile of shipped 1.0.8 StreamAligner.onAudio.
 *  Branch polarity reconstructed: fire iff kind-specific early threshold met. */
public final class StreamAligner {
    private static final int BUILTIN_EARLY_MIN_FORM = 4;
    public static final String LATCH = "\u0000LATCH";
    public static final int MODE_COMMAND = 1;
    public static final int MODE_DICTATION = 2;
    public static final int MODE_WAKE = 0;
    private static final double NUMBER_EARLY_SCORE = 0.92d;
    private static final String TAG = "SoutakFix";
    private static final double TAUGHT_EARLY_SCORE = 0.7d;
    private static final double TAUGHT_EARLY_TAIL = 0.65d;
    private static final int WAKE_EARLY_MIN_LEN = 4;
    private static final double WAKE_EARLY_SCORE = 0.8d;
    private static String lastPartialNorm = "";
    private static String cumulativeNorm = "";
    private static int lastMode = -1;
    private static String lastFireNorm = "";
    private static long lastFireAtMs = 0;
    private static boolean latched = false;
    private static int latchQuietChunks = 0;

    private StreamAligner() {}

    public static void reset() {
        lastPartialNorm = "";
        cumulativeNorm = "";
        latched = false;
        latchQuietChunks = 0;
        Aligner109.resetState();  // 1.0.9
    }
    /** Simulator-only peek. */
    public static String peekCumulative() { return cumulativeNorm; }
    public static boolean peekLatched() { return latched; }

    public static String onAudio(MisbarEngine engine, RegistryMatcher matcher, int mode, short[] samples, int count) {
        if (engine == null || matcher == null || samples == null || count <= 0 || mode == MODE_DICTATION) return null;
        try {
            if (!engine.getIsLoaded()) return null;
            if (mode != lastMode) {
                if (lastMode == MODE_WAKE && mode == MODE_COMMAND) {
                    latched = false;
                    latchQuietChunks = 0;
                    cumulativeNorm = "";
                    lastPartialNorm = "";
                    Aligner109.onWakeToCommand();  // 1.0.9 base=lastFull
                }
                lastMode = mode;
            }
            if (latched) {
                // 1.0.9 latch: 900ms / 4 quiet chunks, tail discarded via baseNorm
                if (android.os.SystemClock.elapsedRealtime() - lastFireAtMs > 900) {
                    latched = false;
                    latchQuietChunks = 0;
                    Aligner109.onLatchRelease();
                    cumulativeNorm = "";
                } else {
                    boolean quiet = chunkRms(samples, count) < 300.0d;
                    if (quiet) {
                        if (++latchQuietChunks >= 4) {
                            latched = false; latchQuietChunks = 0;
                            Aligner109.onLatchRelease();
                            cumulativeNorm = "";
                        }
                    } else {
                        latchQuietChunks = 0;
                    }
                    engine.feed(samples, count);
                    String full = engine.pollText();
                    if (full != null) cumulativeNorm = Aligner109.applyFullText(full);
                    return quiet ? LATCH : null;
                }
            }
            engine.feed(samples, count);
            String full = engine.pollText();
            if (full == null) return null;
            cumulativeNorm = Aligner109.applyFullText(full);  // 1.0.9 replace-not-append
            String str = cumulativeNorm;
            if (str.length() < 3) return null;
            if (str.equals(lastPartialNorm)) {
                // 1.0.9 stability release on unchanged chunks
                RegistryMatcher.MatchResult held = Aligner109.pollPending(
                        mode, str, lastFireNorm, lastFireAtMs);
                if (held != null) {
                    String heldNorm = Aligner109.pendingNorm;
                    return fire(heldNorm, android.os.SystemClock.elapsedRealtime(), "pending-stable");
                }
                return null;
            }
            lastPartialNorm = str;
            RegistryMatcher.MatchResult match = matcher.match(str);
            if (match == null || match.getCommand() == null) return null;
            long now = android.os.SystemClock.elapsedRealtime();
            if (str.equals(lastFireNorm) && now - lastFireAtMs < 3000) return null;
            String command = match.getCommand();
            if (mode == MODE_WAKE) {
                if (NotificationCompat.CATEGORY_CALL.equals(TaughtFuzzy.lastKind)
                        && TaughtFuzzy.lastScore >= TAUGHT_EARLY_SCORE
                        && Aligner109.callActive)  // 1.0.9 call-kind gate
                    return fire(str, now, "call-early");
                if (command.startsWith("WAKE_") && str.length() >= WAKE_EARLY_MIN_LEN
                        && TaughtFuzzy.lastScore >= WAKE_EARLY_SCORE)
                    return fire(str, now, "wake-early");
                return null;
            }
            if (command.startsWith("WAKE_") || EchoGuard.isEchoOnly(str)) return null;
            String kind = TaughtFuzzy.lastKind;
            boolean shouldFire;
            if ("taught".equals(kind) || "close".equals(kind)) {
                shouldFire = TaughtFuzzy.lastScore >= TAUGHT_EARLY_SCORE
                        && TaughtFuzzy.lastTail >= TAUGHT_EARLY_TAIL;
            } else if ("action".equals(kind) || "phrase".equals(kind)
                    || NotificationCompat.CATEGORY_CALL.equals(kind)) {
                boolean bareWait = "CLOSE_FOREGROUND".equals(command) || "ACTION:REPEAT_LAST".equals(command);
                shouldFire = !bareWait && TaughtFuzzy.lastScore >= WAKE_EARLY_SCORE;
            } else if ("number".equals(kind)) {
                shouldFire = TaughtFuzzy.lastScore >= NUMBER_EARLY_SCORE;
            } else if ("built-in".equals(kind) || "taught-exact".equals(kind)) {
                String mf = match.getMatchedForm();
                shouldFire = mf != null && mf.length() >= BUILTIN_EARLY_MIN_FORM;
            } else {
                shouldFire = false;
            }
            if (!shouldFire) { Aligner109.clearPending(); return null; }
            // 1.0.9 early-fire stability gate (sim: synchronous match = worker result)
            if (Aligner109.gate(str, kind, match, TaughtFuzzy.lastScore) != 1) return null;
            return fire(str, now, "command-early:" + kind);
        } catch (Exception e) {
            Log.w(TAG, "stream aligner failed: " + e.getMessage());
            return null;
        }
    }

    private static double chunkRms(short[] s, int n) {
        long j = 0;
        for (int i = 0; i < n; i++) j += (long) s[i] * s[i];
        return Math.sqrt(j / (double) Math.max(1, n));
    }
    private static String fire(String str, long now, String why) {
        Aligner109.onFire();  // 1.0.9 base=lastFull, clear pending
        lastFireNorm = str;
        lastFireAtMs = now;
        lastPartialNorm = "";
        cumulativeNorm = "";
        latched = true;
        latchQuietChunks = 0;
        Log.i(TAG, "stream fire " + why + " partial=" + str + " score=" + TaughtFuzzy.lastScore);
        return str;
    }
}
