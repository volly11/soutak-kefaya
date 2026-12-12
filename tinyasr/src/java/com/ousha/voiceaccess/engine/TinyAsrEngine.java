package com.ousha.voiceaccess.engine;

import android.content.Context;
import android.content.res.AssetManager;
import android.os.SystemClock;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * The TinyASR streaming engine: TinyASR ar model (TZF7, 12 language slots)
 * + Silero VAD, loaded ON DEMAND only. Trial build: the ONLY speech engine
 * (Misbar/sherpa removed); no engine switch in Settings.
 *
 * Same public method surface as the removed MisbarEngine, so the service,
 * the aligner and the transcriber need only the type rename, not a rewrite:
 *   load(Context): boolean, feed(short[], int), pollText(): String,
 *   startStream(): boolean, stopStream(), release(),
 *   transcribeOnce(short[]): String, isLoaded, isStreaming, loadTimeMs.
 *
 * Differences that matter (pre-merge report §6):
 *  - Model loads from MEMORY (tinyasr_load takes bytes): assets are read
 *    in Java, SHA-256-checked against the documented hashes, then handed
 *    to native code. No file extraction, no INTERNET permission.
 *  - Live session primary language is "ar-EG"; the ar fallback is a
 *    sequential file re-decode of the buffered utterance, NOT a second
 *    live engine (see TinyAsrFallback; one mic, one live session).
 *  - pollText() returns the FULL cumulative text of the open session
 *    (committed words + current partial), exactly like the shipped
 *    MisbarEngine.pollText did — StreamAligner/Aligner109 subtracts the
 *    consumed base itself. A partial REPLACES the previous partial; only
 *    commits append (deduped by committed length, never by string equality).
 *  - Output is clean punctuated Egyptian Arabic WITH spaces — it must
 *    NEVER go through PhonemeNormalizer (that folds ة/ه to ت and strips
 *    spaces, which is for sherpa phoneme garble). Callers use
 *    ArabicTextAdapter instead; the matcher flex-normalizes internally.
 *  - End-of-turn: TinyASR has an EOU head but it emitted no EOU events
 *    on any eval clip, so EOU is ignored; EnergyGate + the existing flush
 *    path stay authoritative, exactly as with sherpa.
 *  - Threading: all public methods are synchronized; single-threaded
 *    decode (RTF ~0.04 on the eval VM — 25x realtime). No core pinning,
 *    no extra threads: the phone stays cool.
 */
public class TinyAsrEngine {

    private static final String TAG = "TinyAsrEngine";

    public static final int SAMPLE_RATE = 16000;

    /** Asset path of the single Arabic model (47,732,701 B uncompressed). */
    public static final String MODEL_ASSET = "tinyasr/ar.tzf";
    /** Asset path of the Silero VAD model (2,204,103 B). */
    public static final String VAD_ASSET = "tinyasr/silero_vad.onnx";

    /** Live session primary language slot (Egyptian dialect slot). */
    public static final String LANG_PRIMARY = "ar-EG";
    /** Fallback language slot for the re-decode (generic Arabic). */
    public static final String LANG_FALLBACK = "ar";

    /** SHA-256 of assets/tinyasr/ar.tzf (gunzipped). */
    static final String MODEL_SHA256 =
            "9d7104277ee5cb5e6e2b66ad135ea1eea841ea43b1eb4108227e1ad47bcfaf41";
    /** SHA-256 of assets/tinyasr/silero_vad.onnx (gunzipped). */
    static final String VAD_SHA256 =
            "f6f4407b41e05e277e7f5cfd9b9ae957b1dfe763c6076a934734c0b448e09b31";

    private volatile boolean isLoaded = false;
    private volatile long loadTimeMs = 0L;
    private volatile boolean isStreaming = false;

    private Context appContext;
    private long modelsHandle = 0L;
    private long sessionHandle = 0L;

    /** Words committed by the live session (final, in order). */
    private final List<String> committed = new ArrayList<String>();
    /** Words of the current open partial (replaced on every push). */
    private final List<String> partial = new ArrayList<String>();

    public boolean isLoaded() {
        return isLoaded;
    }

    public long getLoadTimeMs() {
        return loadTimeMs;
    }

