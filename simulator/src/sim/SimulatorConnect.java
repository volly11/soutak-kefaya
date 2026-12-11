package sim;

import java.nio.file.*;
import java.util.*;

/**
 * «صوتك كفاية» 1.0.3 CONNECT-SEQUENCE simulator (Piece C).
 *
 * HONEST SCOPE: this JVM harness cannot run the Android service lifecycle
 * (AccessibilityService.onServiceConnected, Context.startForegroundService,
 * Service.startForeground, the ~5 s FGS timeout kill, runtime-permission
 * state, while-in-use mic restrictions). Those transitions are MODELLED
 * explicitly below as a state machine implementing the fixed 1.0.3 flow
 * from DIAGNOSIS-1.0.2-accessibility.md fix plan:
 *   1. onServiceConnected checks RECORD_AUDIO first; missing -> log +
 *      feedback only, NO startForegroundService (no dangling FGS).
 *   2. onStartCommand calls startForeground() FIRST, before refusal checks.
 *   3. startForeground refusal -> feedback + stopSelf() immediately.
 * What IS real: the wake/command/dictation logic and the model — every
 * LISTENING phase runs Simulator3.runCase verbatim (round-3 EnergyGate,
 * contiguous buffering, wake-priority matcher, registry) over injected
 * audio with the actual sherpa model. Assertions check the modelled
 * lifecycle counters AND the real decode/dispatch outcomes together.
 *
 * States: STOPPED, CONNECTED, REFUSED_NO_MIC, FOREGROUND, LISTENING,
 * WAKE, COMMAND. WAKE/COMMAND are the inner listening modes (Simulator3
 * Ctx.mode); the trace folds Result.events into the outer trace.
 * Invariant asserted at the end of EVERY case (the 1.0.2 trap):
 *   danglingFgs = fgsStarts>0 && foregroundCalls==0 && !stopSelfCalled
 *   must be false.
 */
public class SimulatorConnect {
    enum State { STOPPED, CONNECTED, REFUSED_NO_MIC, FOREGROUND, LISTENING, WAKE, COMMAND }

    static Path casesDir;
    static int casePass, caseFail;
    static List<String> summary = new ArrayList<>();

    /** Modelled Android lifecycle for one app process / connect attempt. */
    static class Lifecycle {
        State state = State.STOPPED;
        boolean micGranted;
        boolean foregroundRefused;      // injected fault for case G
        int fgsStarts;                  // Context.startForegroundService calls
        int foregroundCalls;            // Service.startForeground calls (success)
        boolean stopSelfCalled;
        List<String> trace = new ArrayList<>();

        void to(State s, String why) {
            trace.add(state + " -> " + s + " (" + why + ")");
            System.out.println("  [LC] " + state + " -> " + s + " (" + why + ")");
            state = s;
        }
        boolean danglingFgs() { return fgsStarts > 0 && foregroundCalls == 0 && !stopSelfCalled; }

        /** SoutakService.onServiceConnected (fixed flow). Returns true if listening may start. */
        boolean accessibilityConnect() {
            to(State.CONNECTED, "onServiceConnected; log «accessibility connected»");
            if (!micGranted) {
                // Fix #2: log + feedback ONLY. No startForegroundService.
                System.out.println("  [LC] log: resume refused: RECORD_AUDIO not granted; feedback shown; startForegroundService NOT called");
                to(State.REFUSED_NO_MIC, "RECORD_AUDIO missing at connect");
                to(State.STOPPED, "clean refusal, nothing started, nothing dangling");
                return false;
            }
            return startListeningService("accessibility auto-start, mic granted");
        }

        /** Panel start from visible context (fixed flow). */
        boolean panelStart() {
            System.out.println("  [LC] panel start pressed (visible context), micGranted=" + micGranted);
            if (!micGranted) {
                System.out.println("  [LC] log: panel start refused: RECORD_AUDIO not granted; feedback shown; startForegroundService NOT called");
                to(State.REFUSED_NO_MIC, "RECORD_AUDIO missing at panel start");
                to(State.STOPPED, "clean refusal");
                return false;
            }
            return startListeningService("panel start, mic granted");
        }

