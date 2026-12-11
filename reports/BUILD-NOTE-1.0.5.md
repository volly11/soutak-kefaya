# «صوتك كفاية» 1.0.5 — build note

Date: 2026-12-11. Base: shipped 1.0.4 (MD5 `16e91e03b1b75d3067553854a1540c01`,
vc5). Diagnosis: `DIAGNOSIS-1.0.4-teach.md` + user addition 06:20 (background
survival). Patch: `patch7.py` on `tree-1.0.5` (copy of `tree-1.0.4`), 26
asserted edits. Helpers compiled javac+d8+baksmali from `fix-src/.../fix/`
(`TaughtFuzzy`, `RtlBanner`, `AppLabelRank`, `BackgroundGuard`, updated
`SoutakFixUi`/`BootReceiver`; not hand smali except minimal call sites +
`onTaskRemoved`).

## Delivery

- File: `soutak-kefaya-1.0.5-release.apk`
- Drive: [soutak-kefaya-1.0.5-release.apk](https://drive.google.com/file/d/1ZP_zyqWo2TyZtneKJmp6CPpacdA3FYy1/view?usp=drivesdk) (ID `1ZP_zyqWo2TyZtneKJmp6CPpacdA3FYy1`)
- Size: 102,147,037 B (~102 MB, Wi-Fi)
- MD5: `a8a8036b30908116c2ac4182bb0cd6b2` (Drive readback verified: size + MD5 match)
- vc6 / vn1.0.5, package `com.ousha.voiceaccess`, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same key as 1.0.2–1.0.4 → installs as update over 1.0.4, taught data kept)
- apksigner: v3 true, v1/v2/v4 false. zipalign -p 4 OK. 449 entries,
  0 data descriptors (seekable repack). Single `classes.dex` (contiguous).
- No approval card appeared during upload.

## Fixes

1. **Typed label is a stored form.** Teach save + MyTaughtApps edit now store
   `TaughtFuzzy.formsWithLabel(label, recorded)`: normalized full label,
   label without leading «افتح», recorded forms and their «افتح»-stripped
   variants, deduplicated. Existing rows also work without re-teach: the
   label is derived at match time, while the returned matchedForm is an
   actually stored form so `TaughtStore.findLearned()` resolves the package.
2. **Fuzzy taught matching** inside `RegistryMatcher.match()` (covers
   command window + one-breath remainder): edit-similarity/LCS/bigram/token
   score, threshold 0.60, distinctive long-token guard, near-suffix boost,
   ambiguity guard (two taught apps within 0.03 → no guess), wake/number
   enrolments excluded, candidates <4 chars exact-only. Taught beats
   built-in short forms (كمر/كبر/كس class); long exact built-ins covering
   ≥70% of the utterance still win unless taught ≥0.92; wake wins unless
   taught ≥0.65 (one-breath wake+taught).
3. **Teach confirmation:** enrollment status now shows
   «سمعتها كده: <form> — اتسجّل N صيغة. لو غلط سجّل تاني، ولو صح دوس حفظ»
   before save.
4. **`launchAppByLabel` ranking fixed** via `AppLabelRank`: exact 0,
   starts-with 1, contains 2, unrelated −1 (excluded; previously unrelated
   defaulted to 1 and outranked contains).
5. **Route logging** every match: `route decoded=… action=… form=…
   reason=taught-exact|taught-fuzzy|built-in|no-match|taught-ambiguous
   score=…` (tag `SoutakFix`), plus a `CommandRouter.route` head log.
6. **RTL banner:** overlay root/row/heard/result/hint forced
   `LAYOUT_DIRECTION_RTL` + `TEXT_DIRECTION_RTL` + view-start alignment;
   heard line max 2 lines; lines labelled «سمعت: …» / «النتيجة: …» /
   «ملحوظة: …» (no double prefix).
7. **Background survival.** Root cause: `ListeningService` already returned
   START_STICKY and manifest had no `stopWithTask` (default false), but
   `SoutakService.onDestroy()` dispatched the same ACTION_STOP as the user's
   stop button and `stopListening()` wrote `listening_enabled=false` — on
   HONOR, task-removal/process teardown converted a transient kill into a
   permanent user-off state blocking sticky/accessibility/boot recovery.
   Fix: explicit `android:stopWithTask="false"`; new `onTaskRemoved`
   (logs + schedules one FGS restart alarm via `BackgroundGuard`, never
   stops); accessibility `onDestroy` no longer stops listening;
   `ListeningService.onDestroy` schedules restart only if enabled, not
   user-paused, no recent refusal; user pause persisted
   (`listening_paused_by_user`) and respected by accessibility auto-start +
   boot; explicit stop clears pause + cancels restart; foreground/mic
   refusal paths `markRefused()` then `stopSelf()` (exit audit unchanged).
   Settings panel adds HONOR guidance (Settings → Battery → App launch →
   Manage manually → Auto-launch + Secondary launch + Run in background)
   with an app-settings button, RTL panel text.

## Gates (all pass before upload)