    public boolean isStreaming() {
        return isStreaming;
    }

    /**
     * Load both model files from assets (hash-checked) and hand them to
     * native code. Lazy: call only when listening starts. Safe to call
     * twice (second call is a no-op). Returns false on any failure — the
     * trial has no sherpa to fall back to, so the caller must report it.
     */
    public synchronized boolean load(Context context) {
        if (isLoaded) return true;
        if (context == null) return false;
        appContext = context.getApplicationContext();
        long t0 = SystemClock.elapsedRealtime();
        try {
            byte[] asr = readAsset(appContext.getAssets(), MODEL_ASSET);
            byte[] vad = readAsset(appContext.getAssets(), VAD_ASSET);
            if (asr == null || vad == null) {
                Log.w(TAG, "load failed: model asset missing");
                return false;
            }
            if (!sha256Hex(asr).equals(MODEL_SHA256)) {
                Log.w(TAG, "load failed: ar.tzf hash mismatch");
                return false;
            }
            if (!sha256Hex(vad).equals(VAD_SHA256)) {
                Log.w(TAG, "load failed: silero_vad.onnx hash mismatch");
                return false;
            }
            long handle = TinyAsrJni.nativeLoad(asr, vad);
            // The library copies the bytes; drop the Java copies now.
            asr = null;
            vad = null;
            if (handle == 0L) {
                Log.w(TAG, "load failed: native tinyasr_load returned 0");
                return false;
            }
            modelsHandle = handle;
            loadTimeMs = SystemClock.elapsedRealtime() - t0;
            isLoaded = true;
            Log.i(TAG, "loaded in " + loadTimeMs + "ms (tinyasr v"
                    + TinyAsrJni.nativeVersion() + ", ar-EG primary)");
            return true;
        } catch (Exception e) {
            Log.w(TAG, "load failed: " + e.getMessage());
            modelsHandle = 0L;
            isLoaded = false;
            return false;
        }
    }

    /**
     * Open the live session (ar-EG). The session stays OPEN across
     * commands — never reset per command. Returns false if not loaded.
     */
    public synchronized boolean startStream() {
        if (!isLoaded || modelsHandle == 0L) return false;
        if (sessionHandle != 0L) return true;
        try {
            long s = TinyAsrJni.nativeNewSession(modelsHandle, LANG_PRIMARY);
            if (s == 0L) {
                Log.w(TAG, "startStream failed: native session is 0");
                return false;
            }
            sessionHandle = s;
            committed.clear();
            partial.clear();
            isStreaming = true;
            return true;
        } catch (Exception e) {
            Log.w(TAG, "startStream failed: " + e.getMessage());
            sessionHandle = 0L;
            isStreaming = false;
            return false;
        }
    }

    /**
     * Feed one mic frame (16 kHz mono PCM) to the open session.
     * Only the first [count] samples are used. The library buffers
     * internally (640 ms chunk) and emits on its own cadence; the first
     * partial arrives ~0.4-0.7 s after speech starts. No-op with no
     * session open. Silence frames feed exactly like speech.
     */
    public synchronized void feed(short[] samples, int count) {
        if (sessionHandle == 0L) return;
        if (samples == null || count <= 0) return;
        int n = Math.min(count, samples.length);
        try {
            String events = TinyAsrJni.nativePush(sessionHandle, samples, n);
            applyEvents(events);
        } catch (Exception e) {
            Log.w(TAG, "feed failed: " + e.getMessage());
        }
    }

    /**
     * Full cumulative text of the open session: committed words + the
     * current partial, space-joined. "" when no session is open or
     * nothing has been recognized yet. Raw TinyASR text (punctuated,
     * spaced) — adapt it with ArabicTextAdapter before matching.
     */
    public synchronized String pollText() {
        if (sessionHandle == 0L) return "";
        StringBuilder sb = new StringBuilder();
        for (String w : committed) {
            if (sb.length() > 0) sb.append(' ');
            sb.append(w);
        }
        for (String w : partial) {
            if (sb.length() > 0) sb.append(' ');
            sb.append(w);
        }
        return sb.toString();
    }