        boolean startListeningService(String why) {
            fgsStarts++;
            System.out.println("  [LC] startForegroundService dispatched (" + why + "); log «start dispatched»");
            // onStartCommand: startForeground FIRST (fix #1), before any refusal check.
            if (foregroundRefused) {
                System.out.println("  [LC] startForeground REFUSED (injected); feedback shown");
                stopSelfCalled = true;   // Fix #3: stopSelf immediately, timeout never armed.
                System.out.println("  [LC] stopSelf() called");
                to(State.STOPPED, "foreground refused -> stopSelf, no dangling FGS");
                return false;
            }
            foregroundCalls++;
            System.out.println("  [LC] startForeground OK (microphone FGS)");
            to(State.FOREGROUND, "startForeground(1001, notif, microphone)");
            to(State.LISTENING, "resumeListening: engine + mic loop start");
            to(State.WAKE, "dormant, waiting for wake word");
            return true;
        }

        /** Run real audio through the round-3 logic; fold events into trace. */
        Simulator3.Result listen(String name, String wav, boolean dictation) throws Exception {
            Simulator3.Result r = Simulator3.runCase(name, casesDir.resolve(wav), dictation);
            for (String ev : r.events) {
                trace.add("LISTENING event: " + ev);
                if (ev.contains(" WAKE WAKE_")) to(State.COMMAND, "جاهز spoken, listening for command: " + ev);
                else if (ev.contains("DISPATCH")) to(State.WAKE, "dispatched, back to dormancy: " + ev);
                else if (ev.contains("COMMAND_TIMEOUT")) to(State.WAKE, "10 s command timeout -> dormancy");
            }
            return r;
        }
    }

    static class Check {
        String caseName; List<String> fails = new ArrayList<>(); List<String> notes = new ArrayList<>();
        Check(String n) { caseName = n; }
        void expect(boolean cond, String what) {
            System.out.println("  [ASSERT] " + (cond ? "ok  " : "FAIL") + " " + what);
            if (!cond) fails.add(what); else notes.add(what);
        }
        void finish(Lifecycle lc) {
            expect(!lc.danglingFgs(), "no dangling FGS (fgsStarts=" + lc.fgsStarts
                    + " foregroundCalls=" + lc.foregroundCalls + " stopSelf=" + lc.stopSelfCalled + ")");
            boolean pass = fails.isEmpty();
            if (pass) casePass++; else caseFail++;
            String line = caseName + " " + (pass ? "PASS" : "FAIL " + fails)
                    + " finalState=" + lc.state + " trace=" + lc.trace;
            summary.add(line);
            System.out.println("[CASE-RESULT] " + line + "\n");
        }
    }

