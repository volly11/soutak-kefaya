# «صوتك كفاية» 1.0.12 — build note

Date: 2026-12-12. Base: shipped 1.0.11 tree `tree-1.0.11/` (vc12).
User order: explicit approval 2026-12-12 10:03 «اتشغل عفى البرنامجين
وانا مستنيك». Reference-model spec is HIS design (2026-12-12
09:55–09:59): per command 9 written phrasings + speak them; the matcher
consults stored enrollment FIRST, never free analysis. His AliExpress
examples generalized for open/close: «افتح على اكسبريس / على اكسبريس /
افتح ياابنى على اكسبريس / افتح على / افتح برنامج على اكسبريس /
افتح يا واد برنامج على». Field video 09:52: banner «فهمت: افتح على
اكسبريس» but the app never opened, listening «مقفل» — understood-not-
executed. Helpers compiled javac+d8+baksmali from
`fix112/src/com/ousha/voiceaccess/fix/Fix112.java`; smali hooks thin.
Changed existing files (7): TaughtFuzzy, ListeningService, TaughtStore,
TeachAppActivity, StreamAligner, ActionExec, apktool.yml (vc13/vn1.0.12).
New files (4): Fix112.smali, Fix112$Hit.smali, Fix112$ScoredInput.smali,
TeachAppActivity$renderTeach$5.smali. Assets/lib/manifest unchanged.
Teachings preserved (no DB/schema change; update over 1.0.11).

## Fixes (Fix112 plan, BUILD-NOTE-1.0.12-BLOCKED.md scope, nothing else)

1. **Reference model — `referenceMatch` at `TaughtFuzzy.choose` head.**
   Every stored form of every learned entry (+ generated written
   variants) is scored with `scoreEntry`-exact scoring (variants ×
   inputs windows + expected-variant pass with penalty — NOT plain
   FlexMatch.scoreForm, which scores only 0.45–0.50 on his field
   decodings and would never reach the bar). Fire iff best ≥ 0.70 and
   margin ≥ 0.03 vs the second-best DIFFERENT entry. `matchedForm` is
   always the best STORED form verbatim (not a generated variant), so
   the router's exact-form lookup always succeeds. WAKE + NUMBER entries
   skipped; an exact builtin-action scan hit (OPEN_CAMERA / OPEN_STORE /
   OPEN_NOTES / OPEN_HOME_MENU / NUM_*) wins over reference — the model
   never hijacks a builtin the registry matched exactly. Open returns
   the entry LABEL (not the pkg): `CommandRouter.route` cond_8 resolves
   opens via `learnedLookup(matchedForm)` → entry pkg and ignores
   `MatchResult.command`; only encoded commands (`CLOSE:`/`ACTION:`)
   execute from `command`. Close returns `CLOSE:pkg`.
2. **9 written phrasings — `expandForms` in the save hook.** Chained
   after `mergeForms` in `TaughtStore.save` (with `closeLabel`, which
   rewrites the label to «اقفل <name>» for a close pass). No schema
   change: forms JSON list. Open expands to n=45, close n=42, camera n=9.
3. **Close enrollment — «سجّل القفل» button** below the record button
   in `TeachAppActivity.renderTeach` (lambda `renderTeach$5` →
   `Fix112.onCloseRecordTap`); the save hook rewrites the label for
   that pass.
4. **Execution fix — `Fix112.allowInWake` replaces
   `MediaAudioGuard.allowInWake` in `ListeningService.handleRecognized`
   cond_d.** TRUE for CALL-ringing or a reference/taught hit with
   score ≥ 0.85, tail ≥ 0.60, reference margin ≥ 0.03, not echo-only.
   Weak/builtin-only matches still require a wake word.
