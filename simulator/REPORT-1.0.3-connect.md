# «صوتك كفاية» 1.0.3 — Connect-Sequence Simulator (Piece C, 2026-12-10)

Harness: `src/sim/SimulatorConnect.java` (new; Simulator/Simulator2/Simulator3
untouched), compiled to `classes-connect/`. Logs:
`logs/connect_1.0.3.log` (main, 8 cases), `logs/connect_1.0.3_seeds.log`
(supplementary SNR+5 seed sweep, 3 cases). New audio:
`cases/batal_gap_cmd_noise_snr10.wav`, `cases/batal_gap_cmd_noise_snr5.wav`
(+ `_s55/_s65/_s85` seed variants) from `make_connect_cases.py` — same
traffic-noise mix() as round 3, speech = «يا بطل» + 1.5 s gap + «افتح
الكاميرا», 2 s noise lead. All other audio reused from round 3 cases.
Model: actual sherpa zipformer (tree-full asset, read-only) + actual
round-3 logic via `Simulator3.runCase` verbatim (EnergyGate, contiguous
buffering, wake-priority matcher, 46-form registry).

## Honest scope — what is real vs modelled

REAL: every LISTENING phase — gate, buffering, model decode, matcher,
wake «جاهز», dispatch, COMMAND timeout, dictation strip — over injected
audio, exactly as round 3.
MODELLED (explicit state machine in the harness, NOT Android): the service
lifecycle. This JVM cannot run `onServiceConnected`,
`startForegroundService`, `startForeground`, the ~5 s FGS-timeout kill,
runtime-permission state, or while-in-use mic restrictions. The harness
implements the fixed 1.0.3 flow from `DIAGNOSIS-1.0.2-accessibility.md`
fix plan as states STOPPED / CONNECTED / REFUSED_NO_MIC / FOREGROUND /
LISTENING / WAKE / COMMAND with counters (fgsStarts, foregroundCalls,
stopSelfCalled):
1. Connect checks RECORD_AUDIO first; missing → log + feedback only, NO
   `startForegroundService`.
2. `onStartCommand` calls `startForeground()` FIRST, before refusal checks.
3. `startForeground` refusal → feedback + `stopSelf()` immediately.
Invariant asserted at the end of EVERY case (the 1.0.2 trap):
`danglingFgs = fgsStarts>0 && foregroundCalls==0 && !stopSelfCalled` = false.
This proves the modelled flow + real logic compose correctly; it does NOT
prove the 1.0.3 APK implements the modelled transitions — that needs the
connect-path trace audit of the built APK + field test.

## Results: 7/8 PASS main run; the 1 FAIL is a marginal-noise model garble

| Case | Result | Evidence (decoded; lifecycle) |
|---|---|---|
| A connect+mic clear, wake→separate command (`batal_gap_cmd_clear`) | **PASS** | STOPPED→CONNECTED→FOREGROUND→LISTENING→WAKE; ءِيَاابَطَل → WAKE_BATAL(يابطل) جاهز t=2.6 → COMMAND; ءَفتَحَلكَمِۦۦرَت → DISPATCH OPEN_CAMERA(كمير) t=5.8 → WAKE. fgs=1 fg=1 |
| B connect+mic noise SNR+10 (`batal_gap_cmd_noise_snr10`, seed 80) | **PASS** | ءِيَاابَطَن → WAKE_BATAL(يابطن) جاهز t=3.5; ءَرَفتَحَنكَمِۦۦرَت → DISPATCH OPEN_CAMERA(كمير) t=6.7; floorEnd=1903 threshEnd=2569 |
| B connect+mic noise SNR+5 (`batal_gap_cmd_noise_snr5`, seed 75) | **FAIL** | Wake decode ءِذَاابَطَن norm ءذابطن — يا→ذا garble breaks يابطن form, match=null, no جاهز. Gate fed correctly (11 FEED frames, contiguous 1.90 s utterance, floorEnd=3338 threshEnd=4506); command ءَرَفتَححَلكَمِۦۦرَت decoded كمير and was correctly IGNORED in WAKE mode (no wake, no dispatch — correct behavior). Lifecycle clean, no dangling FGS |
| B-seed sweep SNR+5 (seeds 55/65/85, supplementary) | **PASS 3/3** | يَاابَطَن/ءِييَاابَطَر/ءِييَاابَطَر → WAKE_BATAL(يابطن/يابطر) جاهز; command → DISPATCH OPEN_CAMERA(كمير) all three. So full sequence at SNR+5 = 3/4 noise seeds; seed-75 failure is marginal model garble, same class as round-3 user «يا رادار» SNR+5 FAIL |
| C connect WITHOUT mic → refusal, then grant + panel start | **PASS** | CONNECTED→REFUSED_NO_MIC→STOPPED; fgsStarts=0 (startForegroundService NEVER called), foregroundCalls=0, no stopSelf needed, zero audio decoded during refusal (transcribeCalls unchanged). After grant: panel start → FOREGROUND→LISTENING→WAKE; ءِيَاابَطَل جاهز; DISPATCH OPEN_CAMERA(كمير). No dangling FGS |
| D panel start (visible context), one-breath (`batal_cmd_clear`) | **PASS** | STOPPED→FOREGROUND→LISTENING→WAKE; يَاابَطَرَءَفتَحَلكَاامِۦۦرَت → WAKE_BATAL(يابطر) جاهز + one-breath DISPATCH OPEN_CAMERA(كامير) t=4.0 → WAKE |
| E connect+mic dictation (`tts_dictation_clear`) | **PASS** | «ءَنَاارَيِحَلسسُۥۥقُبَكرَهُلسسُبح» stripped «ءنااريحلسسۥۥقبكرهلسسبح» — recognizable (انا رايح السوق بكره الصبح), phonetic as round 3 |
| F wake → 11 s silence → re-wake (`round2_batal_wake_silence11_wake`) | **PASS** | ءِيَاابَطَل جاهز t=2.6 → COMMAND; timeout t=12.6 → WAKE (dormancy); ءِيَاابَطَل جاهز t=14.6. wakeHits=2, timeouts=1 |
| G (extra) startForeground refused (injected) → stopSelf, panel retry | **PASS** | CONNECTED→STOPPED via stopSelf (fgsStarts=1, stopSelf=true, timeout never armed); retry panel start → wake جاهز + DISPATCH OPEN_CAMERA(كمير). Invariant holds (fgs=2 fg=1 stopSelf=true) |

