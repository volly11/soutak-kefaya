import com.ousha.voiceaccess.engine.*;
import com.ousha.voiceaccess.fix.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;

/** 1.0.8 session simulator: replicates ListeningService.listenLoop state machine
 *  (100ms chunks, high-pass, EnergyGate+pre-roll, StreamAligner early-fire,
 *  700ms-silence flush via transcribeOnce, handleRecognized miss/wake/dispatch,
 *  EchoGuard clip mute with virtual clock, COMMAND 6s eid_tani / 10s timeout).
 *  Clips played by app (jahez etc.) mute mic: clipRequested+clipStarted(dur)+clipFinished
 *  modelled at play time; echo audio itself NOT injected unless case wav contains it. */
public class Sim109 {
    static MisbarEngine engine;
    static RegistryMatcher matcher;
    static List<RegistryMatcher.LearnedEntry> learned = new ArrayList<>();
    static final Map<String,Integer> CLIP_MS = Map.of(
        "jahez",720,"hader",720,"tam",600,"eid_tani",1440,"ma_fahemtesh",1200,"ayy_wahed",1040);

    // session state
    static int mode; // 0 WAKE 1 COMMAND
    static EnergyGate gate;
    static List<Short> utterance;
    static long lastSpeechMs, lastHeardMs, lastPolledAt;
    static String lastPolledText;
    static boolean repeatPromptPlayed, wasIdle;
    static short hpPrevX, hpPrevY;
    static int fixLastReadCount;
    static long nowMs;
    static List<String> events;
    static long matchCalls, matchNsTotal, matchNsMax, scoreFormsTotal;
    static String caseName;

    static void ev(String s) {
        String line = String.format("  t=%.1fs %s", (nowMs-clockBase)/1000.0, s);
        events.add(line); System.out.println(line);
    }
    static void playClip(String name) {
        int dur = CLIP_MS.getOrDefault(name, 900);
        EchoGuard.clipRequested();
        EchoGuard.clipStarted(dur);
        EchoGuard.clipFinished();
        ev("CLIP " + name + " (mic muted ~" + (dur+300) + "ms)");
    }
    static void resetStream() {
        StreamAligner.reset();
        engine.stopStream(); engine.startStream();
    }
    static void clearEchoState() {
        utterance.clear(); gate.reset(); resetStream();
    }
    static void highPass(short[] s, int n) {
        for (int i = 0; i < n; i++) {
            short x = s[i];
            int y = (int)((x - hpPrevX) + (hpPrevY * 0.98f));
            y = Math.max(-32768, Math.min(32767, y));
            hpPrevX = x; hpPrevY = (short) y; s[i] = (short) y;
        }
    }
    static RegistryMatcher.MatchResult timedMatch(String text) {
        long sf0 = FlexMatch.scoreFormCalls;
        long t0 = System.nanoTime();
        RegistryMatcher.MatchResult r = matcher.match(text);
        long dt = System.nanoTime() - t0;
        matchCalls++; matchNsTotal += dt; matchNsMax = Math.max(matchNsMax, dt);
        scoreFormsTotal += FlexMatch.scoreFormCalls - sf0;
        return r;
    }
    // StreamAligner calls matcher.match internally; wrap matcher via subclass not possible (final).
    // Instead count via FlexMatch counters around onAudio in bufferAppend.