- **Simulator5 (taught entry present, first time)** — actual helper sources
  + real model, Piper kareem-medium cases (`simulator/make_1_0_5_cases.py`,
  log `simulator/logs/simulator5-1.0.5.log`): **55 PASS / 0 FAIL**.
  Teach recorded form ءفتحعلاكسبريس, stored forms
  [افتحعلىاكسبريس, علىاكسبريس, ءفتحعلاكسبريس, علاكسبريس].

  | Case | Decode (norm) | Result |
  |---|---|---|
  | wake يا بطل | يابطل | WAKE_BATAL |
  | افتح على اكسبريس | ءفتحعلاكسبريس | taught, camera NOT opened |
  | على اكسبريس | علاءكسبيس | taught-fuzzy 0.783 over NUM_9/كس |
  | اكسبريس alone | سريس | taught (near-suffix) |
  | speed 1.3× / 0.8×, pitch ±15% | ءفتحعلاكسبريس / ءفتحعلاكسيبريس | taught |
  | noise SNR+10 / +5 | ءفتحعلاكسبرس | taught-fuzzy 0.915 |
  | one-breath wake+taught noise +10/+5, wake+على اكسبريس noise +10/+5 | يابطل…علاءجسبيس | taught |
  | افتح الكاميرا | ءفتحلكاميرت | OPEN_CAMERA (taught score 0.452) |
  | على السوق / dictation | علالسوق / long sentence | no taught dispatch |
  | existing entry (recorded form only) probes | علاكسبريس، علاءفسبريس، سبريس | taught, storedForm resolves |
  | text probes camera/false | افتحلكمر، كامير، كبر / علىالسوق، السوق، سبعت | camera / not taught |
  | rank / RTL / background model | — | PASS (see below) |

- **Echo/wake/dictation regression (Simulator4):** 30/30 assertions PASS,
  exit 0 (`simulator/logs/simulator4-regression-1.0.5.log`).
- **Connect regression (SimulatorConnect):** 7/8 PASS — identical to the
  1.0.3 baseline; the 1 FAIL is the pre-existing B noise SNR+5 seed-75 wake
  garble (ءذابطن), unchanged by this build.
- **Background gate (modelled):** task-removed while enabled → restart;
  explicit stop → no restart; user pause → no restart; refusal → no loop;
  close UI → listening → wake+taught dispatch; explicit stop → no dispatch.
  All PASS in Simulator5. Android/HONOR lifecycle itself is not modelled —
  phone verdict decisive.
- **Verifier** (`verifier/dexverify.py` on final signed APK):
  `com.ousha.*` **1862 PASS / 0 FAIL** (28,808 insns,
  `verifier-1.0.5-ousha.txt`); whole dex **32,206 PASS / 0 FAIL**
  (400,888 insns).
- **Branch polarity** audited on hand-inserted branches: dispatcher
  `if-ltz` skip-unrelated, SoutakService paused `if-eqz` skip-set-false,
  overlay/teach inserts branch-free.
- **Closure audit ×2** (`audit-1.0.5.txt` / `-pass2.txt`, identical):
  defined 4767 (+6 helper classes vs 4761), referenced 5720, unresolved 3 —
  same 3 xmlpull framework classes as 1.0.4 baseline, duplicates 0,
  defpackage 0.
- **Moonshine zero-trace:** 0 hits in dex, 0 entry names.
- **Exit-path audit:** refusal paths still foreground-or-`stopSelf()`
  (markRefused added before each stopSelf); explicit STOP still stops and
  persists `listening_enabled=false`; no auto-start before RECORD_AUDIO.
- **Packaging:** aapt badging vc6/vn1.0.5; zipalign -c -p 4 OK;
  0 data descriptors; cert f7b3f6ba… verified before upload; Drive MD5
  readback matches local.

## Honest limits

- Simulator voice is TTS, not his voice. Severe garble (e.g. عليءسرس class)
  can still miss; miss-survival retry is the path. Near-homophone taught
  phrases can false-positive at threshold 0.60 — ambiguity guard only
  covers two taught apps, not speech that genuinely sounds like the label.
- RTL view properties are verified in smali + text transforms in simulator;
  actual rendering on his HONOR is his field verdict.
- HONOR can still force-kill beyond stock Android rules. Code now survives
  task removal and no longer converts teardown into permanent off, but the
  manual App launch step (Auto-launch + Secondary launch + Run in
  background) may still be required on his phone — guidance is in the
  Settings panel. Background FGS restart from alarm is not guaranteed on
  Android 12+/HONOR; sticky + accessibility reconnect are the other paths.
- If accessibility is disabled intentionally, listening FGS now keeps
  running (by design, independence); accessibility-dependent actions/overlay
  return on reconnect, explicit stop still stops everything.

## Field checklist

Update over 1.0.4 (Wi-Fi, ~102 MB) → re-teach «افتح على اكسبريس» (status
shows what it heard before save) → say it with and without «افتح» →
AliExpress opens, camera does not → «افتح الكاميرا» still camera → read
banner Arabic correctly (سمعت/النتيجة) → hide/close app, say «يا بطل» +
command, listening continues → explicit stop stops. If HONOR still kills
it, apply Settings → Battery → App launch → Manage manually (three
switches) from the in-app panel guidance.
