package com.ousha.voiceaccess.fix;

import android.util.Log;

import com.ousha.voiceaccess.engine.ArabicTextAdapter;
import com.ousha.voiceaccess.engine.RegistryMatcher;
import com.ousha.voiceaccess.engine.TinyAsrEngine;

/**
 * ar fallback for the flush path (pre-merge report §5).
 *
 * The live session decodes with the ar-EG slot only. When a complete
 * utterance's best reference-match score is below the no-wake bar (0.85),
 * the same buffered audio is re-decoded with the ar slot (file mode,
 * ~100 ms) and whichever text scores higher in the REAL matcher wins.
 * Sequential, not parallel: one mic, one live session, no second engine.
 *
 * Called from ListeningService.fixMaybeFlushUtterance right after the
 * ar-EG transcribeOnce, replacing its result with the best text; every
 * downstream step (wake match, handleRecognized, routing) is unchanged.
 * The matcher is scored through RegistryMatcher.match (the same entry
 * handleRecognized uses); the score is read from TaughtFuzzy.lastScore,
 * reset to 0 before each probe so a stale value can never count.
 */
public final class TinyAsrFallback {
    private static final String TAG = "TinyAsrFallback";

    /** Reference-match bar for a no-wake dispatch (Fix112 design). */
    private static final double NO_WAKE_BAR = 0.85;

    private TinyAsrFallback() {
    }

    /**
     * Best text for this utterance. Decodes with ar-EG first (the live
     * session's language), scores it through the real matcher, and if the
     * score is below the no-wake bar re-decodes the same buffered audio
     * with ar and keeps whichever text scores higher. Returns "" when the
     * ar-EG decode is empty, and the ar-EG text unchanged on any failure.
     */
    public static String transcribeBest(TinyAsrEngine engine, short[] samples,
                                        RegistryMatcher matcher) {
        if (engine == null || samples == null || samples.length == 0) {
            return "";
        }
        String textEg = engine.transcribeOnce(samples);
        if (textEg == null || textEg.length() == 0) {
            return textEg == null ? "" : textEg;
        }
        try {
            double scoreEg = score(matcher, textEg);
            if (scoreEg >= NO_WAKE_BAR) return textEg;
            String textAr = engine.transcribeOnceLang(
                    samples, TinyAsrEngine.LANG_FALLBACK);
            if (textAr == null || textAr.length() == 0) return textEg;
            double scoreAr = score(matcher, textAr);
            Log.i(TAG, "fallback: ar-EG=" + scoreEg + " ar=" + scoreAr);
            return (scoreAr > scoreEg) ? textAr : textEg;
        } catch (Exception e) {
            Log.w(TAG, "transcribeBest failed, keeping ar-EG text: "
                    + e.getMessage());
            return textEg;
        }
    }

    /** Match one text through the real matcher; return its best score. */
    private static double score(RegistryMatcher matcher, String text) {
        if (matcher == null) return 0.0;
        // Reset first: choose() only writes lastScore on a scored path, so
        // a stale value from an earlier match must never count here.
        TaughtFuzzy.lastScore = 0.0;
        TaughtFuzzy.lastKind = null;
        TaughtFuzzy.lastTail = 0.0;
        matcher.match(ArabicTextAdapter.adapt(text));
        return TaughtFuzzy.lastScore;
    }
}
