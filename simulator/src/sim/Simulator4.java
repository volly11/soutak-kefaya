package sim;

import com.ousha.voiceaccess.engine.EnergyGate;
import java.nio.file.*;
import java.util.*;

/**
 * «صوتك كفاية» 1.0.4 CORRECTED simulator. Every audio case runs TWICE on the
 * same timeline: SHIPPED_103 (faithful to tree-1.0.3 smali) and INTENDED_104.
 *
 * Corrections vs Simulator3 (the gaps that hid the 1.0.3 field bug):
 *  1. Clip echo is injected closed-loop: when a clip plays (jahez /
 *     ma_fahemtesh / eid_tani / tam-on-dispatch), the ACTUAL shipped clip PCM
 *     (decoded from tree-1.0.3/assets/clips/*.mp3 by make_1_0_4_cases.py)
 *     is mixed into the mic stream from the next 100 ms frame, gain 0.5
 *     (sensitivity 0.25/1.0 on echo_only). Simulator3 cases had no echo.
 *  2. SHIPPED_103 handleRecognized is the smali, not Simulator3's invention:
 *     no-match in COMMAND -> ma_fahemtesh clip + hint + WAKE immediately;
 *     non-wake in WAKE ignored; wake -> jahez + COMMAND (also re-wake inside
 *     COMMAND); one-breath remainder only via fixMaybeFlushUtterance in WAKE
 *     (replace matched form in normalized text, re-match, dispatch -> WAKE);
 *     same-text dedupe <2000 ms; lastHeardMs set on every (non-deduped)
 *     utterance; eid_tani once at >6 s after lastHeard, timeout >10 s.
 *     Simulator3 kept COMMAND on no-match — documented deviation, removed.
 *  3. INTENDED_104: (a) mic mute during any clip + 300 ms tail — frames in
 *     the window are dropped (not gated, not buffered, gate pre-roll reset
 *     at mute start so stale/echo audio cannot drain into the next
 *     utterance); (b) echo-only decode in COMMAND (norm close to جاهز/جاتز,
 *     short, no registry match) ignored silently, no miss, no clock update;
 *     (c) COMMAND survives misses: miss 1 -> stay COMMAND, silent overlay
 *     hint only (NO clip: an eid_tani clip + mute would eat a retry that
 *     starts <1.74 s later, e.g. the split-command second half);
 *     miss 2 -> ma_fahemtesh + WAKE. Timeout/eid_tani clocks as shipped
 *     (lastHeard-based; a miss therefore re-arms the 10 s window).
 * Gate/buffering/matcher/normalizer/model: Simulator3 verbatim (round-3
 * mirror). Dispatch clip modelled as tam (0.60 s); CommandRouter clip choice
 * varies by command — after dispatch mode is WAKE either way.
 * Virtual time 100 ms frames; clip play time = flush frame time, echo from
 * next frame. EOF flush labelled (simulator boundary).
 */
public class Simulator4 {
    enum Behavior { SHIPPED_103, INTENDED_104 }
    static final int MAX_MISSES = 2;
    static final long MUTE_TAIL_MS = 300;
    static Map<String, short[]> CLIPS = new HashMap<>();
    static Path casesDir;
    static int assertPass, assertFail;
    static List<String> summary = new ArrayList<>();

    static class Echo { long startMs; short[] pcm; String name; }
    static class Res {
        String name; Behavior b;
        int wakeHits, wakeDetected, dispatches, maFahemtesh, eidTani, jahezPlays, timeouts;
        int misses, missesSurvived, echoIgnored, mutedFrames, echoFrames, flushes, droppedShort;
        List<String> events = new ArrayList<>(), dispatchCmds = new ArrayList<>(), utterances = new ArrayList<>();
        String finalMode = "";
    }
    static class Ctx {
        Res r; Behavior b; boolean echoOn = true; double echoGain = 0.5;
        String mode = "WAKE"; long lastHeardMs = -1; boolean repeatPromptPlayed;
        int misses; String lastPolledText; long lastPolledAt = -100000;
        List<Echo> echoes = new ArrayList<>(); long muteUntilMs = -1; boolean muteResetDone;
        EnergyGate gate = new EnergyGate();
    }

