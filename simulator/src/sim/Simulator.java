package sim;

import com.k2fsa.sherpa.onnx.*;
import com.ousha.voiceaccess.engine.EnergyGate;
import java.io.*;
import java.nio.file.*;
import java.util.*;

/**
 * «صوتك كفاية» 1.0.2 listening simulator.
 * Mirrors ListeningService.listenLoop + handleRecognized + dictation buffering,
 * MisbarEngine.feed/pollText, RegistryMatcher/PhonemeNormalizer semantics,
 * ArabicDictation.transcribe algorithm, and the FIXED EnergyGate (copied verbatim).
 * Virtual time: 100 ms frames fed as fast as decode allows (faster-but-faithful;
 * frame order, gate state, dedup/timeout logic use virtual ms exactly as phone).
 */
public class Simulator {
    // ---------- PhonemeNormalizer (faithful port) ----------
    static boolean isStripMark(int cp) {
        if (cp == 1600) return true;
        if ((1611 <= cp && cp < 1632) || cp == 1648) return true;
        if (1750 <= cp && cp < 1757) return true;
        if (1759 <= cp && cp < 1765) return true;
        if (1767 > cp || cp >= 1769) return 1770 <= cp && cp < 1774;
        return true;
    }
    static String normalize(String s) {
        if (s.length() == 0) return "";
        StringBuilder sb = new StringBuilder(s.length());
        int prev = -1, i = 0;
        while (i < s.length()) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp != 32 && cp != 160) {
                if (cp == 1765) cp = 1608;
                else if (cp == 1766) cp = 1610;
                if (!isStripMark(cp) && cp != prev) { sb.appendCodePoint(cp); prev = cp; }
            }
        }
        return sb.toString().replace((char) 1577, (char) 1578).replace((char) 1607, (char) 1578);
    }

    // ---------- RegistryMatcher (faithful port, learned forms empty) ----------
    static class Entry { final String form, command; Entry(String f, String c) { form = f; command = c; } }
    static class Found { final String command, form; final int start;
        Found(String c, String f, int s) { command = c; form = f; start = s; } }
    static final List<Entry> REGISTRY = new ArrayList<>();
    static {
        for (String[] row : RegistryData.ROWS)
            for (int i = 1; i < row.length; i++) {
                String n = normalize(row[i]);
                if (!n.isEmpty()) REGISTRY.add(new Entry(n, row[0]));
            }
        REGISTRY.sort((a, b) -> {
            int c = Integer.compare(b.form.length(), a.form.length());
            return c != 0 ? c : a.form.compareTo(b.form);
        });
    }
    static int indexOf(StringBuilder sb, String form, int from) {
        int length = sb.length() - form.length();
        if (from > length) return -1;
        while (true) {
            boolean ok = true;
            for (int i = 0; i < form.length(); i++)
                if (sb.charAt(from + i) != form.charAt(i)) { ok = false; break; }
            if (ok) return from;
            if (from == length) return -1;
            from++;
        }
    }
    static List<Found> scanInternal(String text) {
        List<Found> out = new ArrayList<>();
        StringBuilder sb = new StringBuilder(text);
        for (Entry e : REGISTRY) {
            int idx = indexOf(sb, e.form, 0);
            while (idx >= 0) {
                // NEAREST place-follow rule: no NEAREST row in cleaned registry, kept for fidelity (never fires)
                out.add(new Found(e.command, e.form, idx));
                for (int i = idx; i < idx + e.form.length(); i++) sb.setCharAt(i, (char) 1);
                idx = indexOf(sb, e.form, 0);
            }
        }
        return out;
    }
    /** RegistryMatcher.match: first of scan() = longest-form-first order, NOT position order. */
    static Found match(String rawText) {
        String n = normalize(rawText);
        if (n.isEmpty()) return null;
        List<Found> f = scanInternal(n);
        return f.isEmpty() ? null : f.get(0);
    }

    // ---------- Sherpa engine (MisbarEngine config, JVM builder API) ----------
    static OnlineRecognizer recognizer;       // command engine
    static OnlineRecognizer dictRecognizer;   // ArabicDictation's own recognizer
    static OnlineStream stream;
    static String lastPolledText = "";
    static long decodeCalls, feedCalls;

    static OnlineRecognizer makeRecognizer(String model, String tokens) {
        OnlineModelConfig mc = OnlineModelConfig.builder()
                .setZipformer2Ctc(OnlineZipformer2CtcModelConfig.builder().setModel(model).build())
                .setTokens(tokens).setNumThreads(2).setProvider("cpu").build();
        OnlineRecognizerConfig cfg = OnlineRecognizerConfig.builder()
                .setFeatureConfig(FeatureConfig.builder().setSampleRate(16000).setFeatureDim(80).setDither(0.0f).build())
                .setOnlineModelConfig(mc)
                .setEnableEndpoint(false)               // MisbarEngine/ArabicDictation config: endpoint disabled
                .setDecodingMethod("greedy_search").build();
        return new OnlineRecognizer(cfg);
    }
    static void startStream() { stream = recognizer.createStream(); lastPolledText = ""; }
    static void stopStream() { if (stream != null) { stream.release(); stream = null; } lastPolledText = ""; }
    /** MisbarEngine.feed: acceptWaveform + single isReady/decode (not a while loop). */
    static void engineFeed(short[] samples, int count) {
        if (stream == null || count <= 0) return;
        count = Math.min(count, samples.length);
        float[] f = new float[count];
        for (int i = 0; i < count; i++) f[i] = samples[i] / 32768.0f;
        stream.acceptWaveform(f, 16000);
        feedCalls++;
        if (recognizer.isReady(stream)) { recognizer.decode(stream); decodeCalls++; }
    }
    /** MisbarEngine.pollText: delta vs lastPolledText by prefix. */
    static String pollText() {
        if (stream == null) return "";
        String text = recognizer.getResult(stream).getText();
        if (text == null) return "";
        String delta = text.startsWith(lastPolledText) ? text.substring(lastPolledText.length()) : text;
        lastPolledText = text;
        return delta;
    }
    static String fullText() {
        if (stream == null) return "";
        String t = recognizer.getResult(stream).getText();
        return t == null ? "" : t;
    }
    /** ArabicDictation.transcribe algorithm verbatim (8000-sample chunks, while-decode, 1 s tail). */
    static String transcribe(short[] samples) {
        if (samples.length == 0) return "";
        OnlineStream s = dictRecognizer.createStream();
        try {
            int offset = 0;
            while (offset < samples.length) {
                int n = Math.min(samples.length - offset, 8000);
                float[] buf = new float[n];
                for (int i = 0; i < n; i++) buf[i] = samples[offset + i] / 32768.0f;
                s.acceptWaveform(buf, 16000);
                while (dictRecognizer.isReady(s)) dictRecognizer.decode(s);
                offset += n;
            }
            s.acceptWaveform(new float[16000], 16000);
            while (dictRecognizer.isReady(s)) dictRecognizer.decode(s);
            String text = dictRecognizer.getResult(s).getText();
            return text == null ? "" : text.trim();
        } finally { s.release(); }
    }

    // ---------- Case runner: ListeningService mirror ----------
    static class Result {
        String name; int feedFrames, idleFrames, oldGateFeedFrames, wakeHits, dispatches, maFahemtesh;
        List<String> events = new ArrayList<>(), dispatchCmds = new ArrayList<>(), dictTexts = new ArrayList<>();
        String finalText = "", finalMode = "";
        int floorEnd, threshEnd, floorAtFirstFeed = -1, threshAtFirstFeed = -1, rmsAtFirstFeed = -1;
        long decodeDelta, feedDelta; int maxFloor, maxThresh;
    }

    static boolean NOHP=false, CUMULATIVE=false, TAILFLUSH=false, UTT=false;
    static Result runCase(String name, Path wav, boolean dictation) throws Exception {
        short[] pcm = readWav(wav);
        Result r = new Result(); r.name = name;
        EnergyGate gate = new EnergyGate();
        startStream();
        long dec0 = decodeCalls, feed0 = feedCalls;
        String mode = "WAKE";
        String lastHeardText = ""; long lastPolledAt = -100000, lastHeardMs = 0;
        boolean needPreRoll = true, repeatPrompt = false;
        short hpPrevX = 0; float hpPrevY = 0f;
        List<Short> utterance = new ArrayList<>(); long utteranceSpeechMs = 0;
        boolean wasFeed = false;
        System.out.printf("[CASE] %s wav=%s dur=%.2fs dictation=%s%n", name, wav.getFileName(), pcm.length / 16000.0, dictation);
        for (int frame = 0, off = 0; off < pcm.length; frame++, off += 1600) {
            int count = Math.min(1600, pcm.length - off);
            short[] buf = Arrays.copyOfRange(pcm, off, off + count);
            long now = frame * 100L;
            // highPassFilter (KEY_HIGH_PASS default true), verbatim formula
            for (int i = 0; !NOHP && i < count; i++) {
                short s = buf[i];
                short y = (short) Math.max(-32768, Math.min(32767, (int) ((s - hpPrevX) + hpPrevY * 0.98f)));
                hpPrevX = s; hpPrevY = y; buf[i] = y;
            }
            int floorBefore = gate.getNoiseFloor(), threshBefore = gate.getEffectiveThreshold();
            EnergyGate.GateDecision d = gate.process(buf, count);
            r.maxFloor = Math.max(r.maxFloor, gate.getNoiseFloor());
            r.maxThresh = Math.max(r.maxThresh, gate.getEffectiveThreshold());
            if (gate.getLastRms() >= 400) r.oldGateFeedFrames++;   // old fixed-400 gate would FEED
            if (frame == 4 || frame == 9 || frame == 19)
                System.out.printf("  t=%.1fs gate floor=%d thresh=%d rms=%d %s%n",
                        now / 1000.0, gate.getNoiseFloor(), gate.getEffectiveThreshold(), gate.getLastRms(), d);
            if (d == EnergyGate.GateDecision.FEED) {
                r.feedFrames++;
                if (!wasFeed) {
                    System.out.printf("  t=%.1fs FEED-START rms=%d floor(before)=%d thresh(before)=%d mode=%s%n",
                            now / 1000.0, gate.getLastRms(), floorBefore, threshBefore, mode);
                    if (r.floorAtFirstFeed < 0) {
                        r.floorAtFirstFeed = floorBefore; r.threshAtFirstFeed = threshBefore;
                        r.rmsAtFirstFeed = gate.getLastRms();
                    }
                }
                if (needPreRoll) {
                    short[] pre = gate.drainPreRoll();
                    if (pre.length > 0 && !dictation) engineFeed(pre, pre.length);
                    // dictation: engine released on phone; pre-roll drained & discarded, utterance gets FEED frames only
                    needPreRoll = false;
                }
                if (dictation || UTT) {
                    if (utterance.size() < 480000) for (int i = 0; i < count; i++) utterance.add(buf[i]);
                    utteranceSpeechMs = now;
                }
                if (!dictation && !UTT) {
                    engineFeed(buf, count);
                    String delta = pollText();
                    if (!delta.isBlank()) {
                        // handleRecognized mirror
                        if (!delta.equals(lastHeardText) || now - lastPolledAt >= 2000) {
                            lastHeardText = delta; lastPolledAt = now; lastHeardMs = now;
                            String norm = normalize(CUMULATIVE ? fullText() : delta);
                            Found m = match(CUMULATIVE ? fullText() : norm);
                            System.out.printf("  t=%.1fs delta=«%s» norm=«%s» match=%s mode=%s%n",
                                    now / 1000.0, delta, norm,
                                    m == null ? "null" : m.command + "(" + m.form + ")", mode);
                            if (m == null) {
                                if (mode.equals("COMMAND")) {
                                    r.maFahemtesh++; r.events.add(now / 1000.0 + "s MA_FAHEMTESH");
                                    System.out.printf("  t=%.1fs -> ما فهمتش, mode=WAKE%n", now / 1000.0);
                                    mode = "WAKE";
                                }
                            } else if (!m.command.startsWith("WAKE_")) {
                                if (mode.equals("COMMAND")) {
                                    r.dispatches++; r.dispatchCmds.add(m.command);
                                    r.events.add(now / 1000.0 + "s DISPATCH " + m.command);
                                    System.out.printf("  t=%.1fs -> DISPATCH %s, mode=WAKE%n", now / 1000.0, m.command);
                                    mode = "WAKE";
                                } else {
                                    System.out.printf("  t=%.1fs -> non-wake in WAKE mode, ignored%n", now / 1000.0);
                                }
                            } else {
                                r.wakeHits++; r.events.add(now / 1000.0 + "s WAKE " + m.command);
                                System.out.printf("  t=%.1fs -> جاهز (%s), mode=COMMAND%n", now / 1000.0, m.command);
                                mode = "COMMAND"; repeatPrompt = false;
                            }
                        } else {
                            System.out.printf("  t=%.1fs delta=«%s» DEDUP-ignored (<2s same text)%n", now / 1000.0, delta);
                        }
                    }
                }
                wasFeed = true;
            } else {
                r.idleFrames++;
                if (wasFeed)
                    System.out.printf("  t=%.1fs IDLE (feed ended) rms=%d floor=%d thresh=%d mode=%s%n",
                            now / 1000.0, gate.getLastRms(), gate.getNoiseFloor(), gate.getEffectiveThreshold(), mode);
                if ((dictation || UTT) && !utterance.isEmpty() && now - utteranceSpeechMs > 1000) {
                    short[] u = new short[utterance.size()];
                    for (int i = 0; i < u.length; i++) u[i] = utterance.get(i);
                    utterance.clear();
                    String text = transcribe(u);
                    r.dictTexts.add(text);
                    System.out.printf("  t=%.1fs %s flush utterance=%.2fs text=«%s» norm=«%s» match=%s mode=%s%n",
                            now / 1000.0, dictation?"DICTATION":"UTT", u.length / 16000.0, text, normalize(text),
                            match(text)==null?"null":match(text).command+"("+match(text).form+")", mode);
                    if (UTT && !dictation) {
                        Found m = match(text);
                        if (m == null) { if (mode.equals("COMMAND")) { r.maFahemtesh++; mode="WAKE"; } }
                        else if (m.command.startsWith("WAKE_")) { r.wakeHits++; r.events.add(now/1000.0+"s UTT_WAKE "+m.command); mode="COMMAND"; lastHeardMs=now; }
                        else if (mode.equals("COMMAND")) { r.dispatches++; r.dispatchCmds.add(m.command); r.events.add(now/1000.0+"s UTT_DISPATCH "+m.command); mode="WAKE"; }
                    }
                }
                if (TAILFLUSH && wasFeed && !dictation) {
                    engineFeed(new short[16000], 16000);
                    String delta = pollText();
                    System.out.printf("  t=%.1fs TAILFLUSH delta=«%s» norm=«%s» match=%s full=«%s»%n",
                            now/1000.0, delta, normalize(delta),
                            match(delta)==null?"null":match(delta).command, fullText());
                    if (match(delta)!=null && match(delta).command.startsWith("WAKE_")) { r.wakeHits++; r.events.add(now/1000.0+"s TAILFLUSH_WAKE"); }
                    if (CUMULATIVE && match(fullText())!=null) System.out.printf("  t=%.1fs TAILFLUSH cumulative match=%s%n", now/1000.0, match(fullText()).command);
                }
                needPreRoll = true;
                wasFeed = false;
            }
            if (!dictation && mode.equals("COMMAND")) {
                if (now - lastHeardMs > 10000) {
                    System.out.printf("  t=%.1fs COMMAND timeout 10s -> WAKE%n", now / 1000.0);
                    r.events.add(now / 1000.0 + "s COMMAND_TIMEOUT");
                    mode = "WAKE";
                } else if (now - lastHeardMs > 6000 && !repeatPrompt) {
                    repeatPrompt = true;
                    System.out.printf("  t=%.1fs repeat prompt (عيد تاني؟)%n", now / 1000.0);
                }
            }
        }
        if ((dictation || UTT) && !utterance.isEmpty()) {
            short[] u = new short[utterance.size()];
            for (int i = 0; i < u.length; i++) u[i] = utterance.get(i);
            String text = transcribe(u);
            r.dictTexts.add(text);
            System.out.printf("  EOF %s flush utterance=%.2fs text=«%s» norm=«%s» match=%s mode=%s%n",
                    dictation?"DICTATION":"UTT", u.length / 16000.0, text, normalize(text),
                    match(text)==null?"null":match(text).command, mode);
            if (UTT && !dictation) {
                Found m = match(text);
                if (m != null && m.command.startsWith("WAKE_")) { r.wakeHits++; mode="COMMAND"; }
                else if (m != null && mode.equals("COMMAND")) { r.dispatches++; r.dispatchCmds.add(m.command); mode="WAKE"; }
            }
        }
        r.finalText = fullText(); r.finalMode = mode;
        r.floorEnd = gate.getNoiseFloor(); r.threshEnd = gate.getEffectiveThreshold();
        r.decodeDelta = decodeCalls - dec0; r.feedDelta = feedCalls - feed0;
        stopStream();
        System.out.printf("[RESULT] %s feedFrames=%d idleFrames=%d oldGateFeedFrames=%d engineFeeds=%d decodes=%d "
                        + "wakeHits=%d dispatches=%s maFahemtesh=%d finalMode=%s floorEnd=%d threshEnd=%d maxFloor=%d maxThresh=%d%n",
                name, r.feedFrames, r.idleFrames, r.oldGateFeedFrames, r.feedDelta, r.decodeDelta,
                r.wakeHits, r.dispatchCmds, r.maFahemtesh, mode, r.floorEnd, r.threshEnd, r.maxFloor, r.maxThresh);
        System.out.printf("[RESULT] %s events=%s dictTexts=%s finalStreamText=«%s»%n",
                name, r.events, r.dictTexts, r.finalText);
        return r;
    }

    static short[] readWav(Path p) throws Exception {
        byte[] all = Files.readAllBytes(p);
        for (int i = 12; i + 8 <= all.length;) {
            String id = new String(all, i, 4, "ASCII");
            int size = (all[i + 4] & 0xff) | ((all[i + 5] & 0xff) << 8) | ((all[i + 6] & 0xff) << 16) | ((all[i + 7] & 0xff) << 24);
            if (id.equals("data")) {
                int n = Math.min(size, all.length - (i + 8)) / 2;
                short[] out = new short[n];
                for (int j = 0; j < n; j++)
                    out[j] = (short) ((all[i + 8 + 2 * j] & 0xff) | (all[i + 9 + 2 * j] << 8));
                return out;
            }
            i += 8 + size + (size % 2);
        }
        throw new RuntimeException("no data chunk in " + p);
    }

    public static void main(String[] args) throws Exception {
        String model = args[0], tokens = args[1];
        Path cases = Paths.get(args[2]);
        System.out.println("registry entries=" + REGISTRY.size());
        for (Entry e : REGISTRY) System.out.println("  " + e.command + " «" + e.form + "»");
        // text-level matcher unit checks
        for (String probe : new String[]{"افتحلكمر", "افتح الكاميرا", "يارادار", "يا رادار افتح الكاميرا", "انا رايح السوق"})
            System.out.println("[UNIT] match(«" + probe + "») norm=«" + normalize(probe) + "» -> "
                    + (match(probe) == null ? "null" : match(probe).command + "(" + match(probe).form + ")"));
        long t0 = System.currentTimeMillis();
        recognizer = makeRecognizer(model, tokens);
        dictRecognizer = makeRecognizer(model, tokens);
        System.out.println("recognizers loaded in " + (System.currentTimeMillis() - t0) + "ms");

        String[][] plan = {
            {"1_silence10", "silence10.wav", "cmd"},
            {"2_user_wake_clear", "user_wake_clear.wav", "cmd"},
            {"2b_tts_wake_clear", "tts_wake_clear.wav", "cmd"},
            {"3_tts_wakecmd_clear", "tts_wakecmd_clear.wav", "cmd"},
            {"3b_tts_wakecmd_gap_clear", "tts_wakecmd_gap_clear.wav", "cmd"},
            {"3c_user_wakecmd_clear", "user_wakecmd_clear.wav", "cmd"},
            {"4_tts_nonwake", "tts_nonwake.wav", "cmd"},
            {"4b_user_nonwake", "user_nonwake.wav", "cmd"},
            {"5_user_wake_silence_wake", "user_wake_silence_wake.wav", "cmd"},
            {"5b_tts_wake_silence11_wake", "tts_wake_silence11_wake.wav", "cmd"},
            {"6_tts_repeat5_gap", "tts_repeat5_gap.wav", "cmd"},
            {"6b_user_repeat5", "user_repeat5.wav", "cmd"},
            {"7_tts_wake_noise_snr10", "tts_wake_noise_snr10.wav", "cmd"},
            {"7_tts_wake_noise_snr5", "tts_wake_noise_snr5.wav", "cmd"},
            {"7_tts_wakecmd_gap_noise_snr10", "tts_wakecmd_gap_noise_snr10.wav", "cmd"},
            {"7_tts_wakecmd_gap_noise_snr5", "tts_wakecmd_gap_noise_snr5.wav", "cmd"},
            {"7b_user_wake_noise_snr10", "user_wake_noise_snr10.wav", "cmd"},
            {"7b_user_wake_noise_snr5", "user_wake_noise_snr5.wav", "cmd"},
            {"7b_user_wakecmd_noise_snr10", "user_wakecmd_noise_snr10.wav", "cmd"},
            {"7b_user_wakecmd_noise_snr5", "user_wakecmd_noise_snr5.wav", "cmd"},
            {"8_tts_dictation_clear", "tts_dictation_clear.wav", "dict"},
            {"8_tts_dictation_noise_snr10", "tts_dictation_noise_snr10.wav", "dict"},
            {"8b_user_dictation_wakecmd", "user_dictation_wakecmd.wav", "dict"},
            {"9_noise_only_snr5level", "noise_only_snr5level.wav", "cmd"},
        };
        String variant = args.length > 3 ? args[3] : "app";
        NOHP = variant.contains("nohp"); CUMULATIVE = variant.contains("cum"); TAILFLUSH = variant.contains("tail"); UTT = variant.contains("utt");
        System.out.println("[VARIANT] " + variant + " NOHP=" + NOHP + " CUMULATIVE=" + CUMULATIVE + " TAILFLUSH=" + TAILFLUSH);
        if (variant.contains("batal")) {
            for (String v : new String[]{"batal_med","batal_med_slow","batal_med_fast","batal_low","batal_repeat","batal_cmd"}) {
                short[] raw = readWav(cases.resolve("raw_" + v + ".wav"));
                String text = transcribe(raw);
                System.out.printf("[BATAL-PROBE] %s dur=%.2fs transcribe=«%s» norm=«%s» match=%s%n",
                        v, raw.length/16000.0, text, normalize(text),
                        match(text)==null?"null":match(text).command+"("+match(text).form+")");
            }
            String[][] bplan = {
                {"B1_batal_med_clear","batal_med_clear.wav","cmd"},
                {"B1_batal_med_slow_clear","batal_med_slow_clear.wav","cmd"},
                {"B1_batal_med_fast_clear","batal_med_fast_clear.wav","cmd"},
                {"B1_batal_low_clear","batal_low_clear.wav","cmd"},
                {"B1_batal_repeat_clear","batal_repeat_clear.wav","cmd"},
                {"B2_batal_cmd_clear","batal_cmd_clear.wav","cmd"},
                {"B2_batal_gap_cmd_clear","batal_gap_cmd_clear.wav","cmd"},
                {"B3_batal_med_noise_snr10","batal_med_noise_snr10.wav","cmd"},
                {"B3_batal_med_noise_snr5","batal_med_noise_snr5.wav","cmd"},
                {"B3_batal_repeat_noise_snr10","batal_repeat_noise_snr10.wav","cmd"},
                {"B3_batal_repeat_noise_snr5","batal_repeat_noise_snr5.wav","cmd"},
                {"B4_batal_repeat5_clear","batal_repeat5_clear.wav","cmd"},
            };
            List<Result> br = new ArrayList<>();
            for (String[] c : bplan) br.add(runCase(c[0], cases.resolve(c[1]), false));
            System.out.println("\n===== BATAL SUMMARY variant=" + variant + " =====");
            for (Result r : br)
                System.out.printf("%-32s feed=%-4d decodes=%-4d wake=%d dispatch=%s final=«%s» normFinal=«%s»%n",
                        r.name, r.feedFrames, r.decodeDelta, r.wakeHits, r.dispatchCmds, r.finalText, normalize(r.finalText));
            recognizer.release(); dictRecognizer.release();
            return;
        }
        List<Result> results = new ArrayList<>();
        for (String[] c : plan) {
            if (!variant.equals("app") && !(c[0].startsWith("2") || c[0].startsWith("3") || c[0].startsWith("6_tts") || c[0].startsWith("7_tts_wake") || c[0].startsWith("7_tts_wakecmd") || c[0].startsWith("9"))) continue;
            results.add(runCase(c[0], cases.resolve(c[1]), c[2].equals("dict")));
        }
        System.out.println("\n===== SUMMARY =====");
        for (Result r : results)
            System.out.printf("%-34s feed=%-4d oldGateFeed=%-4d decodes=%-4d wake=%d dispatch=%s maFahemtesh=%d "
                            + "floorEnd=%d threshEnd=%d dict=%s final=«%s»%n",
                    r.name, r.feedFrames, r.oldGateFeedFrames, r.decodeDelta, r.wakeHits,
                    r.dispatchCmds, r.maFahemtesh, r.floorEnd, r.threshEnd, r.dictTexts, r.finalText);
        recognizer.release(); dictRecognizer.release();
    }
}