5. **Back-to-back.** `lastPolledText` cleared after every successful
   route (cond_f + one-breath flush path), so the 2000 ms same-text
   dedupe never blocks close-after-open (different text) and an
   identical command can re-fire immediately. Flush guard 1500 ms →
   400 ms. Same-command 3000 ms suppression in `allowInWake`
   (StreamAligner's same-fire-norm window): a tail re-fire of the
   already-routed command is suppressed; a different command is
   unaffected.
6. **WRITE_SETTINGS at the choke point — `brightGate` at
   `ActionExec.execute` head for `BRIGHT_*`.** If not granted: open the
   system settings page + feedback, return false until granted.
   Brightness/volume phrases already exist; manifest already has the
   permissions.
7. **Streaming — reference hits bypass the Aligner109 pending hold.**
   `referenceEarlyOk` (score ≥ 0.85, margin ≥ 0.03) at StreamAligner
   cond_24 (early-eligible OR) and cond_26 (gate bypass). Weak hits
   (0.70–0.85) go through the hold. See the audit for the polarity
   story: the first patch112.py insertions at cond_24/cond_26 were
   INVERTED vs the 1.0.11 baseline and were repaired by patch112c.py
   before packaging; the repairs preserve the baseline exactly whenever
   referenceEarlyOk is false.
8. **Name check (NEG regression, Sim112 + Python gates).** The decode
   must contain a recognizable fragment of the entry's NAME
   (form-coverage ≥ 0.50 of a base name after verb-stripping). Blocks
   «افتح على البيت» (0.772) and «فتحت شباك» (0.714); false max 0.40,
   true min 0.60. The expanded variant pool (على-kept names + س/ص-drop
   clips) caused it; the pool stays (it fixed open32).
9. **Verb check (Sim112 close_prog regression).** A no-wake OPEN must
   be verb-led (`OPEN_VERB_ONLY` prefix, or «فتح»/«شغل» within the
   first 3 chars — garbled leading junk). The tail of «اقفل برنامج على
   اكسبريس» after the early close-fire («برنامج على اكسبريس»,
   reference 1.000) re-opened the app; now it is ignored. Closes and
   builtins unaffected (a close entry cannot match without a close verb
   at all). `lastSeenRaw` is set at the head of `referenceMatch` on
   EVERY choose, so allowInWake always judges the flush decode, never
   a stale partial. With a wake word this check never runs.

## Delivery

- File: `soutak-kefaya-1.0.12-signed.apk` (Drive name
  `soutak-kefaya-1.0.12-release.apk`)
- Drive: [soutak-kefaya-1.0.12-release.apk](https://drive.google.com/file/d/1wnUa3n_s7804mj3CUowYf71C0n7K2Tql/view?usp=drivesdk)
  (ID `1wnUa3n_s7804mj3CUowYf71C0n7K2Tql`, size + MD5 readback verified;
  no approval card appeared)
- GitHub: https://github.com/volly11/soutak-kefaya/releases/tag/v1.0.12
  (commit `a487159` via clone: fix112/ + source-1.0.12/ changed
  files + reports/; release APK asset 102,228,957 B verified via gh,
  sha256 `a42f2847545658aeb05934f4c0dae4dfbe8ebfe08f7cdeb72b2d9183d29ca2aa`)
- Size: 102,228,957 B (~102 MB full, model in APK — download on Wi-Fi)
- MD5: `5c76c240f75f6251c6346fff46da2afa`
- vc13 / vn1.0.12, package `com.ousha.voiceaccess`, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same key → update over 1.0.11, taught data kept)
- apksigner v2+v3, v1/v4 off, cert verified. zipalign -p 4 OK.
  449 entries, 0 data descriptors (apktool raw output repacked with a
  seekable writer before zipalign/sign — the raw build had 201).
  Single `classes.dex`.

## Gates (all pass; logs in `fix112/`)

- **Sim112** (`sim112.log`, 22 cases × PRE/POST, his clips + Piper
  kareem-medium + pitch variants):
  - PRE (1.0.11) reproduces the stall: open→close at gaps 0.3/0.8/1.5 s
    → open dispatches, close ignored at all 3 gaps; close_nowake and
    open_nowake ignored.
  - POST dispatches open + close (no-wake) at all 3 gaps; close_nowake
    and open_nowake dispatch (no-wake); camera dispatches OPEN_CAMERA
    (no hijack); his cmd3/cmd4 dispatch open; Piper open_son/prog,
    close_full/short/prog/pitchup/pitchdown, ali dispatch once;
    session_wake_cmd4 dispatches once (same-command guard kills the
    tail re-fire); close_prog dispatches CLOSE once (tail re-open
    ignored by the verb check); repeat_open dispatches once via
    one-breath (first half weak 0.752, correctly ignored).
  - open_bare dispatches in neither mode (bare «اكسبريس» decodes as
    «س» — model limit, pre-existing).
- **Python port** (`matcher_test_112.py`, final suite run):
  - FIELD 14/14 (`field-112.txt`); NEG 44/44 zero false (`neg-112.txt`).
  - CLOSE32 32/32 ×3 scenarios: open-only 32/32 (early 31/32),
    taught-close 32/32 (early 32/32), taught-close-x4 32/32
    (early 32/32). OPEN32 32/32 ×3 (early 30/32).
  - REFMARGIN 64/64 fired, 64/64 matchedFormStored.
  - WAKE cases pass; PREFIX 12 cases, 0 wrong dispatch; CTC
    hangup-real2 control passes; EXPAND open n=45 / close n=42 /
    camera n=9 (≥9 each, all close forms verb-led).
  - NOWAKE 6/6: close_prog tail («علاءكسبريس», 1.000) blocked,
    verb-led no-wake open/close allowed, bare name blocked,
    0.848 weak hit blocked (0.002 under the 0.85 bar — needs a wake
    word, by design).
- **Closure112 ×2 identical** (`closure-112-pass1/2.txt`):
  defined 4805, referenced 5766, unresolved 3 (xmlpull baseline only),
  malformed 0, method refs bad 0, field refs bad 0. PASS.
- **Verifier type-flow** (tree + final APK dex, identical counts):
  whole dex 32,410 PASS + 1 FAIL — the single FAIL is pre-existing in
  untouched androidx `EditorInfoCompat.trimLongSurroundingText`
  (identical in the tree-1.0.11 baseline; 1.0.11's "32,381/0" was
  measured differently). Ousha scope 2,067/0. Fix112 27/27,
  ListeningService 96/96, StreamAligner 6/6, TaughtStore 44/44,
  TeachAppActivity 62/62, ActionExec 11/11, TaughtFuzzy 52/52.
- **Branch-polarity audit** (`AUDIT-branch-1.0.12.md`): every touched
  method audited line-by-line; cond_24/cond_26 inversion caught and
  repaired (patch112c.py) before packaging; sim/tree divergence
  documented (sim models intended streaming logic; tree polarity
  verified by truth-table audit, not by the sim).

## Field checklist (his phone — the only proof)

1. Teach open «افتح على اكسبريس» ≥4 phrasings + 9 written forms;
   teach close «اقفل على اكسبريس» ≥4 phrasings (use «سجّل القفل»).
2. «يا رادار» wake, then «افتح على اكسبريس» → opens.
3. Open, then immediately «اقفل على اكسبريس» with NO wake word →
   closes (the 1.0.11 stall case). Repeat at once / after a pause.
4. «اقفل برنامج على اكسبريس» → closes once, does NOT re-open.
5. Back («ارجع للخلف»), shop noise, his real voice (not TTS).

## Honest limits (not yet proven on his phone)

- One-breath wake+close («يا رادار اقفل…» in one breath) dispatches
  OPEN twice, never CLOSE — PRE-EXISTING, both modes: the jahez clip
  mute (~1020 ms) swallows «اقفل» after the wake early-fire, and the
  verb-less tail matches open. The no-wake close path (the Fix112
  design) passes; say the close as a separate utterance after the
  wake, or without a wake word at all.
- No-wake open needs score ≥ 0.85: a verb-led open at 0.848 is
  ignored without a wake word (0.002 under the bar — needs «يا رادار»
  first, by design).
- Bare «اكسبريس» alone decodes as «س» — model limit, pre-existing.
- Dedupe-clear after a successful route is audit-verified only; the
  sim's repeat_open case does not exercise it (first half is a weak
  0.752 ignore).
- Verifier whole-dex 1 FAIL is pre-existing untouched androidx code,
  not a Fix112 defect.