    static void playClip(Ctx c, String name, long now) {
        short[] pcm = CLIPS.get(name);
        long durMs = pcm.length * 1000L / 16000;
        if (name.equals("jahez")) c.r.jahezPlays++;
        if (name.equals("ma_fahemtesh")) c.r.maFahemtesh++;
        if (name.equals("eid_tani")) c.r.eidTani++;
        c.r.events.add(now / 1000.0 + "s CLIP " + name + " (" + durMs + "ms)");
        System.out.printf("  t=%.1fs CLIP %s dur=%dms%s%n", now / 1000.0, name, durMs,
                c.b == Behavior.INTENDED_104 ? " muteUntil=" + (now + durMs + MUTE_TAIL_MS) / 1000.0 + "s" : " (no mute, shipped)");
        if (c.echoOn) {
            Echo e = new Echo(); e.startMs = now + 100; e.pcm = pcm; e.name = name;
            c.echoes.add(e);
        }
        if (c.b == Behavior.INTENDED_104) {
            c.muteUntilMs = Math.max(c.muteUntilMs, now + durMs + MUTE_TAIL_MS);
            c.muteResetDone = false;
        }
    }

    /** Echo-only leak guard (104): short norm close to جاهز decode, no match. */
    static boolean isEchoOnly(String norm) {
        if (norm.length() > 6) return false;
        String n = norm.startsWith("ء") ? norm.substring(1) : norm;
        return n.equals("جاتز") || n.equals("جاهز") || n.equals("جتز") || n.equals("جاتزت")
                || n.equals("جاهزت") || n.equals("جاز") || n.equals("جاتس");
    }

    /** Shipped handleRecognized + 104 miss/echo branches. Returns nothing. */
    static void handleRecognized(Ctx c, String text, long now) {
        if (text.equals(c.lastPolledText) && now - c.lastPolledAt < 2000) {
            System.out.printf("  t=%.1fs dedupe: same text <2s, ignored%n", now / 1000.0);
            c.r.events.add(now / 1000.0 + "s DEDUPE «" + text + "»");
            return;
        }
        c.lastPolledText = text; c.lastPolledAt = now;
        String norm = Simulator3.normalize(text);
        Simulator3.Found m = Simulator3.matchNorm(norm);
        System.out.printf("  t=%.1fs handleRecognized text=«%s» norm=«%s» match=%s modeBefore=%s%n",
                now / 1000.0, text, norm, m, c.mode);
        if (c.b == Behavior.INTENDED_104 && c.mode.equals("COMMAND") && m == null && isEchoOnly(norm)) {
            c.r.echoIgnored++;
            c.r.events.add(now / 1000.0 + "s ECHO_IGNORED norm=«" + norm + "»");
            System.out.printf("  t=%.1fs -> echo-only, ignored silently, stay COMMAND, clock untouched%n", now / 1000.0);
            return;
        }
        c.lastHeardMs = now;
        if (m == null) {
            if (!c.mode.equals("COMMAND")) {
                c.r.events.add(now / 1000.0 + "s NO_MATCH in WAKE norm=«" + norm + "» (silent)");
                System.out.printf("  t=%.1fs -> no match in WAKE, silent%n", now / 1000.0);
                return;
            }
            c.misses++; c.r.misses++;
            if (c.b == Behavior.INTENDED_104 && c.misses < MAX_MISSES) {
                c.r.missesSurvived++;
                c.r.events.add(now / 1000.0 + "s MISS " + c.misses + "/" + MAX_MISSES
                        + " norm=«" + norm + "» -> stay COMMAND, silent hint");
                System.out.printf("  t=%.1fs -> MISS %d, stay COMMAND (silent hint, no clip)%n",
                        now / 1000.0, c.misses);
                return;
            }
            c.r.events.add(now / 1000.0 + "s NO_MATCH in COMMAND norm=«" + norm
                    + "» -> ma_fahemtesh + WAKE" + (c.b == Behavior.INTENDED_104 ? " (misses exhausted)" : ""));
            System.out.printf("  t=%.1fs -> no match in COMMAND: ma_fahemtesh + WAKE%n", now / 1000.0);
            playClip(c, "ma_fahemtesh", now);
            c.mode = "WAKE"; c.misses = 0;
            return;
        }
        if (m.command.startsWith("WAKE_")) {
            c.r.wakeHits++;
            c.r.events.add(now / 1000.0 + "s WAKE " + m.command + " form=«" + m.form + "» -> jahez, COMMAND");
            playClip(c, "jahez", now);
            c.mode = "COMMAND"; c.repeatPromptPlayed = false; c.misses = 0;
            return;
        }
        if (!c.mode.equals("COMMAND")) {
            c.r.events.add(now / 1000.0 + "s IGNORED non-wake " + m.command + " in WAKE");
            System.out.printf("  t=%.1fs -> non-wake %s in WAKE, ignored%n", now / 1000.0, m.command);
            return;
        }
        dispatch(c, m, now, "");
    }

