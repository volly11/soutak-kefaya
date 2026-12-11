package sim;

import com.k2fsa.sherpa.onnx.*;
import com.ousha.voiceaccess.engine.EnergyGate;
import java.io.*;
import java.nio.file.*;
import java.util.*;

/**
 * «صوتك كفاية» 1.0.2 ROUND-3 re-verification simulator.
 * Mirrors the FIXED flow exactly as specified:
 *  - EnergyGate copied verbatim from fix-src (diff-verified round 3:
 *    20-frame warmup, floor updated ONLY from frames rms < floor*1.2+50
 *    alpha 0.2, init floor=first frame rms, cap 6000; after warmup
 *    idle-only EMA 0.02; threshold max(400, floor*1.35)).
 *  - ROUND-3 contiguous buffering: once utterance started (first FEED +
 *    pre-roll), IDLE frames also appended until flush (700 ms after last
 *    FEED; append-then-flush, so buffer is contiguous to flush frame).
 *    Gate decides start/end only. Dictation: same contiguous append once
 *    started, flush timing unchanged (>1 s), pre-roll drain/discard kept.
 *  - ROUND-3 wake-priority in WAKE mode: scan matchAll for WAKE_* first;
 *    one-breath remainder strip + re-match + route as round 2.
 *  - Utterance-buffered verify (replaces delta matching): gate FEED frames
 *    buffered, +600 ms pre-roll (drainPreRoll) on first FEED of an utterance;
 *    on gate IDLE with now-lastSpeechMs >= 700 ms flush; utterance < 8000
 *    samples dropped; else transcribeOnce (8000-sample chunk feed,
 *    decode-while-ready, 1 s tail silence) -> handleRecognized(text):
 *    matcher on normalized text; WAKE_* -> «جاهز» + COMMAND, then one-breath
 *    remainder (strip matched wake form from normalized text, re-match,
 *    route non-wake command immediately, back to WAKE); non-wake in COMMAND
 *    -> dispatch -> WAKE; non-wake in WAKE ignored; COMMAND timeout 10 s -> WAKE.
 *    (Wake form heard while already in COMMAND re-triggers «جاهز» and resets
 *    the timeout — needed for repeat/wake-silence-wake; no-match leaves mode
 *    unchanged, timeout governs. Both noted in REPORT-round2.)
 *  - Dictation unchanged from round 1 (FEED frames buffered, pre-roll drained
 *    & discarded, flush on >1 s silence) + diacritics stripped before insert
 *    (strip U+064B..U+065F, U+0670, U+0640).
 *  - Registry from tree-full/assets/registry.json (21 rows; WAKE_BATAL forms
 *    يابطل/يابطر/يابطن/يابت proven; OPEN_CAMERA + كامير/كمير, WAKE_RADAR + ياردر).
 * High-pass filter kept (KEY_HIGH_PASS default true, round-1 mirror).
 * Virtual time: 100 ms frames, frame-start ms. EOF flush labelled as such
 * (simulator boundary; on phone the utterance waits for 700 ms idle).
 */