    static void bufferAppend(short[] s, int n) {
        if (utterance.size() < 480000)
            for (int i = 0; i < n; i++) utterance.add(s[i]);
        long sf0 = FlexMatch.scoreFormCalls;
        long t0 = System.nanoTime();
        String out = StreamAligner.onAudio(engine, matcher, mode, s, n);
        long dt = System.nanoTime() - t0;
        if (FlexMatch.scoreFormCalls > sf0) {
            matchCalls++; matchNsTotal += dt; matchNsMax = Math.max(matchNsMax, dt);
            scoreFormsTotal += FlexMatch.scoreFormCalls - sf0;
            ev(String.format("partial cum=«%s» kind=%s score=%.3f tail=%.3f matchMs=%.1f forms=%d",
                StreamAligner.peekCumulative().isEmpty() && out != null && !out.equals(StreamAligner.LATCH) ? out : StreamAligner.peekCumulative(),
                TaughtFuzzy.lastKind, TaughtFuzzy.lastScore, TaughtFuzzy.lastTail,
                dt/1e6, FlexMatch.scoreFormCalls - sf0));
        }
        if (out != null) {
            if (out.equals(StreamAligner.LATCH)) {
                utterance.clear();
            } else {
                utterance.clear();
                ev("EARLY-FIRE text=«" + out + "»");
                handleRecognized(out, nowMs);
            }
        }
    }
    static void bufferAppendIfStarted(short[] s) {
        if (!utterance.isEmpty()) bufferAppend(s, fixLastReadCount);
    }
    static RegistryMatcher.MatchResult wakeMatch(String norm) {
        for (RegistryMatcher.MatchResult r : matcher.matchAll(norm))
            if (r.getCommand().startsWith("WAKE_")) return r;
        return TaughtFuzzy.wakeMatch(norm, () -> learned);
    }
    static void maybeFlush() {
        if (utterance.isEmpty() || nowMs - lastSpeechMs < 700) return;
        short[] utt = new short[utterance.size()];
        for (int i = 0; i < utt.length; i++) utt[i] = utterance.get(i);
        utterance.clear();
        if (utt.length < 8000) { ev("FLUSH dropped <8000 samples"); return; }
        long t0 = System.nanoTime();
        String text = engine.transcribeOnce(utt);
        ev(String.format("FLUSH utterance=%.2fs decoded=«%s» transcribeMs=%.0f",
            utt.length/16000.0, text, (System.nanoTime()-t0)/1e6));
        if (text.trim().isEmpty()) return;
        if (mode == 0) {
            String norm = PhonemeNormalizer.INSTANCE.normalize(text);
            RegistryMatcher.MatchResult wm = wakeMatch(norm);
            if (wm != null && wm.getCommand().startsWith("WAKE_")) {
                handleRecognized(text, nowMs);
                String rest = norm.replace(wm.getMatchedForm(), "");
                RegistryMatcher.MatchResult m = timedMatch(rest);
                if (m == null || m.getCommand().startsWith("WAKE_")) return;
                ev("DISPATCH(one-breath) " + m.getCommand() + " form=" + m.getMatchedForm());
                EchoGuard.resetCommand(); mode = 0; resetStream();
                return;
            }
        }
        handleRecognized(text, nowMs);
    }
    static void handleRecognized(String text, long now) {
        if (mode == 1 && EchoGuard.isEchoOnly(text)) { ev("handleRecognized echo-only ignored"); return; }
        if (text.equals(lastPolledText) && now - lastPolledAt < 2000) { ev("handleRecognized dedupe"); return; }
        lastPolledText = text; lastPolledAt = now; lastHeardMs = now;
        String norm = PhonemeNormalizer.INSTANCE.normalize(text);
        RegistryMatcher.MatchResult match = timedMatch(norm);
        ev("handleRecognized norm=«" + norm + "» match=" + match
            + " kind=" + TaughtFuzzy.lastKind + String.format(" score=%.3f", TaughtFuzzy.lastScore));
        if (match == null) {
            if (mode != 1 || EchoGuard.isEchoOnly(norm)) return;
            if (EchoGuard.onCommandMiss() < 2) {
                ev("MISS 1 (silent hint, stay COMMAND)");
                resetStream();
                return;
            }
            EchoGuard.resetCommand();
            playClip("ma_fahemtesh");
            ev("MISS 2 -> WAKE");
            mode = 0; resetStream();
            return;
        }
        if (!match.getCommand().startsWith("WAKE_")) {
            // findLearned by matched form (taughtStore) - wake entry check
            boolean isWakeEntry = false;
            for (RegistryMatcher.LearnedEntry e : learned)
                for (String f : e.getForms())
                    if (PhonemeNormalizer.INSTANCE.normalize(f).equals(match.getMatchedForm())
                            && "WAKE_BATAL".equals(e.getPackageName())) isWakeEntry = true;
            if (!isWakeEntry) {
                if (mode == 1) {
                    ev("DISPATCH " + match.getCommand() + " form=" + match.getMatchedForm()
                        + " understood=«" + TaughtFuzzy.lastUnderstood + "»");
                    EchoGuard.resetCommand(); mode = 0; resetStream();
                } else {
                    ev("non-wake in WAKE ignored: " + match.getCommand());
                }
                return;
            }
        }
        EchoGuard.onWake();
        playClip("jahez");
        mode = 1; repeatPromptPlayed = false;
        ev("WAKE -> COMMAND");
    }

