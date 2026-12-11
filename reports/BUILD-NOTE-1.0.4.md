# «صوتك كفاية» 1.0.4 — build note

Date: 2026-12-10. Base: shipped 1.0.3 (MD5 `bbfd91823f0c16e6530075100f08ce00`,
vc4). Diagnosis: `DIAGNOSIS-1.0.3-command.md`. Patch: `patch6.py` on
`tree-1.0.4` (copy of `tree-1.0.3`), every edit asserted. Helpers compiled
javac+d8+baksmali from `fix-src/.../fix/EchoGuard.java` +
`FeedbackTimer.java` (not hand smali).

## Delivery

- File: `soutak-kefaya-1.0.4-release.apk`
- Drive: [soutak-kefaya-1.0.4-release.apk](https://drive.google.com/file/d/1MucPhdUFczX6A8x9a6DNhfzZZg9EMNzk/view?usp=drivesdk) (ID `1MucPhdUFczX6A8x9a6DNhfzZZg9EMNzk`)
- Size: 102,130,653 B (~102 MB, Wi-Fi)
- MD5: `16e91e03b1b75d3067553854a1540c01` (Drive readback verified: size + MD5 match)
- vc5 / vn1.0.4, package `com.ousha.voiceaccess`, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same key as 1.0.2/1.0.3 → installs as update over 1.0.3, data kept)
- apksigner: v3 true, v1/v2/v4 false. zipalign -p 4 OK. 449 entries,
  0 data descriptors (seekable repack). Single `classes.dex` (contiguous).
  449 vs 1.0.3's 450: `META-INF/com/android/build/gradle/app-metadata.properties`
  (build metadata only) not re-emitted by the apktool rebuild.

## Fixes (exactly the diagnosed plan)

1. **Echo mute.** `ClipPlayer.play()` → `EchoGuard.clipRequested()`
   (provisional mute), after `prepare()` → `clipStarted(duration)`
   (mute = duration + 300 ms tail), completion/error → `clipFinished()`
   (tail 300 ms). `listenLoop` drops mic frames while muted (not gated,
   not buffered; timeout logic still runs) and clears utterance + gate
   pre-roll + recognizer stream on both mute edges
   (`fixClearEchoState`). Echo-only decodings in COMMAND
   («جاهز»/«ما فهمتش»/«عيد تاني؟» renderings incl. field forms جاحز،
   حمافحمتش) are ignored silently at the head of `handleRecognized`,
   before dedupe/`lastHeardMs` update — no miss counted, clock not re-armed.
2. **COMMAND window survives first miss.** Miss 1 → silent overlay
   «عيد تاني؟» + hint, stay in COMMAND, stream reset (no spoken clip:
   eid_tani is 1.44 s and its mute would eat a split command's second
   half — simulator design decision). Miss 2 → «ما فهمتش» + WAKE.
   Counter reset on wake, routed command, one-breath dispatch, timeout.
   10 s timeout / 6 s eid_tani repeat prompt unchanged.
3. **Wizard.** Bottom panel (`SoutakFixUi.attach`) removed from
   `SetupWizardActivity.onCreate`; kept in `SettingsActivity` (only
   remaining attach call site). Enrollment auto-saves at 3/3:
   enrollment callback → `fixMaybeAutoSaveWake()` → `saveWakeWord()`
   when all three wake forms are present (also on re-record at 3/3).
   «حفظ ومتابعة» CTA no longer covered.
4. **Feedback banner.** `FeedbackTimer.schedule()` (6 s hide, reset on
   every update) wired into `OverlayManager.setHeard/setResult/setHint/
   setProgress/setListening(true)`; `hideNow()` on `setListening(false)`;
   `SoutakService.setListening(false)` also calls `hideFeedbackBar()`
   directly (the previously caller-less method is now wired). Timer
   arm/cancel is synchronous (Handler thread-safe) so FIFO order vs
   content updates holds: a feedback message issued right after a stop
   (foreground-failure path) re-shows after the hide, not under it.
