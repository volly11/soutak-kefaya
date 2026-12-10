package com.ousha.voiceaccess.engine

import android.content.Context
import android.os.SystemClock
import android.util.Log
import com.k2fsa.sherpa.onnx.FeatureConfig
import com.k2fsa.sherpa.onnx.OnlineModelConfig
import com.k2fsa.sherpa.onnx.OnlineRecognizer
import com.k2fsa.sherpa.onnx.OnlineRecognizerConfig
import com.k2fsa.sherpa.onnx.OnlineStream
import com.k2fsa.sherpa.onnx.OnlineZipformer2CtcModelConfig

/**
 * The Misbar streaming engine: sherpa-onnx 2.0.4 + Zipformer v3.1 Arabic
 * phoneme model, loaded ON DEMAND only.
 *
 * Verified against the vendored AAR (`app/libs/sherpa-onnx-2.0.4.aar`,
 * MD5 d994283a86670a9bfb74fe9e6d86795a) with `javap` — see
 * `build/engine-test/sherpa-api-javap.txt`. Every sherpa symbol used here
 * was read out of `classes.jar`; nothing is guessed:
 *   - `OnlineRecognizer(AssetManager, OnlineRecognizerConfig)`
 *   - `OnlineZipformer2CtcModelConfig(model: String)`
 *   - `OnlineModelConfig(zipformer2Ctc, tokens, numThreads, provider, ...)`
 *   - `OnlineRecognizerConfig(featConfig, modelConfig, decodingMethod, ...)`
 *   - `createStream()` / `isReady(stream)` / `decode(stream)` /
 *     `getResult(stream).text` / `reset(stream)` / `release()`
 *   - `OnlineStream.acceptWaveform(samples: FloatArray, sampleRate: Int)`
 *     — the Int is the SAMPLE RATE (16000), the count is the array length.
 *
 * Proven rules (NOTES.md, rec1–rec9):
 *   - Streaming ONLY: fixed 61-frame / 610 ms chunks. The stream stays
 *     OPEN across commands — NEVER reset per command (reset loses ~0.5 s
 *     and segments < 0.61 s produce nothing).
 *   - The model loads in ~2.8 s on desktop CPU; load time is measured here
 *     ([loadTimeMs]) and reported to EngineStats — never claimed before
 *     the user's phone test.
 *   - Output is diacritized PHONEME text, not words — the caller matches
 *     it with [PhonemeNormalizer] + [RegistryMatcher].
 *   - 1.0 s trailing-silence flush: the CALLER feeds 1.0 s of silence
 *     after speech; this class feeds whatever it is given, silence included.
 *
 * Lightness (ARCHITECTURE.md §LIGHTNESS / §COOL):
 *   - The model loads ONLY when listening starts — never at boot/install —
 *     and is released when listening stops ([release]).
 *   - Recognizer threads = 2 (modest; streaming was ~6.4x realtime at 4
 *     threads on desktop CPU — 2 is still well above realtime for 16 kHz).
 *   - `modelType` / `modelingUnit` are deliberately left at their defaults
 *     (""): sherpa auto-detects them from tokens.txt (c-api.h: "Optional.
 *     You can specify it for faster model initialization"). The model kind
 *     is selected by the non-empty `zipformer2Ctc` sub-config, not by
 *     `modelType` (whose only valid values are cjkchar/bpe/cjkchar+bpe).
 *   - Endpoint detection is OFF (`enableEndpoint = false`): we do our own
 *     silence handling with [EnergyGate]; sherpa must not cut the stream.
 *
 * Threading: all public methods are synchronized; call from one thread
 * (the mic thread) plus load/release from the service thread.
 */
class MisbarEngine {

    companion object {
        private const val TAG = "MisbarEngine"

        const val SAMPLE_RATE = 16000

        /** Asset path of the model (added to assets in stage 5, integration). */
        const val MODEL_ASSET = "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

        /** Asset path of the 250-token file (already in assets). */
        const val TOKENS_ASSET = "ousha_sherpa/tokens.txt"

        /** Recognizer threads — modest on purpose (see class doc). */
        const val NUM_THREADS = 2

        /** Greedy decode — the NOTES.md tests used greedy; no scores exist. */
        const val DECODING_METHOD = "greedy_search"
    }

    @Volatile
    var isLoaded: Boolean = false
        private set

    /** How long the last successful [load] took, in ms (0 = never loaded). */
    @Volatile
    var loadTimeMs: Long = 0L
        private set

    /** True while a stream is open (between [startStream] and [stopStream]). */
    @Volatile
    var isStreaming: Boolean = false
        private set

    private var recognizer: OnlineRecognizer? = null
    private var stream: OnlineStream? = null

    /** Application context kept from [load], so [transcribeOnce] can load. */
    private var appContext: Context? = null

    /** Cumulative recognizer text at the last [pollText] call. */
    private var lastPolledText: String = ""

    /**
     * Load the model from assets. Lazy: call only when listening starts.
     * Returns true on success. Safe to call twice (second call is a no-op).
     * On failure returns false and logs — the model file is added to assets
     * in stage 5, so a false here before then is expected, not a bug.
     */
    @Synchronized
    fun load(context: Context): Boolean {
        if (isLoaded) return true
        appContext = context.applicationContext
        val t0 = SystemClock.elapsedRealtime()
        return try {
            val featConfig = FeatureConfig(sampleRate = SAMPLE_RATE, featureDim = 80)
            val modelConfig = OnlineModelConfig(
                zipformer2Ctc = OnlineZipformer2CtcModelConfig(MODEL_ASSET),
                tokens = TOKENS_ASSET,
                numThreads = NUM_THREADS,
                provider = "cpu",
                // modelType / modelingUnit left default ("") — sherpa
                // auto-detects them from tokens.txt (see class doc).
            )
            val config = OnlineRecognizerConfig(
                featConfig = featConfig,
                modelConfig = modelConfig,
                decodingMethod = DECODING_METHOD,
                enableEndpoint = false,
            )
            recognizer = OnlineRecognizer(context.assets, config)
            loadTimeMs = SystemClock.elapsedRealtime() - t0
            isLoaded = true
            Log.i(TAG, "loaded in ${loadTimeMs}ms (threads=$NUM_THREADS)")
            true
        } catch (e: Exception) {
            Log.w(TAG, "load failed: ${e.message}")
            recognizer = null
            isLoaded = false
            false
        }
    }

