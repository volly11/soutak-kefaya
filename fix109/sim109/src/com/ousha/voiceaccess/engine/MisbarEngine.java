package com.ousha.voiceaccess.engine;

import com.k2fsa.sherpa.onnx.*;

/** JVM port of shipped 1.0.8 MisbarEngine streaming semantics (jadx decompile):
 *  feed() = acceptWaveform + decode ONCE if ready (not while);
 *  pollText() = delta vs lastPolledText, full text if not prefix-extending;
 *  transcribeOnce() = 8000-sample chunks, decode-while-ready, +1s tail, decode ONCE.
 *  Recognizer config identical: zipformer2-CTC int8, greedy, 16k/80, 2 threads, endpoint off. */
public final class MisbarEngine {
    private OnlineRecognizer recognizer;
    private OnlineStream stream;
    private String lastPolledText = "";
    private volatile boolean isLoaded;

    public boolean getIsLoaded() { return isLoaded; }

    public synchronized boolean load(String model, String tokens) {
        if (isLoaded) return true;
        OnlineModelConfig mc = OnlineModelConfig.builder()
            .setZipformer2Ctc(OnlineZipformer2CtcModelConfig.builder().setModel(model).build())
            .setTokens(tokens).setNumThreads(2).setProvider("cpu").build();
        OnlineRecognizerConfig cfg = OnlineRecognizerConfig.builder()
            .setFeatureConfig(FeatureConfig.builder().setSampleRate(16000).setFeatureDim(80).setDither(0.0f).build())
            .setOnlineModelConfig(mc).setEnableEndpoint(false)
            .setDecodingMethod("greedy_search").build();
        recognizer = new OnlineRecognizer(cfg);
        isLoaded = true;
        return true;
    }
    public synchronized boolean startStream() {
        if (recognizer == null) return false;
        if (stream != null) return true;
        stream = recognizer.createStream();
        lastPolledText = "";
        return true;
    }
    public synchronized void feed(short[] samples, int count) {
        if (recognizer == null || stream == null || count <= 0) return;
        int n = Math.min(count, samples.length);
        float[] f = new float[n];
        for (int i = 0; i < n; i++) f[i] = samples[i] / 32768.0f;
        stream.acceptWaveform(f, 16000);
        if (recognizer.isReady(stream)) recognizer.decode(stream);
    }
    public synchronized String pollText() {
        if (recognizer == null || stream == null) return "";
        String text = recognizer.getResult(stream).getText();
        if (text == null) return "";
        lastPolledText = text;
        return text;  // 1.0.9: full text (replace semantics), delta logic deleted
    }
    /** Simulator-only peek at full current partial (not in shipped code). */
    public synchronized String peekText() {
        if (recognizer == null || stream == null) return "";
        String t = recognizer.getResult(stream).getText();
        return t == null ? "" : t;
    }
    public synchronized void stopStream() {
        if (stream != null) { stream.release(); stream = null; }
        lastPolledText = "";
    }
    public synchronized String transcribeOnce(short[] samples) {
        if (samples.length == 0 || recognizer == null) return "";
        OnlineStream s = recognizer.createStream();
        try {
            int i = 0;
            while (i < samples.length) {
                int n = Math.min(samples.length - i, 8000);
                float[] f = new float[n];
                for (int j = 0; j < n; j++) f[j] = samples[i + j] / 32768.0f;
                s.acceptWaveform(f, 16000);
                while (recognizer.isReady(s)) recognizer.decode(s);
                i += n;
            }
            s.acceptWaveform(new float[16000], 16000);
            if (recognizer.isReady(s)) recognizer.decode(s);
            String text = recognizer.getResult(s).getText();
            return text == null ? "" : text;
        } finally { s.release(); }
    }
}