41 assertions in main run, 39 ok, 2 FAIL (both B SNR+5 seed 75:
wakeHits=0, dispatch=[]). Exit code 1 by design when any case fails.

## Gate reading for the 1.0.3 candidate

- Connect/refusal composition: **PASS** — with mic, connect reaches
  LISTENING/WAKE and the full wake→جاهز→dispatch chain works clear and
  SNR+10; without mic, clean refusal with zero FGS starts and zero
  decoding, and grant+panel recovers fully; foreground-refusal ends in
  stopSelf, retry works. No case leaves a dangling FGS.
- Residual risk is NOT connect logic: «يا بطل» at SNR+5 is marginal at the
  model (3/4 seeds; يا→ذا garble). Same pre-existing limit class as
  round 3. User-voice enrollment still advised (forms are TTS-derived).

## What must be re-run against final 1.0.3 logic

- If the fix touches ONLY connect/refusal paths (permission check order,
  startForeground-first, stopSelf on refusal) and does not change
  EnergyGate / buffering / matcher / registry / dictation: cases A, B, D,
  E, F results carry over unchanged (they exercise round-3 logic, already
  gated); only the MODELLED transitions in C and G need re-verification
  against the built APK — by connect-path trace audit of every
  onStartCommand exit (foreground-or-stopSelf) and the field checklist
  (install → mic grant → panel start → accessibility), since the harness
  modelled, not executed, those transitions.
- If the fix changes gate/wake behavior in any way (thresholds, warmup,
  buffering, forms, timeout): re-run ALL of A–G plus round-3's 42 cases;
  B SNR+5 seed 75 is the canary (currently FAIL — a gate change must not
  be judged by flipping this one seed alone; use the 4-seed set).
- VerifyError in listenLoop (1.0.2 field failure) is NOT covered here at
  all: JVM bytecode ≠ ART verifier. That gate is the dex register-type /
  verifier audit on the built APK, not this simulator.

## Reproduce

```
cd ~/workspace/soutak-kefaya/simulator
python3 make_connect_cases.py   # noise gap+cmd cases
export PATH=/home/hatch/jdk17/bin:$PATH LANG=C.utf8 LC_ALL=C.utf8
JAR=~/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-jvm-2.0.4.jar
javac -encoding UTF-8 -cp "$JAR" -d classes-connect \
  src/kotlin/jvm/internal/DefaultConstructorMarker.java \
  src/com/ousha/voiceaccess/engine/EnergyGate.java \
  src/sim/RegistryData.java src/sim/Simulator3.java src/sim/SimulatorConnect.java
java -Dfile.encoding=UTF-8 \
  -Djava.library.path=$HOME/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-v2.0.4-linux-x64-jni/lib \
  -cp "classes-connect:$JAR" sim.SimulatorConnect \
  ~/workspace/soutak-kefaya/tree-full/assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx \
  ~/workspace/soutak-kefaya/tree-full/assets/ousha_sherpa/tokens.txt cases
# append "seeds" for the SNR+5 seed sweep
```
(LANG=C.utf8 required or Arabic log output becomes «?» under POSIX locale.)

No upload, user not contacted, app tree (tree-full) not modified — read-only
model/tokens access only. Simulator dir only: new SimulatorConnect.java,
make_connect_cases.py, 5 case wavs, classes-connect/, 2 logs, this report.
