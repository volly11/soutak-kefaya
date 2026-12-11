# «صوتك كفاية» 1.0.9 — build note

Date: 2026-12-11. Base: shipped 1.0.8 (Drive
`1M2uQfEr7LBi_P60gbLPw_nx6TxuOoOFM`, MD5
`cdf49cdd409e74d907e772d9578d80bd`, vc9). Diagnosis:
`DIAGNOSIS-1.0.8-resume.md`. User order: «ابنى 1.0.9 الكاملة»
(full version, model asset in APK; no small bridge version).
Analysis: `fix109/ANALYSIS-aligner.md`, `ANALYSIS-matcher.md`,
`ANALYSIS-gates.md`. Helpers compiled javac+d8+baksmali from
`fix109/src/com/ousha/voiceaccess/fix/` (Aligner109, MatchWorker,
TaughtCache, ScanGuard, PhraseScanDedupe); smali hooks one-instruction
thin. Changed existing files (6): TaughtStore, MisbarEngine,
RegistryMatcher, StreamAligner, TaughtFuzzy, ListeningService.
Assets/lib/manifest unchanged; vc10/vn1.0.9.

## Delivery

- File: `soutak-kefaya-1.0.9-release.apk`
- Drive: [soutak-kefaya-1.0.9-release.apk](https://drive.google.com/file/d/1kYFbqKR4g-EhL5UZAlsyIWPcJc0n7LFL/view?usp=drivesdk) (ID `1kYFbqKR4g-EhL5UZAlsyIWPcJc0n7LFL`, MD5 + size readback verified)
- No approval card appeared during upload.
- Size: 102,212,573 B (~102 MB, Wi-Fi)
- MD5: `fff3c6d20b8b3e5237066a43e491dd9f`
- vc10 / vn1.0.9, package `com.ousha.voiceaccess`, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same key as 1.0.2–1.0.8 → installs as update over 1.0.8, taught
  data kept)
- apksigner v2+v3, v1/v4 off. zipalign -p 4 OK. 449 entries,
  0 data descriptors (seekable repack). Single `classes.dex`.
  Model asset in APK: `assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx`
  72,705,392 B.

## Fixes (diagnosed minimal set, nothing else)

1. **Cumulative replace, not append.** `MisbarEngine.pollText`
   returns full text; `Aligner109.applyFullText` sets cumulative =
   normalize(full) minus consumed base prefix at both StreamAligner
   sites. CTC revision (ارجعللخلف → ءرجعللخمف) no longer duplicates
   into a dead string. Base consumed on fire, wake→command, latch
   release.
2. **Matching off the audio thread + single pass + taught cache.**
   `MatchWorker` latest-wins mailbox: audio loop submits newest
   cumulative, worker runs `RegistryMatcher.match`, loop polls the
   result for exactly that norm; TaughtFuzzy kind/score/tail captured
   and restored coherently. Fire path passes the already-computed
   result into `handleRecognized(..., MatchResult)` — no re-match.
   `TaughtCache` static rows cache, invalidated on save/update/
   delete/incrementUse/onUpgrade (no SQLite+JSON per partial).
   `PhraseScanDedupe` per-code variant-scan dedupe in scorePhrases;
   scoreDerivedClose `inputs()` hoisted out of loops.
3. **Early-fire margin.** Command gate (`Aligner109.gate`): held
   match needs changed-partial confirmation or 2 unchanged chunks
   (4 for short-form BACK prefix «ارجع»); exact/high-score long-form
   taught/built-in exempt (taught-open no regression). Call-kind
   early-fire requires an active/ringing call (`callActive`).
   «اقفلتا»→CALL_HANGUP trap deleted in both copies (choose +
   scoreDerivedClose); «اقفلها» phrase still routes hangup.
4. **Short built-in guards** (`ScanGuard` in registry scan loop,
   learned forms exempt): close-verb head blocks OPEN_* candidates
   («اقفل الكاميرا» no longer opens camera); 2-char forms solo-only;
   3-char forms solo or open-allow window; NUM_* rejected when text
   much longer than form (كس inside اكسبريس no longer NUM_9).
5. **Echo re-check after strip.** `choose()` re-runs `isEchoOnly`
   on the stripped text: «جاتزتاءيتاني» → «تاءيتاني» is echo-only and
   no longer dispatches REPEAT_LAST via phrase «تاني» (bare «تاني»
   still works). Found by Sim109 gate, fixed before upload.
6. **Post-fire lockout shortened** 2500→900 ms, quiet chunks 8→4,
   tail discarded on latch release; WAKE silence-flush suppressed
   within 1500 ms of a fire (no re-execute).
7. No new features, no audio-channel changes, no expected-forms
   changes.

## Gates

Full results: `fix109/GATES-1.0.9.md` (§8 = REPEAT_LAST fix re-gate).

- Field decodings **14/14**; negatives **44/44** zero false dispatch
  (must-fix #5,14,22,31,39 → None; #20/#21 scroll intended positives).
- Prefix early-fire: 0 wrong / 10. CTC-revision: BACK + CLOSE
  dispatch; append control fails BACK.
- His clips Sim109 34 cases (retaught-forms assumption): wake 6/6
  sessions, taught-open dispatch ×16 incl. cmd4, **NUM_9 0,
  REPEAT_LAST 0** after echo fix; cmd1/cmd2 sessions miss on decode
  garble; wake pink5/pink0 garble (known model limit).
- Latency: scoreForm ءرجعلخمف 771 / ارجعل 964 per choose (1.0.8
  ~1,283/~1,467); Bench VM taught=1 **6.45 ms** (<20 ms budget),
  taught=10 36.84 ms; audio-thread matching ~0 by MatchWorker
  design (not device-measured).

- Verifier final APK: ousha 2022 PASS / 0 FAIL; whole dex
  32366 PASS / 0 FAIL.
- Closure audit ×2 identical: defined 4799, referenced 5761,
  unresolved 3 xmlpull (same as 1.0.8), duplicates 0, defpackage 0,
  moonshine 0.
- Branch-polarity + exit-path audit: `fix109/AUDIT-branch-exit-1.0.9.md`.

## Honest limits

- Simulator/port evidence proves logic on his recorded decodings and
  clips; phone mic path, AEC/NS effect, and shop-noise rendering on
  the HONOR X7b are unproven until his field test.
- Stored taught-forms on his phone are assumed label-derived +
  re-teach forms; if his stored row differs, taught-open behaviour
  may differ.
- Async matching adds up to one chunk of latency to a fire decision
  in exchange for never dropping audio on the loop thread.

## Field checklist

1. Install as update over 1.0.8 (do not uninstall; taught data kept).
2. «يا بطل» → «جاهز».
3. «افتح على اكسبريس» → AliExpress opens.
4. «اقفل على اكسبريس» → closes (does not reopen).
5. «ارجع للخلف» → back.
6. Repeat in shop noise; judge response speed vs 1.0.8.