    /**
     * Open the continuous stream. The stream stays OPEN across commands —
     * never reset per command. Returns false if the engine is not loaded.
     */
    @Synchronized
    fun startStream(): Boolean {
        val rec = recognizer ?: return false
        if (stream != null) return true
        return try {
            stream = rec.createStream()
            lastPolledText = ""
            isStreaming = true
            true
        } catch (e: Exception) {
            Log.w(TAG, "startStream failed: ${e.message}")
            stream = null
            isStreaming = false
            false
        }
    }

    /**
     * Feed one mic frame (16 kHz mono PCM) to the open stream.
     * Only the first [count] samples of [samples] are used.
     * Decodes whenever the recognizer has a full 610 ms chunk ready.
     * No-op when no stream is open. Silence frames feed exactly like
     * speech — the caller flushes with 1.0 s of silence this way.
     */
    @Synchronized
    fun feed(samples: ShortArray, count: Int) {
        val rec = recognizer ?: return
        val st = stream ?: return
        if (count <= 0) return
        val n = count.coerceAtMost(samples.size)
        val floats = FloatArray(n) { samples[it] / 32768.0f }
        st.acceptWaveform(floats, SAMPLE_RATE)
        if (rec.isReady(st)) {
            rec.decode(st)
        }
    }

    /**
     * Newly decoded phoneme text since the last [pollText] call ("" if
     * nothing new). The recognizer result is cumulative over the whole
     * open stream, so this returns only the suffix that appeared since
     * the last poll. The text is RAW diacritized phonemes — normalize it
     * with [PhonemeNormalizer] before matching.
     */
    @Synchronized
    fun pollText(): String {
        val rec = recognizer ?: return ""
        val st = stream ?: return ""
        val full = try {
            rec.getResult(st).text
        } catch (e: Exception) {
            Log.w(TAG, "pollText failed: ${e.message}")
            return ""
        } ?: return ""
        val fresh = if (full.startsWith(lastPolledText)) {
            full.substring(lastPolledText.length)
        } else {
            // Stream text restarted (should not happen on an open stream);
            // treat the whole result as fresh rather than losing it.
            full
        }
        lastPolledText = full
        return fresh
    }

    /** Close the stream. The recognizer stays loaded until [release]. */
    @Synchronized
    fun stopStream() {
        try {
            stream?.release()
        } catch (e: Exception) {
            Log.w(TAG, "stopStream failed: ${e.message}")
        } finally {
            stream = null
            lastPolledText = ""
            isStreaming = false
        }
    }

    /**
     * Release the stream AND the recognizer (model memory freed).
     * Call when listening stops. [load] reloads it on demand (~2.8 s).
     */
    @Synchronized
    fun release() {
        stopStream()
        try {
            recognizer?.release()
        } catch (e: Exception) {
            Log.w(TAG, "release failed: ${e.message}")
        } finally {
            recognizer = null
            isLoaded = false
        }
    }

    /**
     * One-shot transcription for enrollment (Worker D: wake-word "يا بطل"
     * x3 and number enrollment). Loads the model if needed, decodes the
     * whole [samples] buffer on a TEMPORARY stream, flushes with 1.0 s of
     * silence, and returns the raw phoneme text ("" on failure).
     *
     * The live stream (if any) is untouched and stays usable afterwards:
     * the temp stream is a separate stream on the same recognizer, and
     * [lastPolledText] is never touched here.
     */
    @Synchronized
    fun transcribeOnce(samples: ShortArray): String {
        if (samples.isEmpty()) return ""
        // Load on demand (uses the application context kept by load()).
        // If load() was never called there is no context to load with.
        if (!isLoaded) {
            val ctx = appContext ?: return ""
            if (!load(ctx)) return ""
        }
        val rec = recognizer ?: return ""
        val temp = try {
            rec.createStream()
        } catch (e: Exception) {
            Log.w(TAG, "transcribeOnce: createStream failed: ${e.message}")
            return ""
        }
        try {
            // Feed in 0.5 s chunks so the float buffers stay small.
            val chunk = SAMPLE_RATE / 2
            var offset = 0
            while (offset < samples.size) {
                val n = (samples.size - offset).coerceAtMost(chunk)
                val floats = FloatArray(n) { samples[offset + it] / 32768.0f }
                temp.acceptWaveform(floats, SAMPLE_RATE)
                if (rec.isReady(temp)) rec.decode(temp)
                offset += n
            }
            // 1.0 s trailing-silence flush (NOTES.md: required for the tail).
            val silence = FloatArray(SAMPLE_RATE)
            temp.acceptWaveform(silence, SAMPLE_RATE)
            if (rec.isReady(temp)) rec.decode(temp)
            return rec.getResult(temp).text ?: ""
        } catch (e: Exception) {
            Log.w(TAG, "transcribeOnce failed: ${e.message}")
            return ""
        } finally {
            try {
                temp.release()
            } catch (_: Exception) {
            }
        }
    }
}