5. **Wake form.** Added exactly one: `يابط` (field decode يَاابَطَ,
   clean final-consonant truncation, edit distance 1; also seen in
   simulator TTS cold-fast ءيابط). FP surface: يا بطيخ/بطاطس/بطة-class
   vocatives; يا بطني already fired via shipped يابطن; shipped يابت
   (يا بتاع) accepts worse. Rejected with evidence: يابك (يا بكام —
   shop phrase), يبط (يبطل/هيبطل stems), تابتل/كاربا (no anchor,
   cross-word substrings), يابلطر (single metathesis, defer to
   enrollment/second occurrence), يابد (يا بدر/بدري), ءيابكعبدو
   (merged second voice). Primary path remains properly-saved
   enrollment. Note: simulator report recommended adding no form blind;
   يابط was added on the wake analysis' FP evidence — documented here,
   field verdict decides.
6. vc5/vn1.0.4 (apktool.yml + About). Arabic-only engine, «يا بطل»
   default, arm64-only unchanged.

## Ship gates

- **Corrected simulator** (`simulator/REPORT-1.0.4-simulator.md`,
  `Simulator4.java`): actual shipped `jahez` clip PCM injected as mic
  echo closed-loop, shipped no-match behavior modelled faithfully.
  **30/30 assertions PASS, exit 0**; 40 audio runs + 9 wake probes.
  Polite-wait: shipped bug reproduced (echo جاتز → ما فهمتش + WAKE,
  command ignored); intended: echo muted, «افتح الكاميرا» →
  DISPATCH OPEN_CAMERA. Immediate, split 0.9 s, echo-only (gain
  0.25/0.5/1.0), miss-then-retry, two-miss bound, noise SNR+10/+5,
  non-wake/noise-only no false wake, dictation, wake-timeout-rewake,
  baked-echo cross-check, echo-leak ignored, connect sequence — all
  as tabled in the simulator report.
- **Verifier** (`verifier/dexverify.py` on final signed APK):
  `com.ousha.*` **1799 PASS / 0 FAIL** (26,955 insns, per-method table
  `verifier-1.0.4-ousha.txt`); whole dex **32,143 PASS / 0 FAIL**
  (399,035 insns). Touched methods incl. handleRecognized (146 insns),
  listenLoop (290), EchoGuard/FeedbackTimer (all), fixClearEchoState,
  fixMaybeAutoSaveWake — all PASS.
- **Branch polarity** re-audited line-by-line on every hand-inserted
  branch (echo check, miss count `if-ge 2`, mute edges, listening
  on/off, auto-save count `if-ne 3`).
- **Connect/exit audit:** onStartCommand / onServiceConnected unchanged
  from 1.0.3 (foreground-or-stopSelf on every branch, no auto-start
  before RECORD_AUDIO); simulator connect sequence PASS (no-mic → 0
  FGS starts; foreground-refused → stopSelf; no dangling FGS).
- **Closure audit ×2** (`audit-1.0.4.txt` / `-pass2.txt`, identical):
  defined 4761 (+3 helpers vs 4758), referenced 5714, unresolved 3 —
  same 3 xmlpull framework classes as 1.0.3 baseline, duplicates 0,
  defpackage 0.
- **Moonshine zero-trace:** 0 hits in dex, 0 entry names.
- **Packaging:** aapt badging vc5/vn1.0.4; zipalign -c -p 4 OK;
  0 data descriptors; cert f7b3f6ba… verified before upload.

## Honest limits

- Simulator voice is TTS, not his voice; echo gain/timing are modelled
  (bounded by gain sweep + baked cross-check). Phone verdict decisive.
- Immediate command spoken over «جاهز»+300 ms is partly muted; saved
  in simulator by the كامير form + miss-survival retry. Polite wait is
  the designed path.
- One-breath «يا بطل افتح الكاميرا» dispatches via remainder but plays
  no «جاهز» (shipped quirk: handleRecognized longest-match picks the
  command, wake branch never runs). Left unchanged — outside the
  diagnosed scope.
- Wake recognition in his voice still depends on enrollment saving
  properly this time; يابط covers only the truncation class (1 of 8
  field misses).
- Banner hides 6 s after last update even while listening in WAKE;
  any new heard/result/hint re-shows it.

## Field checklist

1. Install 1.0.4 as update over 1.0.3 (Wi-Fi, ~102 MB). Data kept.
2. Wizard: complete setup — «حفظ ومتابعة» reachable; record «يا بطل»
   3 times — auto-save toast at 3/3.
3. «يا بطل» → wait for «جاهز» to finish → «افتح الكاميرا» → camera opens.
4. Repeat ×3. Then shop noise, same sequence.
5. Split: «افتح» … pause … «الكاميرا» inside the window.
6. Close app / stop listening → banner disappears (≤6 s).