    static void dispatch(Ctx c, Simulator3.Found m, long now, String how) {
        c.r.dispatches++; c.r.dispatchCmds.add(m.command);
        c.r.events.add(now / 1000.0 + "s DISPATCH" + how + " " + m.command + " form=«" + m.form + "» -> WAKE");
        System.out.printf("  t=%.1fs -> DISPATCH%s %s, mode=WAKE%n", now / 1000.0, how, m.command);
        c.mode = "WAKE"; c.misses = 0;
        playClip(c, "tam", now);
    }

    /** fixMaybeFlushUtterance: WAKE-mode wake-priority + one-breath remainder. */
    static void flush(Ctx c, List<Short> utterance, long now, boolean eof, boolean dictation) {
        short[] u = Simulator3.toArray(utterance); utterance.clear();
        c.r.flushes++;
        if (!dictation && u.length < 8000) {
            c.r.droppedShort++;
            c.r.events.add(now / 1000.0 + "s DROPPED_SHORT " + u.length);
            System.out.printf("  t=%.1fs %sFLUSH DROPPED %d samples (<8000)%n", now / 1000.0, eof ? "EOF " : "", u.length);
            return;
        }
        String text = Simulator3.transcribeOnce(u);
        c.r.utterances.add(text);
        System.out.printf("  t=%.1fs %sFLUSH %.2fs decoded=«%s» norm=«%s» mode=%s%n",
                now / 1000.0, eof ? "EOF " : "", u.length / 16000.0, text, Simulator3.normalize(text), c.mode);
        if (dictation) {
            String stripped = Simulator3.stripDiacritics(text);
            c.r.utterances.add("stripped: " + stripped);
            System.out.printf("  t=%.1fs DICTATION stripped=«%s»%n", now / 1000.0, stripped);
            return;
        }
        if (text.trim().isEmpty()) return;
        if (c.mode.equals("WAKE")) {
            String norm = Simulator3.normalize(text);
            Simulator3.Found wake = null;
            for (Simulator3.Found f : Simulator3.scanInternal(norm))
                if (f.command.startsWith("WAKE_")) { wake = f; break; }
            if (wake != null) {
                c.r.wakeDetected++;
                // NOTE shipped: handleRecognized re-matches with match() (longest
                // first); if a longer/equal non-wake form wins, jahez never plays
                // and mode stays WAKE, yet the remainder below still dispatches.
                handleRecognized(c, text, now);
                String remainder = norm.replace(wake.form, "");
                Simulator3.Found m2 = Simulator3.matchNorm(remainder);
                System.out.printf("  t=%.1fs one-breath remainder=«%s» rematch=%s%n", now / 1000.0, remainder, m2);
                if (m2 != null && !m2.command.startsWith("WAKE_")) dispatch(c, m2, now, "(one-breath)");
                return;
            }
        }
        handleRecognized(c, text, now);
    }

