# «صوتك كفاية» 1.0.2 — Build Note (2026-12-10)

## Deliverable
- File: `soutak-kefaya-1.0.2-release.apk`
- Size: **102,130,756 B** (was 327,287,604 B — 225 MB removed, 69% smaller)
- MD5: `0b2ccb49496c7e24ce9356ab3ddaf48f`
- Package `com.ousha.voiceaccess`, vc3 / vn1.0.2, minSdk 29, targetSdk 35, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (CN=Soutak Kefaya), v2+v3, zipalign -p 4, 0 data descriptors, 450 entries
- **Signing key: NEW.** Original 1.0.1 keystore (cert b6cbfcc8…) not found anywhere
  in the workspace. Dedicated keystore at `signing/soutak-kefaya.keystore`
  (600 perms, password never printed). **Install requires uninstalling 1.0.1
  first** — acceptable: 1.0.1 never listened (crash loop), nothing enrolled or
  taught to lose.

## Size breakdown (compressed, vs 1.0.1)
Removed: Moonshine English model/assets 114.1 MB (user order «شيل امه»),
lib/x86 43.0 MB, lib/x86_64 41.8 MB, lib/armeabi-v7a 26.0 MB (arm64-only per
«نسخه صغيرة»; trade-off: old 32-bit phones would need a bigger build),
dead sherpa classes (115 of 135 k2fsa classes unreachable from app roots).
Remaining bulk: Arabic model 58.0 MB compressed, arm64 libs 37.2 MB
(libonnxruntime.so required by sherpa — DT_NEEDED verified), dex ~6 MB.

## Every diagnosed problem — disposition
1. **FGS permissions missing (root cause, phone-log confirmed)** — FIXED:
   `FOREGROUND_SERVICE` + `FOREGROUND_SERVICE_MICROPHONE` declared; verified in
   final manifest via aapt.
2. **startForeground uncaught → crash loop** — FIXED: try/catch + log +
   user-visible feedback + notification update; no silent death.
3. **Silent swallow / zero logging** — FIXED: every listening start/stop/
   refusal path logs (tag SoutakFix) + Toast/feedback; companion
   start/pause/resume/toggle guarded+logged; dismissKeyguard catch logged;
   accessibility connect/skip logged.
4. **No UI start path; accessibility off = dead silently** — FIXED: in-app
   panel (Settings + setup wizard) with start/stop buttons from visible
   context, accessibility-state line, open-accessibility-settings button,
   HONOR restricted-settings guidance text.
5. **Wake word «يا بطل» forms=[] NEEDS_ENROLLMENT, notification lied** —
   FIXED: simulator probe captured model-produced forms
   (يابطل، يابطر، يابطن، يابت), added to WAKE_BATAL as proven; «يا بطل» is the
   default; «يا رادار» forms kept working (+ياردر from user-clip decode);
   notification/wizard/panel texts match. Enrollment still available.
6. **Delta-only matching + no tail flush (simulator round-1 flaw: short
   utterances never matched)** — FIXED: utterance-buffered verify (contiguous
   buffering incl. IDLE holes, flush 700 ms after last speech,
   transcribeOnce, wake-priority match, one-breath remainder routing).
7. **Fixed RMS-400 gate, floor never learns in noise** — FIXED: adaptive
   gate, min-statistics 2 s warmup (speech cannot poison floor), idle EMA,
   threshold max(400, floor×1.35).
8. **Recognizer stream never reset** — FIXED: reset on mode→WAKE transitions
   and COMMAND timeout.
9. **AudioRecord state unchecked** — FIXED: state check after startRecording,
   throws into existing cleanup with log.
10. **listening_enabled read, never written** — FIXED: written on
    start/stop/panel actions.
11. **Background mic-FGS while-in-use muting risk** — ADDRESSED: visible-
    context start button is the primary path; correct FGS type (microphone);
    refusal logged + feedback instead of silent mute/crash.
12. **RECEIVE_BOOT_COMPLETED without receiver** — FIXED: BootReceiver
    implemented (honours listening_enabled, logs, notification fallback id
    1002 if system refuses background FGS start).
13. **Registry 55 rows with Radar leftovers** — FIXED: 21 rows kept
    (WAKE×3, NUM×14, OPEN×4); 34 removed (NAV×6 + BUMP..BLAG_BAD_ROAD Radar
    rows). Teach/learned forms untouched.
14. **English Moonshine dictation; About falsely claimed Arabic** — REMOVED
    per user order, zero-trace sweep (0 entries, 0 dex hits). Arabic
    dictation on sherpa engine (ArabicDictation, diacritics stripped before
    insert); About/license texts corrected. Dictation output is phonetic
    Arabic without spaces/punctuation — recognizable, not clean orthography.
15. **327 MB four-ABI bloat** — FIXED: 102 MB arm64-only (above).
16. **Launcher entry** — CHECKED, was never broken: MainActivity declares
    MAIN/LAUNCHER, exported, aapt launchable-activity resolves; the
    `am start` failure was package state during the crash loop.

## Ship gates
- Closure audit ×2 independent passes, identical: defined 4758, referenced
  5711, unresolved 3 (xmlpull only = 1.0.1 baseline), duplicates 0,
  defpackage 0. Logs `audit-r3-pass1.txt` / `audit-r3-pass2.txt`.
- Hand-edited smali: register-type/check-cast + branch-polarity audit of
  every touched method (loop FEED/IDLE branches, buffered-verify helpers,
  wake-priority scan, decode loop, FGS guard, companion guards); no
  mid-method insertions in borrowed code — helpers appended as new methods,
  branch replacements at existing labels.
- Moonshine sweep final APK: 0. FGS permissions + BootReceiver in final
  manifest (aapt). Registry verified inside APK (21 rows, WAKE_BATAL forms).
- Simulator (user's design, 3 rounds; actual fixed logic + actual model,
  injected TTS/user/noise audio): round 1 found delta-matching + gate flaws,
  round 2 found splicing/warmup-poisoning/matcher-tie flaws, round 3
  (42 cases) ALL KEY CASES PASS: silence dormant (0 feed/decode), «يا بطل»
  cold 4/4 + steady 4/4 + noise SNR+10/+5, «يا رادار» user clear/+10,
  one-breath wake+command dispatch, gap variant, separate command, non-wake
  no false wake, wake-silence-wake 2/2, repeat 5/5, noise-only feed=0,
  dictation cold/steady/SNR+10, COMMAND timeout. Residual model garble:
  user «يا رادار» SNR+5 and wakecmd SNR+10 miss; TTS يا رادار voice fails
  (ذ) — TTS artifact, user voice passes. Logs `simulator/logs/round3_*.log`,
  report `simulator/REPORT-round3.md`.
- Honest limits: TTS ≠ user voice («يا بطل» forms TTS-derived; enrollment
  check advised), generated traffic noise ≠ shop recordings, JVM vs phone
  mic/AGC. **His phone verdict is decisive.**

## Field checklist
1. Uninstall 1.0.1, install 1.0.2 (102 MB — Wi-Fi).
2. Enable accessibility (if HONOR blocks: App info → ⋮ → Allow restricted
   settings, then enable).
3. Open app → panel start button → say «يا بطل» → expect «جاهز».
4. Command: «افتح الكاميرا» (separate or one breath). Repeat ×5.
5. Noise test in shop. Teach-own-command. Arabic dictation into a field.
6. Reboot: listening should resume if it was on (or notification fallback).
