package com.ousha.voiceaccess.fix;

import android.content.Context;
import android.util.Log;

import com.ousha.voiceaccess.engine.TinyAsrEngine;

/**
 * Arabic dictation via TinyASR (trial build).
 *
 * Same API as before (load/transcribe/release/isLoaded) so
 * ListeningService needs no call-site change — only the engine behind it
 * changed: the sherpa Zipformer one-shot decode is replaced by a TinyASR
 * file-mode decode of the whole utterance. TinyASR returns clean
 * punctuated Arabic words, which is strictly better for insertion than
 * the old phoneme garble (the old code had to strip diacritics before
 * inserting). The stop phrase («وقف الكتابة») is still detected by the
 * caller from the returned text, exactly as before.
 *
 * Own TinyAsrEngine instance: dictation runs only after the command
 * engine is released (ListeningService.startDictation), so only one
 * models copy is resident at a time.
 */
public final class ArabicDictation {
    private static final String TAG = "ArabicDictation";

    private volatile boolean isLoaded;
    private final TinyAsrEngine engine = new TinyAsrEngine();

    public final boolean isLoaded() {
        return isLoaded;
    }

    public final synchronized boolean load(Context context) {
        if (isLoaded) {
            return true;
        }
        try {
            boolean ok = engine.load(context);
            isLoaded = ok;
            if (ok) {
                Log.i(TAG, "loaded (tinyasr ar-EG, file mode)");
            } else {
                Log.w(TAG, "load failed");
            }
            return ok;
        } catch (Exception e) {
            Log.w(TAG, "load failed: " + e.getMessage());
            isLoaded = false;
            return false;
        }
    }

    public final synchronized String transcribe(short[] samples) {
        if (samples == null || samples.length == 0) {
            return "";
        }
        if (!isLoaded) {
            Log.w(TAG, "transcribe refused: engine not loaded");
            return "";
        }
        try {
            String text = engine.transcribeOnce(samples);
            return text == null ? "" : text.trim();
        } catch (Exception e) {
            Log.w(TAG, "transcribe failed: " + e.getMessage());
            return "";
        }
    }

    public final synchronized void release() {
        try {
            engine.release();
        } catch (Exception e) {
            Log.w(TAG, "release failed: " + e.getMessage());
        }
        isLoaded = false;
    }
}