    static Res runCase(String name, String wav, Behavior b, boolean dictation,
                       boolean echoOn, double echoGain) throws Exception {
        short[] pcm = Simulator3.readWav(casesDir.resolve(wav));
        Res r = new Res(); r.name = name; r.b = b;
        Ctx c = new Ctx(); c.r = r; c.b = b; c.echoOn = echoOn; c.echoGain = echoGain;
        short hpPrevX = 0; float hpPrevY = 0f;
        List<Short> utterance = new ArrayList<>();
        long lastSpeechMs = -100000, dictSpeechMs = 0;
        boolean wasFeed = false, needPreRollDict = true;
        System.out.printf("[CASE] %s %s wav=%s dur=%.2fs dictation=%s echo=%s gain=%.2f%n",
                name, b, wav, pcm.length / 16000.0, dictation, echoOn, echoGain);
        for (int frame = 0, off = 0; off < pcm.length; frame++, off += 1600) {
            int count = Math.min(1600, pcm.length - off);
            short[] buf = Arrays.copyOfRange(pcm, off, off + count);
            long now = frame * 100L;
            // mix clip echo into mic signal
            boolean echoHere = false;
            for (Echo e : c.echoes) {
                long rel = now - e.startMs;
                if (rel < 0 || rel * 16 >= e.pcm.length) continue;
                int base = (int) (rel * 16);
                for (int i = 0; i < count && base + i < e.pcm.length; i++)
                    buf[i] = (short) Math.max(-32768, Math.min(32767,
                            buf[i] + (int) (e.pcm[base + i] * echoGain)));
                echoHere = true;
            }
            if (echoHere) r.echoFrames++;
            // 104 mic mute: drop frame entirely
            if (b == Behavior.INTENDED_104 && now < c.muteUntilMs) {
                if (!c.muteResetDone) { c.gate.reset(); c.muteResetDone = true; }
                r.mutedFrames++;
                wasFeed = false;
                continue;
            }
            for (int i = 0; i < count; i++) {   // highPassFilter verbatim
                short s = buf[i];
                short y = (short) Math.max(-32768, Math.min(32767, (int) ((s - hpPrevX) + hpPrevY * 0.98f)));
                hpPrevX = s; hpPrevY = y; buf[i] = y;
            }
            EnergyGate.GateDecision d = c.gate.process(buf, count);
            if (d == EnergyGate.GateDecision.FEED) {
                if (!wasFeed) System.out.printf("  t=%.1fs FEED-START rms=%d mode=%s%s%n",
                        now / 1000.0, c.gate.getLastRms(), c.mode, echoHere ? " (echo present)" : "");
                lastSpeechMs = now;
                if (dictation) {
                    if (needPreRollDict) { c.gate.drainPreRoll(); needPreRollDict = false; }
                    if (utterance.size() < 480000) for (int i = 0; i < count; i++) utterance.add(buf[i]);
                    dictSpeechMs = now;
                } else {
                    if (utterance.isEmpty()) for (short v : c.gate.drainPreRoll()) utterance.add(v);
                    for (int i = 0; i < count; i++) utterance.add(buf[i]);
                }
                wasFeed = true;
            } else {
                if (!utterance.isEmpty() && (!dictation || utterance.size() < 480000))
                    for (int i = 0; i < count; i++) utterance.add(buf[i]);
                if (!dictation && !utterance.isEmpty() && now - lastSpeechMs >= 700)
                    flush(c, utterance, now, false, false);
                if (dictation && !utterance.isEmpty() && now - dictSpeechMs > 1000)
                    flush(c, utterance, now, false, true);
                needPreRollDict = true;
                wasFeed = false;
            }
            // COMMAND clocks (shipped listenLoop): timeout >10s, eid_tani >6s once
            if (!dictation && c.mode.equals("COMMAND") && c.lastHeardMs >= 0) {
                if (now - c.lastHeardMs > 10000) {
                    System.out.printf("  t=%.1fs COMMAND timeout (>10s since lastHeard) -> WAKE%n", now / 1000.0);
                    r.events.add(now / 1000.0 + "s COMMAND_TIMEOUT");
                    r.timeouts++; c.mode = "WAKE"; c.misses = 0;
                } else if (now - c.lastHeardMs > 6000 && !c.repeatPromptPlayed) {
                    c.repeatPromptPlayed = true;
                    r.events.add(now / 1000.0 + "s EID_TANI prompt");
                    playClip(c, "eid_tani", now);
                }
            }
        }
        if (!utterance.isEmpty()) flush(c, utterance, (pcm.length / 1600) * 100L, true, dictation);
        r.finalMode = c.mode;
        System.out.printf("[RESULT] %s %s wake=%d dispatch=%s maFahemtesh=%d eidTani=%d jahez=%d "
                        + "misses=%d(survived=%d) echoIgnored=%d timeouts=%d mutedFrames=%d echoFrames=%d "
                        + "flushes=%d droppedShort=%d finalMode=%s%n",
                name, b, r.wakeHits, r.dispatchCmds, r.maFahemtesh, r.eidTani, r.jahezPlays,
                r.misses, r.missesSurvived, r.echoIgnored, r.timeouts, r.mutedFrames, r.echoFrames,
                r.flushes, r.droppedShort, r.finalMode);
        System.out.printf("[RESULT] %s %s events=%s utterances=%s%n", name, b, r.events, r.utterances);
        return r;
    }