    static short[] readWav(Path p) throws Exception {
        byte[] b = Files.readAllBytes(p);
        int off = 12;
        while (off + 8 <= b.length) {
            String id = new String(b, off, 4, "ASCII");
            int sz = (b[off+4]&0xff) | ((b[off+5]&0xff)<<8) | ((b[off+6]&0xff)<<16) | ((b[off+7]&0xff)<<24);
            if (id.equals("data")) {
                short[] s = new short[sz/2];
                for (int i = 0; i < s.length; i++)
                    s[i] = (short)((b[off+8+2*i]&0xff) | (b[off+9+2*i]<<8));
                return s;
            }
            off += 8 + sz + (sz & 1);
        }
        throw new IOException("no data " + p);
    }

    static long clockBase = 0;
    static void resetStatics() {
        try {
            for (String f : new String[]{"muteUntilMs","pendingClips","commandMisses"}) {
                java.lang.reflect.Field fld = EchoGuard.class.getDeclaredField(f);
                fld.setAccessible(true);
                if (fld.getType() == long.class) fld.setLong(null, 0); else fld.setInt(null, 0);
            }
            for (String f : new String[]{"mutedFrameSeen","unmutePending"}) {
                java.lang.reflect.Field fld = EchoGuard.class.getDeclaredField(f);
                fld.setAccessible(true); fld.setBoolean(null, false);
            }
            for (String f : new String[]{"lastPartialNorm","cumulativeNorm","lastFireNorm"}) {
                java.lang.reflect.Field fld = StreamAligner.class.getDeclaredField(f);
                fld.setAccessible(true); fld.set(null, "");
            }
            java.lang.reflect.Field lm = StreamAligner.class.getDeclaredField("lastMode");
            lm.setAccessible(true); lm.setInt(null, -1);
            java.lang.reflect.Field lf = StreamAligner.class.getDeclaredField("lastFireAtMs");
            lf.setAccessible(true); lf.setLong(null, 0);
            java.lang.reflect.Field la = StreamAligner.class.getDeclaredField("latched");
            la.setAccessible(true); la.setBoolean(null, false);
        } catch (Exception e) { throw new RuntimeException(e); }
    }
    static void runCase(String name, short[] pcm, int startMode) {
        caseName = name;
        mode = startMode;
        gate = new EnergyGate();
        utterance = new ArrayList<>();
        lastSpeechMs = clockBase; lastHeardMs = clockBase; lastPolledAt = clockBase - 10000; lastPolledText = "";
        repeatPromptPlayed = false; wasIdle = true;
        hpPrevX = 0; hpPrevY = 0; nowMs = 0;
        events = new ArrayList<>();
        matchCalls = 0; matchNsTotal = 0; matchNsMax = 0; scoreFormsTotal = 0;
        EchoGuard.resetCommand();
        resetStatics();
        resetStream();
        System.out.printf("== CASE %s dur=%.2fs startMode=%s%n", name, pcm.length/16000.0, startMode==0?"WAKE":"COMMAND");
        int totalChunks = (pcm.length + 1600 - 1) / 1600 + 30; // +3s tail
        for (int c = 0; c < totalChunks; c++) {
            short[] chunk = new short[1600];
            int base = c * 1600;
            for (int i = 0; i < 1600 && base + i < pcm.length; i++) chunk[i] = pcm[base+i];
            nowMs = clockBase + c * 100L;
            android.os.SystemClock.simNowMs = nowMs;
            fixLastReadCount = 1600;
            highPass(chunk, 1600);
            if (EchoGuard.isMuted()) {
                if (EchoGuard.noteMutedFrame()) clearEchoState();
                wasIdle = true;
            } else {
                if (EchoGuard.consumeUnmute()) { clearEchoState(); wasIdle = true; ev("unmute, stream reset"); }
                if (gate.process(chunk, 1600) == EnergyGate.GateDecision.FEED) {
                    lastSpeechMs = nowMs;
                    if (wasIdle) {
                        short[] pre = gate.drainPreRoll();
                        if (pre.length > 0) bufferAppend(pre, pre.length);
                        wasIdle = false;
                    }
                    bufferAppend(chunk, 1600);
                } else {
                    bufferAppendIfStarted(chunk);
                    maybeFlush();
                    wasIdle = true;
                }
            }
            if (mode == 1) {
                if (nowMs - lastHeardMs > 10000) {
                    mode = 0; EchoGuard.resetCommand(); resetStream(); ev("COMMAND timeout -> WAKE");
                } else if (nowMs - lastHeardMs > 6000 && !repeatPromptPlayed) {
                    repeatPromptPlayed = true; playClip("eid_tani"); ev("eid_tani prompt");
                }
            }
        }
        clockBase = nowMs + 60000;
        System.out.printf("  END mode=%s matchCalls=%d matchMsTotal=%.0f matchMsAvg=%.1f matchMsMax=%.1f scoreForms=%d%n",
            mode==0?"WAKE":"COMMAND", matchCalls, matchNsTotal/1e6,
            matchCalls==0?0:matchNsTotal/1e6/matchCalls, matchNsMax/1e6, scoreFormsTotal);
    }

