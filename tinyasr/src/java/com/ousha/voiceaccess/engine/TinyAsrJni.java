package com.ousha.voiceaccess.engine;

import android.util.Log;

/**
 * JNI entry points for libtinyasr.so (loaded on first use).
 * All native methods are NULL-tolerant: a bad handle returns 0 / "".
 * The library is single-threaded here — every call is serialized by
 * TinyAsrEngine's synchronized methods.
 */
public final class TinyAsrJni {
    private static final String TAG = "TinyAsrJni";
    private static volatile boolean loaded = false;

    static {
        try {
            System.loadLibrary("tinyasr");
            loaded = true;
        } catch (Throwable t) {
            Log.w(TAG, "loadLibrary(tinyasr) failed: " + t.getMessage());
            loaded = false;
        }
    }

    private TinyAsrJni() {
    }

    public static boolean isLoaded() {
        return loaded;
    }

    /** C API version (expect 9). */
    public static native int nativeVersion();

    /**
     * Load models from memory (copied by the library).
     * @return models handle, or 0 on failure.
     */
    public static native long nativeLoad(byte[] asr, byte[] vad);

    public static native void nativeFreeModels(long models);

    /** New live session for the given language slot(s), e.g. "ar-EG". */
    public static native long nativeNewSession(long models, String langs);

    /** Push PCM (16 kHz mono shorts); returns the event JSON array. */
    public static native String nativePush(long session, short[] pcm, int count);

    /** Finish the session; returns the final event JSON array. */
    public static native String nativeFinish(long session);

    public static native void nativeFreeSession(long session);

    /**
     * Whole-file transcription (file-mode decode) of a complete utterance.
     * Returns plain space-joined word text, or "" on failure.
     */
    public static native String nativeTranscribeFile(
            long models, short[] pcm, int count, String langs);
}