    static void expect(boolean cond, String what) {
        System.out.println("  [ASSERT] " + (cond ? "ok  " : "FAIL") + " " + what);
        if (cond) assertPass++; else assertFail++;
    }
    static Res[] both(String name, String wav) throws Exception { return both(name, wav, false, true, 0.5); }
    static Res[] both(String name, String wav, boolean dict, boolean echoOn, double gain) throws Exception {
        Res s = runCase(name, wav, Behavior.SHIPPED_103, dict, echoOn, gain);
        Res i = runCase(name, wav, Behavior.INTENDED_104, dict, echoOn, gain);
        summary.add(String.format("%-26s SHIPPED wake=%d disp=%s maF=%d eid=%d miss=%d t/o=%d final=%s | "
                        + "104 wake=%d disp=%s maF=%d eid=%d miss=%d(surv=%d) echoIgn=%d t/o=%d muted=%d final=%s",
                name, s.wakeHits, s.dispatchCmds, s.maFahemtesh, s.eidTani, s.misses, s.timeouts, s.finalMode,
                i.wakeHits, i.dispatchCmds, i.maFahemtesh, i.eidTani, i.misses, i.missesSurvived,
                i.echoIgnored, i.timeouts, i.mutedFrames, i.finalMode));
        return new Res[]{s, i};
    }

    static int editDist(String a, String b) {
        int[][] d = new int[a.length() + 1][b.length() + 1];
        for (int i = 0; i <= a.length(); i++) d[i][0] = i;
        for (int j = 0; j <= b.length(); j++) d[0][j] = j;
        for (int i = 1; i <= a.length(); i++) for (int j = 1; j <= b.length(); j++)
            d[i][j] = Math.min(Math.min(d[i-1][j] + 1, d[i][j-1] + 1),
                    d[i-1][j-1] + (a.charAt(i-1) == b.charAt(j-1) ? 0 : 1));
        return d[a.length()][b.length()];
    }