    public static void main(String[] args) throws Exception {
        String model = args[0], tokens = args[1];
        casesDir = Paths.get(args[2]);
        long t0 = System.currentTimeMillis();
        Simulator3.recognizer = Simulator3.makeRecognizer(model, tokens);
        System.out.println("recognizer loaded in " + (System.currentTimeMillis() - t0) + "ms");
        System.out.println("registry entries(forms)=" + Simulator3.REGISTRY.size());

        // Supplementary seed sweep for B SNR+5 (characterize marginality only;
        // the gating case remains seed 75 in the main run).
        if (args.length > 3 && args[3].equals("seeds")) {
            for (int seed : new int[]{55, 65, 85}) {
                System.out.println("\n===== B-seed" + seed + " connect+mic noise SNR+5 =====");
                Lifecycle lc = new Lifecycle(); lc.micGranted = true;
                Check c = new Check("Bseed" + seed + "_snr5");
                c.expect(lc.accessibilityConnect(), "connect starts listening");
                Simulator3.Result r = lc.listen("Bseed" + seed,
                        "batal_gap_cmd_noise_snr5_s" + seed + ".wav", false);
                c.expect(r.wakeHits >= 1, "wake hit SNR+5 seed" + seed + ", wakeHits=" + r.wakeHits);
                c.expect(r.dispatchCmds.contains("OPEN_CAMERA"),
                        "dispatch SNR+5 seed" + seed + ", got " + r.dispatchCmds);
                System.out.println("  utterances=" + r.utterances + " events=" + r.events);
                c.finish(lc);
            }
            System.out.println("\n===== SEED-SWEEP SUMMARY: PASS=" + casePass + " FAIL=" + caseFail + " =====");
            for (String s : summary) System.out.println(s);
            Simulator3.recognizer.release();
            return;
        }

        // ---- A: accessibility connect WITH mic -> start -> يا بطل -> جاهز -> dispatch
        {
            System.out.println("\n===== A connect+mic clear: wake then separate command =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = true;
            Check c = new Check("A_connect_mic_clear");
            c.expect(lc.accessibilityConnect(), "connect starts listening");
            Simulator3.Result r = lc.listen("A", "batal_gap_cmd_clear.wav", false);
            c.expect(r.wakeHits >= 1, "wake hit («يا بطل» -> جاهز), wakeHits=" + r.wakeHits);
            c.expect(r.dispatchCmds.contains("OPEN_CAMERA"), "command dispatched OPEN_CAMERA, got " + r.dispatchCmds);
            c.expect(r.finalMode.equals("WAKE"), "back to dormancy WAKE, finalMode=" + r.finalMode);
            c.expect(lc.state == State.WAKE, "lifecycle ends LISTENING/WAKE, state=" + lc.state);
            System.out.println("  utterances=" + r.utterances + " events=" + r.events);
            c.finish(lc);
        }

        // ---- B: same in noise SNR+10 / +5 (wake+gap+command mixed in traffic noise)
        for (int snr : new int[]{10, 5}) {
            System.out.println("\n===== B connect+mic noise SNR+" + snr + " =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = true;
            Check c = new Check("B_connect_mic_noise_snr" + snr);
            c.expect(lc.accessibilityConnect(), "connect starts listening");
            Simulator3.Result r = lc.listen("B_snr" + snr, "batal_gap_cmd_noise_snr" + snr + ".wav", false);
            c.expect(r.wakeHits >= 1, "wake hit in noise SNR+" + snr + ", wakeHits=" + r.wakeHits);
            c.expect(r.dispatchCmds.contains("OPEN_CAMERA"), "command dispatched in noise SNR+" + snr + ", got " + r.dispatchCmds);
            System.out.println("  utterances=" + r.utterances + " events=" + r.events
                    + " floorEnd=" + r.floorEnd + " threshEnd=" + r.threshEnd);
            c.finish(lc);
        }

        // ---- C: connect WITHOUT mic -> clean refusal; then grant + panel start works
        {
            System.out.println("\n===== C connect NO mic -> refusal, then grant + panel start =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = false;
            Check c = new Check("C_connect_no_mic_then_panel");
            long tr0 = Simulator3.transcribeCalls;
            c.expect(!lc.accessibilityConnect(), "connect without mic does NOT start listening");
            c.expect(lc.fgsStarts == 0, "startForegroundService never called, fgsStarts=" + lc.fgsStarts);
            c.expect(lc.foregroundCalls == 0 && !lc.stopSelfCalled, "no foreground call, no stopSelf needed");
            c.expect(lc.state == State.STOPPED, "ends STOPPED/refused, state=" + lc.state);
            c.expect(Simulator3.transcribeCalls == tr0, "no audio decoded during refusal (transcribeCalls unchanged=" + tr0 + ")");
            // user grants mic (wizard/panel flow), then panel start
            lc.micGranted = true;
            System.out.println("  [LC] RECORD_AUDIO granted by user");
            c.expect(lc.panelStart(), "panel start after grant starts listening");
            Simulator3.Result r = lc.listen("C_panel", "batal_gap_cmd_clear.wav", false);
            c.expect(r.wakeHits >= 1, "wake hit after grant+panel, wakeHits=" + r.wakeHits);
            c.expect(r.dispatchCmds.contains("OPEN_CAMERA"), "command dispatched after grant+panel, got " + r.dispatchCmds);
            System.out.println("  utterances=" + r.utterances + " events=" + r.events);
            c.finish(lc);
        }

        // ---- D: panel start path (visible context), one-breath wake+command
        {
            System.out.println("\n===== D panel start, one-breath «يا بطل افتح الكاميرا» =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = true;
            Check c = new Check("D_panel_onebreath");
            c.expect(lc.panelStart(), "panel start starts listening");
            Simulator3.Result r = lc.listen("D", "batal_cmd_clear.wav", false);
            c.expect(r.wakeHits >= 1, "wake hit, wakeHits=" + r.wakeHits);
            c.expect(r.dispatchCmds.contains("OPEN_CAMERA"), "one-breath dispatch OPEN_CAMERA, got " + r.dispatchCmds);
            System.out.println("  utterances=" + r.utterances + " events=" + r.events);
            c.finish(lc);
        }

        // ---- E: dictation after connect+mic
        {
            System.out.println("\n===== E connect+mic dictation =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = true;
            Check c = new Check("E_dictation");
            c.expect(lc.accessibilityConnect(), "connect starts listening");
            Simulator3.Result r = lc.listen("E", "tts_dictation_clear.wav", true);
            String all = String.join(" ", r.utterances);
            c.expect(!r.utterances.isEmpty(), "dictation produced text: " + r.utterances);
            c.expect(all.contains("بكره"), "transcribed text recognizable (contains «بكره» of «انا رايح السوق بكره الصبح»)");
            c.finish(lc);
        }

        // ---- F: wake -> silence (timeout/dormancy) -> re-wake regression
        {
            System.out.println("\n===== F wake -> 11s silence -> re-wake =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = true;
            Check c = new Check("F_wake_silence_rewake");
            c.expect(lc.accessibilityConnect(), "connect starts listening");
            Simulator3.Result r = lc.listen("F", "round2_batal_wake_silence11_wake.wav", false);
            c.expect(r.wakeHits == 2, "wake hit twice, wakeHits=" + r.wakeHits);
            c.expect(r.timeouts >= 1, "COMMAND timeout -> dormancy between wakes, timeouts=" + r.timeouts);
            System.out.println("  utterances=" + r.utterances + " events=" + r.events);
            c.finish(lc);
        }

        // ---- G (extra): startForeground refused -> stopSelf, no dangling; retry works
        {
            System.out.println("\n===== G startForeground refused (injected) -> stopSelf, then panel retry =====");
            Lifecycle lc = new Lifecycle(); lc.micGranted = true; lc.foregroundRefused = true;
            Check c = new Check("G_foreground_refused");
            c.expect(!lc.accessibilityConnect(), "foreground refusal does not enter listening");
            c.expect(lc.fgsStarts == 1 && lc.stopSelfCalled, "FGS start answered by stopSelf (fgsStarts=1 stopSelf=true)");
            c.expect(lc.state == State.STOPPED, "ends STOPPED, state=" + lc.state);
            lc.foregroundRefused = false;
            c.expect(lc.panelStart(), "panel retry after refusal starts listening");
            Simulator3.Result r = lc.listen("G_retry", "batal_gap_cmd_clear.wav", false);
            c.expect(r.wakeHits >= 1 && r.dispatchCmds.contains("OPEN_CAMERA"),
                    "wake+dispatch after retry, wakeHits=" + r.wakeHits + " dispatch=" + r.dispatchCmds);
            System.out.println("  utterances=" + r.utterances + " events=" + r.events);
            c.finish(lc);
        }

        System.out.println("\n===== CONNECT-SEQUENCE SUMMARY: PASS=" + casePass + " FAIL=" + caseFail + " =====");
        for (String s : summary) System.out.println(s);
        Simulator3.recognizer.release();
        if (caseFail > 0) System.exit(1);
    }
}