public class Simulator3 {
    // ---------- PhonemeNormalizer (faithful port, same as round 1) ----------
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
    /** Dictation insert strip: U+064B..U+065F, U+0670, U+0640. */
    static String stripDiacritics(String s) {
        StringBuilder sb = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if ((c >= 0x064B && c <= 0x065F) || c == 0x0670 || c == 0x0640) continue;
            sb.append(c);
        }
        return sb.toString();
    }

    // ---------- RegistryMatcher (faithful port, learned forms empty) ----------
    static class Entry { final String form, command; Entry(String f, String c) { form = f; command = c; } }
    static class Found { final String command, form; final int start;
        Found(String c, String f, int s) { command = c; form = f; start = s; }
        public String toString() { return command + "(" + form + "@" + start + ")"; } }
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
    static List<Found> scanInternal(String normalizedText) {
        List<Found> out = new ArrayList<>();
        StringBuilder sb = new StringBuilder(normalizedText);
        for (Entry e : REGISTRY) {
            int idx = indexOf(sb, e.form, 0);
            while (idx >= 0) {
                out.add(new Found(e.command, e.form, idx));
                for (int i = idx; i < idx + e.form.length(); i++) sb.setCharAt(i, (char) 1);
                idx = indexOf(sb, e.form, 0);
            }
        }
        return out;
    }
    /** Matcher on already-normalized text: first of scan (longest-form-first). */
    static Found matchNorm(String normalizedText) {
        if (normalizedText.isEmpty()) return null;
        List<Found> f = scanInternal(normalizedText);
        return f.isEmpty() ? null : f.get(0);
    }

    // ---------- Sherpa recognizer (same config as round 1) ----------
    static OnlineRecognizer recognizer;
    static long decodeCalls, transcribeCalls;
    static OnlineRecognizer makeRecognizer(String model, String tokens) {
        OnlineModelConfig mc = OnlineModelConfig.builder()
                .setZipformer2Ctc(OnlineZipformer2CtcModelConfig.builder().setModel(model).build())
                .setTokens(tokens).setNumThreads(2).setProvider("cpu").build();
        OnlineRecognizerConfig cfg = OnlineRecognizerConfig.builder()
                .setFeatureConfig(FeatureConfig.builder().setSampleRate(16000).setFeatureDim(80).setDither(0.0f).build())
                .setOnlineModelConfig(mc)
                .setEnableEndpoint(false)
                .setDecodingMethod("greedy_search").build();
        return new OnlineRecognizer(cfg);
    }
    /** transcribeOnce: chunked 8000 feed, decode-while-ready, 1 s tail silence. */
    static String transcribeOnce(short[] samples) {
        transcribeCalls++;
        if (samples.length == 0) return "";
        OnlineStream s = recognizer.createStream();
        try {
            int offset = 0;
            while (offset < samples.length) {
                int n = Math.min(samples.length - offset, 8000);
                float[] buf = new float[n];
                for (int i = 0; i < n; i++) buf[i] = samples[offset + i] / 32768.0f;
                s.acceptWaveform(buf, 16000);
                while (recognizer.isReady(s)) { recognizer.decode(s); decodeCalls++; }
                offset += n;
            }
            s.acceptWaveform(new float[16000], 16000);
            while (recognizer.isReady(s)) { recognizer.decode(s); decodeCalls++; }
            String text = recognizer.getResult(s).getText();
            return text == null ? "" : text.trim();
        } finally { s.release(); }
    }

    // ---------- Case runner ----------
    static class Result {
        String name; int feedFrames, idleFrames, feedWarmup, feedAfterWarmup, wakeHits, dispatches;
        int flushes, eofFlushes, droppedShort, timeouts;
        List<String> events = new ArrayList<>(), dispatchCmds = new ArrayList<>(), utterances = new ArrayList<>();
        String finalMode = ""; int floorEnd, threshEnd, maxFloor, maxThresh;
        long decodeDelta, transcribeDelta;
    }
    static class Ctx {
        Result r; String mode = "WAKE"; long commandSince = -1;
    }
    static void handleRecognized(Ctx ctx, String text, long now) {
        String norm = normalize(text);
        List<Found> all = scanInternal(norm);
        Found m = all.isEmpty() ? null : all.get(0);
        if (ctx.mode.equals("WAKE")) {
            for (Found f : all) if (f.command.startsWith("WAKE_")) { m = f; break; }
        }
        System.out.printf("  t=%.1fs handleRecognized text=«%s» norm=«%s» match=%s allMatches=%s modeBefore=%s%n",
                now / 1000.0, text, norm, m, all, ctx.mode);
        if (m == null) {
            System.out.printf("  t=%.1fs -> no match, mode stays %s%n", now / 1000.0, ctx.mode);
            ctx.r.events.add(now / 1000.0 + "s NO_MATCH norm=«" + norm + "»");
            return;
        }
        if (m.command.startsWith("WAKE_")) {
            ctx.r.wakeHits++;
            ctx.r.events.add(now / 1000.0 + "s WAKE " + m.command + " form=«" + m.form + "» -> جاهز");
            System.out.printf("  t=%.1fs -> جاهز (%s form «%s»), mode=COMMAND (listening)%n",
                    now / 1000.0, m.command, m.form);
            ctx.mode = "COMMAND"; ctx.commandSince = now;
            // one-breath remainder: strip matched wake form, re-match
            String remainder = norm.substring(0, m.start) + norm.substring(m.start + m.form.length());
            if (!remainder.isEmpty()) {
                Found m2 = matchNorm(remainder);
                System.out.printf("  t=%.1fs one-breath remainder=«%s» rematch=%s%n", now / 1000.0, remainder, m2);
                if (m2 != null && !m2.command.startsWith("WAKE_")) {
                    ctx.r.dispatches++; ctx.r.dispatchCmds.add(m2.command);
                    ctx.r.events.add(now / 1000.0 + "s DISPATCH(one-breath) " + m2.command + " form=«" + m2.form + "»");
                    System.out.printf("  t=%.1fs -> DISPATCH %s (one-breath), mode=WAKE%n", now / 1000.0, m2.command);
                    ctx.mode = "WAKE"; ctx.commandSince = -1;
                } else if (m2 != null) {
                    System.out.printf("  t=%.1fs -> remainder is another wake form, stay COMMAND%n", now / 1000.0);
                }
            }
        } else if (ctx.mode.equals("COMMAND")) {
            ctx.r.dispatches++; ctx.r.dispatchCmds.add(m.command);
            ctx.r.events.add(now / 1000.0 + "s DISPATCH " + m.command + " form=«" + m.form + "»");
            System.out.printf("  t=%.1fs -> DISPATCH %s, mode=WAKE%n", now / 1000.0, m.command);
            ctx.mode = "WAKE"; ctx.commandSince = -1;
        } else {
            ctx.r.events.add(now / 1000.0 + "s IGNORED non-wake " + m.command + " in WAKE mode");
            System.out.printf("  t=%.1fs -> non-wake %s in WAKE mode, ignored%n", now / 1000.0, m.command);
        }
    }

    static Result runCase(String name, Path wav, boolean dictation) throws Exception {
        short[] pcm = readWav(wav);
        Result r = new Result(); r.name = name;
        Ctx ctx = new Ctx(); ctx.r = r;
        EnergyGate gate = new EnergyGate();
        long dec0 = decodeCalls, tr0 = transcribeCalls;
        short hpPrevX = 0; float hpPrevY = 0f;
        List<Short> utterance = new ArrayList<>();
        long lastSpeechMs = -100000;         // last FEED frame start (command flow)
        long utteranceSpeechMs = 0;          // dictation flush clock (round-1 mirror)
        boolean wasFeed = false, needPreRollDict = true;
        System.out.printf("[CASE] %s wav=%s dur=%.2fs dictation=%s%n", name, wav.getFileName(), pcm.length / 16000.0, dictation);
        for (int frame = 0, off = 0; off < pcm.length; frame++, off += 1600) {
            int count = Math.min(1600, pcm.length - off);
            short[] buf = Arrays.copyOfRange(pcm, off, off + count);
            long now = frame * 100L;
            for (int i = 0; i < count; i++) {   // highPassFilter verbatim
                short s = buf[i];
                short y = (short) Math.max(-32768, Math.min(32767, (int) ((s - hpPrevX) + hpPrevY * 0.98f)));
                hpPrevX = s; hpPrevY = y; buf[i] = y;
            }
            int floorBefore = gate.getNoiseFloor(), threshBefore = gate.getEffectiveThreshold();
            EnergyGate.GateDecision d = gate.process(buf, count);
            r.maxFloor = Math.max(r.maxFloor, gate.getNoiseFloor());
            r.maxThresh = Math.max(r.maxThresh, gate.getEffectiveThreshold());
            if (frame == 0 || frame == 4 || frame == 9 || frame == 14 || frame == 19 || frame == 20 || frame == 29 || frame == 49)
                System.out.printf("  t=%.1fs gateTrace frame=%d floor=%d thresh=%d rms=%d %s%n",
                        now / 1000.0, frame, gate.getNoiseFloor(), gate.getEffectiveThreshold(), gate.getLastRms(), d);
            if (d == EnergyGate.GateDecision.FEED) {
                r.feedFrames++;
                if (frame < 20) r.feedWarmup++; else r.feedAfterWarmup++;
                if (!wasFeed)
                    System.out.printf("  t=%.1fs FEED-START rms=%d floor(before)=%d thresh(before)=%d mode=%s%n",
                            now / 1000.0, gate.getLastRms(), floorBefore, threshBefore, ctx.mode);
                lastSpeechMs = now;
                if (dictation) {
                    if (needPreRollDict) { gate.drainPreRoll(); needPreRollDict = false; }
                    if (utterance.size() < 480000) for (int i = 0; i < count; i++) utterance.add(buf[i]);
                    utteranceSpeechMs = now;
                } else {
                    if (utterance.isEmpty()) {
                        short[] pre = gate.drainPreRoll();
                        for (short v : pre) utterance.add(v);
                        System.out.printf("  t=%.1fs pre-roll buffered %d samples (%.2fs)%n",
                                now / 1000.0, pre.length, pre.length / 16000.0);
                    }
                    for (int i = 0; i < count; i++) utterance.add(buf[i]);
                }
                wasFeed = true;
            } else {
                r.idleFrames++;
                if (wasFeed)
                    System.out.printf("  t=%.1fs IDLE (feed ended) rms=%d floor=%d thresh=%d mode=%s buffered=%d%n",
                            now / 1000.0, gate.getLastRms(), gate.getNoiseFloor(), gate.getEffectiveThreshold(),
                            ctx.mode, utterance.size());
                if (!utterance.isEmpty()) {
                    // contiguous: IDLE frames inside an utterance are kept
                    if (!dictation || utterance.size() < 480000)
                        for (int i = 0; i < count; i++) utterance.add(buf[i]);
                }
                if (!dictation && !utterance.isEmpty() && now - lastSpeechMs >= 700) {
                    flushUtterance(ctx, utterance, now, false);
                }
                if (dictation && !utterance.isEmpty() && now - utteranceSpeechMs > 1000) {
                    short[] u = toArray(utterance); utterance.clear(); r.flushes++;
                    String text = transcribeOnce(u);
                    String stripped = stripDiacritics(text);
                    r.utterances.add(text + " || stripped: " + stripped);
                    System.out.printf("  t=%.1fs DICTATION flush utterance=%.2fs text=«%s» stripped=«%s»%n",
                            now / 1000.0, u.length / 16000.0, text, stripped);
                }
                needPreRollDict = true;
                wasFeed = false;
            }
            if (!dictation && ctx.mode.equals("COMMAND") && ctx.commandSince >= 0 && now - ctx.commandSince >= 10000) {
                System.out.printf("  t=%.1fs COMMAND timeout 10s -> WAKE%n", now / 1000.0);
                r.events.add(now / 1000.0 + "s COMMAND_TIMEOUT");
                r.timeouts++; ctx.mode = "WAKE"; ctx.commandSince = -1;
            }
        }
        long eofNow = (pcm.length / 1600) * 100L;
        if (!utterance.isEmpty()) {
            if (dictation) {
                short[] u = toArray(utterance); r.flushes++; r.eofFlushes++;
                String text = transcribeOnce(u);
                String stripped = stripDiacritics(text);
                r.utterances.add(text + " || stripped: " + stripped);
                System.out.printf("  EOF DICTATION flush utterance=%.2fs text=«%s» stripped=«%s»%n",
                        u.length / 16000.0, text, stripped);
            } else {
                flushUtterance(ctx, utterance, eofNow, true);
            }
        }
        r.finalMode = ctx.mode;
        r.floorEnd = gate.getNoiseFloor(); r.threshEnd = gate.getEffectiveThreshold();
        r.decodeDelta = decodeCalls - dec0; r.transcribeDelta = transcribeCalls - tr0;
        System.out.printf("[RESULT] %s feed=%d (warmup=%d afterWarmup=%d) idle=%d transcribeCalls=%d decodes=%d "
                        + "flushes=%d eofFlushes=%d droppedShort=%d wakeHits=%d dispatches=%s timeouts=%d finalMode=%s "
                        + "floorEnd=%d threshEnd=%d maxFloor=%d maxThresh=%d%n",
                name, r.feedFrames, r.feedWarmup, r.feedAfterWarmup, r.idleFrames, r.transcribeDelta, r.decodeDelta,
                r.flushes, r.eofFlushes, r.droppedShort, r.wakeHits, r.dispatchCmds, r.timeouts, r.finalMode,
                r.floorEnd, r.threshEnd, r.maxFloor, r.maxThresh);
        System.out.printf("[RESULT] %s events=%s utterances=%s%n", name, r.events, r.utterances);
        return r;
    }
    static short[] toArray(List<Short> l) {
        short[] u = new short[l.size()];
        for (int i = 0; i < u.length; i++) u[i] = l.get(i);
        return u;
    }
    static void flushUtterance(Ctx ctx, List<Short> utterance, long now, boolean eof) {
        short[] u = toArray(utterance); utterance.clear();
        ctx.r.flushes++; if (eof) ctx.r.eofFlushes++;
        if (u.length < 8000) {
            ctx.r.droppedShort++;
            System.out.printf("  t=%.1fs %sFLUSH DROPPED utterance=%d samples (<8000), no decode%n",
                    now / 1000.0, eof ? "EOF " : "", u.length);
            ctx.r.events.add(now / 1000.0 + "s DROPPED_SHORT " + u.length);
            return;
        }
        String text = transcribeOnce(u);
        ctx.r.utterances.add(text);
        System.out.printf("  t=%.1fs %sFLUSH utterance=%d samples (%.2fs) decoded=«%s» norm=«%s»%n",
                now / 1000.0, eof ? "EOF " : "", u.length, u.length / 16000.0, text, normalize(text));
        handleRecognized(ctx, text, now);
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
        System.out.println("registry rows=" + RegistryData.ROWS.length + " entries(forms)=" + REGISTRY.size());
        for (Entry e : REGISTRY) System.out.println("  " + e.command + " «" + e.form + "»");
        for (String probe : new String[]{"يابطل", "يابطرءفتحلكاميرت", "يابطلافتحلكاميرت", "افتحلكمر", "يارادار", "كامير", "كمير", "ياردر", "ءرتحلكميرت", "ياردرفيتنامطبيارادت"})
            System.out.println("[UNIT] matchNorm(«" + probe + "») -> " + matchNorm(probe) + " all=" + scanInternal(probe));
        // text-level handleRecognized sequence probes (logic verification)
        {
            Ctx c = new Ctx(); c.r = new Result();
            System.out.println("[SEQ] wake then separate command text:");
            handleRecognized(c, "ءِيَاابَطَل", 0);
            handleRecognized(c, "ءَرَفتَحَلكَاامِۦۦرَ", 3000);
            System.out.println("[SEQ] one-breath wake+command text:");
            handleRecognized(c, "يَاابَطَرَءَفتَحَلكَاامِۦۦرَ", 6000);
            System.out.println("[SEQ] command alone in WAKE, non-wake in COMMAND:");
            handleRecognized(c, "ءَرَفتَحَلكَاامِۦۦرَ", 9000);
            handleRecognized(c, "ءِيَاابَطَل", 12000);
            handleRecognized(c, "لجَوحَلو", 15000);
            System.out.printf("[SEQ] wakeHits=%d dispatches=%s finalMode=%s%n", c.r.wakeHits, c.r.dispatchCmds, c.mode);
        }
        long t0 = System.currentTimeMillis();
        recognizer = makeRecognizer(model, tokens);
        System.out.println("recognizer loaded in " + (System.currentTimeMillis() - t0) + "ms");

        String[][] plan = {
            {"R3-1_silence10", "silence10.wav", "cmd"},
            {"R3-2_batal_med_clear", "batal_med_clear.wav", "cmd"},
            {"R3-2_batal_med_slow_clear", "batal_med_slow_clear.wav", "cmd"},
            {"R3-2_batal_med_fast_clear", "batal_med_fast_clear.wav", "cmd"},
            {"R3-2_batal_low_clear", "batal_low_clear.wav", "cmd"},
            {"R3-2x_batal_repeat_clear", "batal_repeat_clear.wav", "cmd"},
            {"R3-3_batal_med_noise_snr10", "batal_med_noise_snr10.wav", "cmd"},
            {"R3-3_batal_med_noise_snr5", "batal_med_noise_snr5.wav", "cmd"},
            {"R3-3x_batal_repeat_noise_snr10", "batal_repeat_noise_snr10.wav", "cmd"},
            {"R3-3x_batal_repeat_noise_snr5", "batal_repeat_noise_snr5.wav", "cmd"},
            {"R3-4_user_wake_clear", "user_wake_clear.wav", "cmd"},
            {"R3-4_user_wake_noise_snr10", "user_wake_noise_snr10.wav", "cmd"},
            {"R3-4_user_wake_noise_snr5", "user_wake_noise_snr5.wav", "cmd"},
            {"R3-4x_user_wakecmd_clear", "user_wakecmd_clear.wav", "cmd"},
            {"R3-4x_user_wakecmd_noise_snr10", "user_wakecmd_noise_snr10.wav", "cmd"},
            {"R3-5_batal_cmd_onebreath", "batal_cmd_clear.wav", "cmd"},
            {"R3-5_batal_gap_cmd", "batal_gap_cmd_clear.wav", "cmd"},
            {"R3-6_tts_nonwake", "tts_nonwake.wav", "cmd"},
            {"R3-6_user_nonwake", "user_nonwake.wav", "cmd"},
            {"R3-7_user_wake_silence_wake", "user_wake_silence_wake.wav", "cmd"},
            {"R3-7_batal_wake_silence11_wake", "round2_batal_wake_silence11_wake.wav", "cmd"},
            {"R3-7x_tts_radar_wake_silence11_wake", "tts_wake_silence11_wake.wav", "cmd"},
            {"R3-8_batal_repeat5", "batal_repeat5_clear.wav", "cmd"},
            {"R3-8x_user_repeat5", "user_repeat5.wav", "cmd"},
            {"R3-9_noise_only_snr5level_10s", "round2_noise_only_snr5level_10s.wav", "cmd"},
            {"R3-9x_noise_only_snr5level_12s", "noise_only_snr5level.wav", "cmd"},
            {"R3-10_dictation_clear", "tts_dictation_clear.wav", "dict"},
            {"R3-10_dictation_noise_snr10", "tts_dictation_noise_snr10.wav", "dict"},
            {"R3-11_batal_wake_cmd_sep25", "round2_batal_wake_cmd_sep25.wav", "cmd"},
            {"R3-11x_tts_radar_wakecmd_gap", "tts_wakecmd_gap_clear.wav", "cmd"},
        };
        if (args.length > 3 && args[3].equals("steady")) {
            plan = new String[][]{
                {"R3S-2_batal_med_clear", "round2_steady_batal_med_clear.wav", "cmd"},
                {"R3S-2_batal_med_slow_clear", "round2_steady_batal_med_slow_clear.wav", "cmd"},
                {"R3S-2_batal_med_fast_clear", "round2_steady_batal_med_fast_clear.wav", "cmd"},
                {"R3S-2_batal_low_clear", "round2_steady_batal_low_clear.wav", "cmd"},
                {"R3S-5_batal_cmd_onebreath", "round2_steady_batal_cmd_clear.wav", "cmd"},
                {"R3S-5_batal_gap_cmd", "round2_steady_batal_gap_cmd_clear.wav", "cmd"},
                {"R3S-11_batal_wake_cmd_sep25", "round2_steady_round2_batal_wake_cmd_sep25.wav", "cmd"},
                {"R3S-4x_user_wakecmd_clear", "round2_steady_user_wakecmd_clear.wav", "cmd"},
                {"R3S-10_dictation_clear", "round2_steady_tts_dictation_clear.wav", "dict"},
            };
        }
        if (args.length > 3 && args[3].equals("extra")) {
            plan = new String[][]{
                {"R3X_steady_batal_wake_timeout12", "round2_steady_batal_wake_timeout12.wav", "cmd"},
                {"R3X_steady_batal_wake_cmd_slow", "round2_steady_batal_wake_cmd_slow.wav", "cmd"},
                {"R3X_steady_batal_wake_cmd_fast", "round2_steady_batal_wake_cmd_fast.wav", "cmd"},
            };
        }
        List<Result> results = new ArrayList<>();
        for (String[] c : plan) results.add(runCase(c[0], cases.resolve(c[1]), c[2].equals("dict")));
        System.out.println("\n===== ROUND3 SUMMARY =====");
        for (Result r : results)
            System.out.printf("%-38s feed=%-4d(warm=%d,after=%d) transcribe=%d decodes=%-4d flush=%d(eof=%d,drop=%d) "
                            + "wake=%d dispatch=%s timeout=%d finalMode=%s floorEnd=%d threshEnd=%d utterances=%s%n",
                    r.name, r.feedFrames, r.feedWarmup, r.feedAfterWarmup, r.transcribeDelta, r.decodeDelta,
                    r.flushes, r.eofFlushes, r.droppedShort, r.wakeHits, r.dispatchCmds, r.timeouts, r.finalMode,
                    r.floorEnd, r.threshEnd, r.utterances);
        recognizer.release();
    }
}