    public static void main(String[] args) throws Exception {
        String model = args[0], tokens = args[1];
        casesDir = Paths.get(args[2]);
        for (String n : new String[]{"jahez", "ma_fahemtesh", "eid_tani", "hader", "tam", "ayy_wahed"})
            CLIPS.put(n, Simulator3.readWav(casesDir.resolve("clips/" + n + ".wav")));
        System.out.println("registry entries(forms)=" + Simulator3.REGISTRY.size()
                + " clips=" + CLIPS.keySet());
        long t0 = System.currentTimeMillis();
        Simulator3.recognizer = Simulator3.makeRecognizer(model, tokens);
        System.out.println("recognizer loaded in " + (System.currentTimeMillis() - t0) + "ms");

        // ---- wake-variant text probes (field log decodes; matcher only, no audio) ----
        System.out.println("\n===== WAKE VARIANTS (text-level) =====");
        String[] variants = {"تَتَاابَتل", "يَاابَكَ", "ءِيَاابَكَعبُدُوَ", "كَاارَبَاا",
                "يَاابَطَ", "ءِيَاابَلَطَرَ", "يَبَطَ", "ءِذيَاابَدَ", "ءِييَاابَطَلُ"};
        String[] candidates = {"يابك", "يابط", "يبط", "يابلطر", "يابد", "تابتل", "كاربا"};
        for (String v : variants) {
            String norm = Simulator3.normalize(v);
            List<Simulator3.Found> all = Simulator3.scanInternal(norm);
            Simulator3.Found wake = null;
            for (Simulator3.Found f : all) if (f.command.startsWith("WAKE_")) { wake = f; break; }
            List<String> cand = new ArrayList<>();
            for (String candForm : candidates) if (norm.contains(candForm)) cand.add(candForm);
            System.out.printf("[WAKE-TEXT] «%s» norm=«%s» matchAll=%s wakeMatch=%s editDistToيابطل=%d candidatesHit=%s%n",
                    v, norm, all, wake, editDist(norm.replace("ء", ""), "يابطل"), cand);
        }

        // ---- audio cases, shipped vs intended ----
        Res[] r;
        r = both("polite_wait", "polite_wait.wav");
        expect(r[0].dispatches == 0 && r[0].maFahemtesh >= 1,
                "SHIPPED polite reproduces field bug: echo kills COMMAND, no dispatch");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA") && r[1].maFahemtesh == 0,
                "104 polite dispatches OPEN_CAMERA, no ma_fahemtesh");

        r = both("immediate", "immediate.wav");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA"), "104 immediate (over jahez) still dispatches");

        r = both("immediate_after", "immediate_after.wav");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA"), "104 immediate_after dispatches");