    /** Close the live session (drains the final events first). */
    public synchronized void stopStream() {
        if (sessionHandle != 0L) {
            try {
                applyEvents(TinyAsrJni.nativeFinish(sessionHandle));
            } catch (Exception e) {
                Log.w(TAG, "stopStream finish failed: " + e.getMessage());
            } finally {
                try {
                    TinyAsrJni.nativeFreeSession(sessionHandle);
                } catch (Exception ignored) {
                }
                sessionHandle = 0L;
            }
        }
        committed.clear();
        partial.clear();
        isStreaming = false;
    }

    /** Release the session AND the models (memory freed). */
    public synchronized void release() {
        stopStream();
        if (modelsHandle != 0L) {
            try {
                TinyAsrJni.nativeFreeModels(modelsHandle);
            } catch (Exception e) {
                Log.w(TAG, "release failed: " + e.getMessage());
            } finally {
                modelsHandle = 0L;
            }
        }
        isLoaded = false;
    }

    /**
     * One-shot transcription of a complete utterance (16 kHz mono PCM),
     * file-mode decode with the primary language (ar-EG). Loads the
     * models if needed. The live session (if any) is untouched and stays
     * usable afterwards. Returns "" on failure.
     */
    public synchronized String transcribeOnce(short[] samples) {
        return transcribeOnceLang(samples, LANG_PRIMARY);
    }

    /**
     * One-shot transcription with an explicit language slot ("ar" for
     * the fallback re-decode). Same contract as transcribeOnce.
     */
    public synchronized String transcribeOnceLang(short[] samples, String lang) {
        if (samples == null || samples.length == 0) return "";
        if (!isLoaded) {
            Context ctx = appContext;
            if (ctx == null) return "";
            if (!load(ctx)) return "";
        }
        if (modelsHandle == 0L) return "";
        try {
            String text = TinyAsrJni.nativeTranscribeFile(
                    modelsHandle, samples, samples.length,
                    lang == null ? LANG_PRIMARY : lang);
            return text == null ? "" : text;
        } catch (Exception e) {
            Log.w(TAG, "transcribeOnce failed: " + e.getMessage());
            return "";
        }
    }

    // ---- session event handling (JSON from the C API) ----

    /** Fold one push()/finish() event JSON into committed/partial. */
    private void applyEvents(String json) {
        if (json == null || json.length() == 0) return;
        try {
            JSONArray events = new JSONArray(json);
            for (int i = 0; i < events.length(); i++) {
                JSONObject ev = events.optJSONObject(i);
                if (ev == null) continue;
                String type = ev.optString("type", "");
                if ("commit".equals(type)) {
                    appendWords(ev.optJSONArray("words"), committed);
                    partial.clear();
                } else if ("partial".equals(type)) {
                    // A partial REPLACES the previous partial (open + tail).
                    partial.clear();
                    appendWords(ev.optJSONArray("open"), partial);
                    appendWords(ev.optJSONArray("tail"), partial);
                } else if ("replace".equals(type)) {
                    // Paragraph mode only (no tpar loaded here); treat a
                    // replace as a fresh commit set if it ever appears.
                    committed.clear();
                    appendWords(ev.optJSONArray("words"), committed);
                    partial.clear();
                }
                // "eou" and "language": advisory only, ignored by design
                // (EnergyGate stays the single end-of-utterance authority).
            }
        } catch (Exception e) {
            Log.w(TAG, "applyEvents: bad event JSON: " + e.getMessage());
        }
    }

    private static void appendWords(JSONArray words, List<String> dst) {
        if (words == null) return;
        for (int i = 0; i < words.length(); i++) {
            JSONObject w = words.optJSONObject(i);
            if (w == null) continue;
            String text = w.optString("text", "");
            if (text.length() > 0) dst.add(text);
        }
    }

    // ---- asset helpers ----

    private static byte[] readAsset(AssetManager assets, String path)
            throws Exception {
        InputStream in = null;
        try {
            in = assets.open(path);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) >= 0) out.write(buf, 0, n);
            return out.toByteArray();
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
        }
    }

    static String sha256Hex(byte[] data) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] digest = md.digest(data);
        StringBuilder sb = new StringBuilder(digest.length * 2);
        for (byte b : digest) {
            sb.append(String.format(Locale.US, "%02x", b & 0xff));
        }
        return sb.toString();
    }
}