    static short[] concat(short[]... parts) {
        int n = 0; for (short[] p : parts) n += p.length;
        short[] out = new short[n]; int o = 0;
        for (short[] p : parts) { System.arraycopy(p, 0, out, o, p.length); o += p.length; }
        return out;
    }
    static short[] sil(double s) { return new short[(int)(s*16000)]; }

    public static void main(String[] args) throws Exception {
        // args: model tokens registry casesDir
        engine = new MisbarEngine();
        engine.load(args[0], args[1]);
        engine.startStream();
        // 1.0.9 gate assumption (task-declared): retaught forms, label + 4 stored forms
        learned.add(new RegistryMatcher.LearnedEntry("افتح على اكسبريس", "com.ali.aliexpresshd",
            Arrays.asList("افتحعلىاكسبريس", "علىاكسبريس", "ءفتحعلاكسبريس", "علاكسبريس")));
        System.out.println("TAUGHT ASSUMPTION retaught-forms label+4 [افتحعلىاكسبريس, علىاكسبريس, ءفتحعلاكسبريس, علاكسبريس]");
        matcher = new RegistryMatcher(new FileInputStream(args[2]), () -> learned);
        System.out.println("registry entries=" + matcher.getEntryCount() + " forms=" + matcher.getFormCount());
        Path cases = Paths.get(args[3]);
        short[] wake = readWav(cases.resolve("field105_wake.wav"));
        // A: full session wake + gap + cmd (gap sweep for cmd4)
        for (int i = 1; i <= 4; i++) {
            short[] cmd = readWav(cases.resolve("field105_cmd" + i + ".wav"));
            runCase("session_wake_cmd" + i + "_gap1.5", concat(sil(0.5), wake, sil(1.5), cmd, sil(0.5)), 0);
        }
        // E: cmd starts during jahez mute (gap 0.3 / 0.8 after wake end)
        short[] cmd4 = readWav(cases.resolve("field105_cmd4.wav"));
        runCase("session_wake_cmd4_gap0.3", concat(sil(0.5), wake, sil(0.3), cmd4, sil(0.5)), 0);
        runCase("session_wake_cmd4_gap0.8", concat(sil(0.5), wake, sil(0.8), cmd4, sil(0.5)), 0);
        // B/C/D: cmd variants in COMMAND
        for (String v : new String[]{"clean","echo","echooverlap","pink10","pink5","pink0"}) {
            for (int i = 1; i <= 4; i++) {
                runCase("cmd" + i + "_" + v, readWav(cases.resolve("field105_cmd" + i + "_" + v + ".wav")), 1);
            }
        }
        // wake variants in WAKE
        for (String v : new String[]{"clean","pink10","pink5","pink0"}) {
            runCase("wake_" + v, readWav(cases.resolve("field105_wake_" + v + ".wav")), 0);
        }
    }
}