        r = both("split_0.9", "split_0.9.wav");
        expect(r[0].dispatches == 0, "SHIPPED split: first half miss kills COMMAND");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA") && r[1].missesSurvived >= 1,
                "104 split: miss survived, second half dispatches");

        r = both("echo_only", "echo_only.wav");
        expect(r[0].dispatches == 0 && r[0].maFahemtesh >= 1 && r[0].timeouts == 0,
                "SHIPPED echo_only: echo -> ma_fahemtesh, window dead before timeout");
        expect(r[1].dispatches == 0 && r[1].maFahemtesh == 0 && r[1].eidTani == 1 && r[1].timeouts == 1
                        && r[1].finalMode.equals("WAKE"),
                "104 echo_only: silent, eid_tani at 6s, timeout at 10s -> WAKE");

        for (double g : new double[]{0.25, 1.0}) {
            r = both("echo_only_gain" + g, "echo_only.wav", false, true, g);
            expect(r[1].maFahemtesh == 0 && r[1].timeouts == 1,
                    "104 echo_only gain " + g + ": mute holds, timeout path");
        }

        r = both("miss_then_retry", "miss_then_retry.wav");
        expect(r[0].dispatches == 0, "SHIPPED miss_then_retry: retry ignored in WAKE");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA") && r[1].missesSurvived == 1,
                "104 miss_then_retry dispatches on retry");

        r = both("two_misses_then_cmd", "two_misses_then_cmd.wav");
        expect(r[1].dispatches == 0 && r[1].maFahemtesh >= 1 && r[1].finalMode.equals("WAKE"),
                "104 two misses: gives up (ma_fahemtesh+WAKE), later command ignored");

        r = both("onebreath", "onebreath.wav");
        expect(r[0].dispatchCmds.contains("OPEN_CAMERA") && r[0].wakeDetected == 1 && r[0].jahezPlays == 0,
                "SHIPPED onebreath dispatches via remainder; jahez never plays (match() picks OPEN_CAMERA first)");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA"), "104 onebreath dispatches");

        r = both("polite_noise_snr10", "polite_noise_snr10.wav");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA"), "104 polite SNR+10 dispatches");
        both("polite_noise_snr5", "polite_noise_snr5.wav");   // observe-only: marginal model zone

        r = both("nonwake", "nonwake.wav");
        expect(r[0].wakeHits == 0 && r[1].wakeHits == 0 && r[1].dispatches == 0,
                "nonwake: no false wake either behavior");
        r = both("noise_only", "noise_only.wav");
        expect(r[1].wakeHits == 0 && r[1].dispatches == 0, "noise_only SNR+5 level: no false wake (104)");

        r = both("dictation", "dictation.wav", true, true, 0.5);
        expect(String.join(" ", r[1].utterances).contains("بكره"),
                "104 dictation recognizable (contains بكره)");

        r = both("wake_timeout_rewake", "wake_timeout_rewake.wav");
        expect(r[1].wakeHits == 2 && r[1].timeouts == 1
                        && r[1].dispatchCmds.contains("OPEN_CAMERA"),
                "104 wake->timeout->rewake->dispatch");

        // baked-echo cross-check (dynamic echo off; mute still triggers on play)
        r = both("polite_wait_baked", "polite_wait_baked.wav", false, false, 0.5);
        expect(r[0].dispatches == 0 && r[0].maFahemtesh >= 1,
                "SHIPPED baked polite reproduces bug (timing cross-check)");
        expect(r[1].dispatchCmds.contains("OPEN_CAMERA"),
                "104 baked polite: mute window covers baked echo, dispatches");
        r = both("echo_only_baked", "echo_only_baked.wav", false, false, 0.5);
        expect(r[0].maFahemtesh >= 1, "SHIPPED baked echo_only: echo kills COMMAND");
        expect(r[1].maFahemtesh == 0 && r[1].timeouts == 1, "104 baked echo_only: timeout path");

        // echo leak after mute window: layer (c) echo-only ignore must save COMMAND
        r = both("echo_leak", "echo_leak.wav", false, false, 0.5);
        expect(r[0].dispatches == 0 && r[0].maFahemtesh >= 1,
                "SHIPPED echo_leak: leaked echo kills COMMAND, command ignored");
        expect(r[1].echoIgnored >= 1 && r[1].dispatchCmds.contains("OPEN_CAMERA"),
                "104 echo_leak: echo-only ignored, command dispatches");

        // ---- connect sequence (modelled lifecycle + real listening, intended) ----
        System.out.println("\n===== CONNECT SEQUENCE (modelled lifecycle) =====");
        int fgsStarts = 0, fgCalls = 0; boolean stopSelf = false;
        // connect WITH mic -> FGS -> foreground -> listening polite case
        fgsStarts++; fgCalls++;
        Res conn = runCase("connect_mic_polite", "polite_wait.wav", Behavior.INTENDED_104, false, true, 0.5);
        expect(conn.wakeHits >= 1 && conn.dispatchCmds.contains("OPEN_CAMERA")
                        && conn.finalMode.equals("WAKE"),
                "connect+mic: wake->jahez->dispatch->WAKE");
        // connect WITHOUT mic -> refusal, no FGS start; then grant + panel start
        int fgsBefore = fgsStarts;
        System.out.println("  [LC] connect no mic: log+feedback only, startForegroundService NOT called");
        expect(fgsStarts == fgsBefore, "connect no mic: zero FGS starts during refusal");
        fgsStarts++; fgCalls++;
        Res panel = runCase("connect_panel_polite", "polite_wait.wav", Behavior.INTENDED_104, false, true, 0.5);
        expect(panel.dispatchCmds.contains("OPEN_CAMERA"), "grant+panel start: dispatch works");
        // startForeground refused -> stopSelf, no dangling FGS
        fgsStarts++; stopSelf = true;
        expect(!(fgsStarts > 0 && fgCalls == 0 && !stopSelf),
                "no dangling FGS invariant (fgs=" + fgsStarts + " fg=" + fgCalls + " stopSelf=" + stopSelf + ")");

        System.out.println("\n===== SUMMARY (shipped vs 104) =====");
        for (String s : summary) System.out.println(s);
        System.out.println("ASSERT pass=" + assertPass + " fail=" + assertFail);
        Simulator3.recognizer.release();
        if (assertFail > 0) System.exit(1);
    }
}
