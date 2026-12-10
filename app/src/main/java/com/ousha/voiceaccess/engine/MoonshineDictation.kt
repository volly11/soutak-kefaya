package com.ousha.voiceaccess.engine

import android.content.Context
import android.util.Log
import com.k2fsa.sherpa.onnx.FeatureConfig
import com.k2fsa.sherpa.onnx.OfflineModelConfig
import com.k2fsa.sherpa.onnx.OfflineMoonshineModelConfig
import com.k2fsa.sherpa.onnx.OfflineRecognizer
import com.k2fsa.sherpa.onnx.OfflineRecognizerConfig
import com.k2fsa.sherpa.onnx.OfflineStream

/**
 * Free offline dictation via Moonshine Base Arabic v2 (sherpa-onnx
 * OfflineRecognizer). Loads ONLY in dictation mode, unloaded after.
 *
 * Verified against the vendored AAR with `javap` — see
 * `build/engine-test/sherpa-api-javap.txt`:
 *   - `OfflineRecognizer(AssetManager, OfflineRecognizerConfig)`
 *   - `OfflineMoonshineModelConfig(preprocessor, encoder, uncachedDecoder,
 *     cachedDecoder, mergedDecoder, qnnConfig)`
 *   - `OfflineModelConfig(..., moonshine, ..., tokens, numThreads, ...)`
 *   - `createStream()` / `decode(stream)` / `getResult(stream).text`
 *   - `OfflineStream.acceptWaveform(samples: FloatArray, sampleRate: Int)`
 *
 * Two facts from the upstream C++ source
 * (`offline-recognizer-impl.cc`, sherpa-onnx) decide the config:
 *   1. The Moonshine implementation is chosen when `moonshine.preprocessor`
 *      is non-empty OR when `model_type == "moonshine"`. Our staged model
 *      has NO preprocessor file (only encoder + merged decoder), so
 *      `modelType = "moonshine"` MUST be set explicitly — otherwise the
 *      fallback loads the encoder and reads its metadata to guess the type.
 *   2. The staged release ships a single merged decoder
 *      (`decoder_model_merged.ort`, 105 MB); `uncachedDecoder` and
 *      `cachedDecoder` stay empty.
 *
 * NEVER resident at the same time as the Zipformer stream in normal
 * listening: the caller (ListeningService, Worker C) MUST unload one
 * before loading the other — both models together are ~200 MB of weights
 * plus two ONNX runtimes, and the phone only needs one at a time.
 * The free dictation decision (Moonshine, NON-COMMERCIAL license) requires
 * the LICENSE file bundled in assets and "Powered by Moonshine AI" in
 * About (Worker D).
 *
 * Asset paths: CI downloads the Moonshine models at build time with a
 * SHA-256 check (ARCHITECTURE.md — NOT committed, decoder alone is
 * 105 MB > GitHub's 100 MB limit) and must place them under
 * `app/src/main/assets/moonshine/` with exactly these names. If CI puts
 * them elsewhere, update the three constants below — nothing else changes.
 */
class MoonshineDictation {

    companion object {
        private const val TAG = "MoonshineDictation"

        const val SAMPLE_RATE = 16000

        const val ENCODER_ASSET = "moonshine/encoder_model.ort"
        const val MERGED_DECODER_ASSET = "moonshine/decoder_model_merged.ort"
        const val TOKENS_ASSET = "moonshine/tokens.txt"

        /** Recognizer threads — same modest count as the Zipformer engine. */
        const val NUM_THREADS = 2
    }

    @Volatile
    var isLoaded: Boolean = false
        private set

    private var recognizer: OfflineRecognizer? = null

    /**
     * Load encoder + merged decoder + tokens from assets.
     * Call ONLY in dictation mode; unload with [release] when done.
     * Returns true on success.
     */
    @Synchronized
    fun load(context: Context): Boolean {
        if (isLoaded) return true
        return try {
            val featConfig = FeatureConfig(sampleRate = SAMPLE_RATE, featureDim = 80)
            val moonshineConfig = OfflineMoonshineModelConfig(
                preprocessor = "",
                encoder = ENCODER_ASSET,
                uncachedDecoder = "",
                cachedDecoder = "",
                mergedDecoder = MERGED_DECODER_ASSET,
            )
            val modelConfig = OfflineModelConfig(
                moonshine = moonshineConfig,
                tokens = TOKENS_ASSET,
                numThreads = NUM_THREADS,
                provider = "cpu",
                // REQUIRED: no preprocessor file exists, so the model type
                // must be named explicitly (see class doc, fact 1).
                modelType = "moonshine",
            )
            val config = OfflineRecognizerConfig(
                featConfig = featConfig,
                modelConfig = modelConfig,
                decodingMethod = "greedy_search",
            )
            recognizer = OfflineRecognizer(context.assets, config)
            isLoaded = true
            Log.i(TAG, "loaded (threads=$NUM_THREADS)")
            true
        } catch (e: Exception) {
            Log.w(TAG, "load failed: ${e.message}")
            recognizer = null
            isLoaded = false
            false
        }
    }

    /**
     * Transcribe one complete utterance (16 kHz mono PCM) to Arabic words
     * with punctuation — this is the WORD model, unlike the Zipformer
     * phoneme engine. Returns "" when not loaded, on empty input, or on
     * failure. The returned text is trimmed; it is NOT normalized with
     * [PhonemeNormalizer] (that is for phonemes, not words).
     */
    @Synchronized
    fun transcribe(samples: ShortArray): String {
        val rec = recognizer ?: return ""
        if (samples.isEmpty()) return ""
        val stream: OfflineStream = try {
            rec.createStream()
        } catch (e: Exception) {
            Log.w(TAG, "transcribe: createStream failed: ${e.message}")
            return ""
        }
        try {
            val floats = FloatArray(samples.size) { samples[it] / 32768.0f }
            stream.acceptWaveform(floats, SAMPLE_RATE)
            rec.decode(stream)
            return rec.getResult(stream).text?.trim() ?: ""
        } catch (e: Exception) {
            Log.w(TAG, "transcribe failed: ${e.message}")
            return ""
        } finally {
            try {
                stream.release()
            } catch (_: Exception) {
            }
        }
    }

    /** Unload the models (call when leaving dictation mode). */
    @Synchronized
    fun release() {
        try {
            recognizer?.release()
        } catch (e: Exception) {
            Log.w(TAG, "release failed: ${e.message}")
        } finally {
            recognizer = null
            isLoaded = false
        }
    }
}
