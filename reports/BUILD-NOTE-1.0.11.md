# «صوتك كفاية» 1.0.11 — build note

Date: 2026-12-12. Base: shipped 1.0.10 tree `tree-1.0.10/` (vc11).
Diagnosis: `DIAGNOSIS-1.0.10-close.md`. User order: «اتهبب» (build),
after confirming he taught «اقفل على اكسبريس» separately — the
label-hijack scenario is his live case. He also ordered multi-form
enrollment (≥4 recordings, multiple phrasings per app/feature) and
uses «يا رادار» as wake because «يا بطل» decodes wrong for him.
Helpers compiled javac+d8+baksmali from
`fix111/src/com/ousha/voiceaccess/fix/Fix111.java`; smali hooks thin.
Changed existing files (8): TaughtFuzzy, FlexMatch, StreamAligner,
TaughtStore, TeachAppActivity, TeachActionActivity,
SetupWizardActivity, apktool.yml (vc12/vn1.0.11). Assets/lib/manifest
unchanged.

## Fixes (diagnosis §1.0.11 scope, nothing else)

1. **Taught close routes CLOSE:pkg.** `scoreDerivedClose` no longer
   rejects labels starting «اقفل»; `Fix111.addCloseForms` derives
   close forms from the label AND every stored form (open verb swapped
   to اقفل, close verb kept, bare name prefixed) plus clipped-tail
   forms (drop last char, drop last 2, س/ص-drop+clip — اكسبريس→اكبري).
   `Fix111.preChoose` (choose head hook): exact taught form of an app
   entry + close verb (or close-taught label) returns `CLOSE:pkg`
   instead of the label; learned wake-form scan hit returns
   `WAKE_BATAL` instead of the wake label. `Fix111.taughtBeatsBuiltIn`:
   a candidate always beats a builtin hit that is its own entry label.
   `Fix111.skipEntry` (scoreEntry head hook, found by Sim111 gate):
   a taught-close entry never scores as a taught candidate on a
   decode without a close verb, so it cannot hijack open commands.
2. **Multi-form enrollment ≥4.** Teach screens already accumulate
   forms; instruction text now «4 مرات على الأقل وبكذا صيغة».
   `Fix111.mergeForms` (TaughtStore.save head hook): re-teaching the
   same label+package merges new forms into the existing entry
   instead of replacing them (add-to-existing). Storage unchanged:
   forms JSON list, no schema/DB version raise.
3. **«يا رادار» fuzzy wake + wake enrollment ≥4.**
   `Fix111.scoreWake` replaces FlexMatch.scoreWake: batal family keeps
   its ب+ط/ت/ك gate; radar family (يارادار/يارادر/يارادا/يالادار/
   يرادار/يارادارر) gated on length≥6 + ر+د + يا/ير prefix; learned
   wake forms always scored (length guard vs يادار false wake).
   Setup wizard wake slots 3→6, text «يا رادار أو يا بطل 4 مرات على
   الأقل»; يا بطل remains optional/working.
4. **TaughtStore.onUpgrade safe migration.** DROP TABLE replaced by
   `Fix111.onUpgradeSafe`: CREATE TABLE IF NOT EXISTS + guarded
   ALTER ADD useCount; rows preserved on any future DB version raise.
   (Verifier caught the first hook placement clobbering oldVersion
   register p2 with the "db" null-check string; invoke moved to
   method head, re-verified.)
5. **Close tail margin easing.** StreamAligner early-fire for
   taught/close now `Fix111.earlyTaughtCloseOk`: close score≥0.70 +
   tail≥0.60 (was 0.65), taught unchanged 0.70/0.65. No global
   threshold lowering; first/second margin protection is the existing
   choose() ambiguity guard (margin<0.03 & score<0.85 → no dispatch),
   unchanged. Clipped-tail forms raise score/tail for tail-clipped
   decodes (اقفلعليكبر 0.500 → dispatch).

## Delivery

- File: `soutak-kefaya-1.0.11-release.apk`
- Drive: PENDING-UPLOAD
- GitHub: PENDING-RELEASE
- Size: 102,212,573 B (~102 MB full, model in APK — download on Wi-Fi)
- MD5: `a991f2da19e3f8758f2feadd976dfb89`
- vc12 / vn1.0.11, package `com.ousha.voiceaccess`, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same key → update over 1.0.10, taught data kept)
- apksigner v2+v3, v1/v4 off, cert verified. zipalign -p 4 OK.
  449 entries, 0 data descriptors. Single `classes.dex`.

## Gates (all pass; logs in `fix111/`)

- **Close 32 forms × 3 store scenarios** (`close32-111.txt`):
  open-only **32/32** (early-eligible 31/32), taught-close (his case)
  **32/32** early 32/32, taught-close ×4 forms **32/32** early 32/32.
  1.0.10 diagnosis baseline: open-only 29/32, taught-close 22/32.
- **Wake** (`wake-111.txt`): يارادار/يارادر/يارادا/يالادار/يرادار +
  يابطل/ياابطل/تبااطل dispatch WAKE_BATAL; one-breath
  يارادار+open → open, يارادار+close → CLOSE; negatives
  رادار/راديو/دار/يادار/علىالدار/راجل all None.
- **Field decodings 14/14** (`field-111.txt`); **negatives 44/44**
  zero false dispatch (`neg-111.txt`); prefix early-fire 0 wrong/10;
  CTC-revision 5/5 dispatch OK.
- **His clips Sim111** (34 cases, tree-1.0.11 assets, taught open +
  taught close ×4 assumption): taught-open dispatch **×16**,
  **NUM_9 0, REPEAT_LAST 0**, wake sessions dispatch; cmd1/cmd2
  garble misses unchanged (known model limit). Sim gate caught the
  taught-close hijacking open garble before ship → skipEntry fix,
  re-run clean. Matcher latency in sim avg 30–80 ms/partial after
  warm-up (VM, includes expected-variant passes; not device-measured).
- **Closure111 ×2 identical PASS** (`audit-111-pass1/2.txt`):
  defined 4800, referenced 5761, unresolved 3 = xmlpull baseline only,
  malformed `Ljava/<Capital>` 0, method refs checked 36,346 bad 0,
  field refs 13,842 bad 0, duplicates/defpackage/moonshine 0.
- **Verifier** final APK: whole dex **32,381 PASS / 0 FAIL**;
  ousha **2,037 PASS / 0 FAIL**.
- **Branch-polarity audit** of every touched method:
  `fix111/AUDIT-branch-1.0.11.md`.

## Honest limits

- Simulator/port evidence proves logic on his recorded decodings and
  clips; phone mic path, AEC/NS, shop-noise rendering on the HONOR
  X7b unproven until his field test. «يا رادار» live decode forms on
  his phone are not yet captured; fuzzy family + ≥4 enrollment are
  the mitigation, his verdict decides.
- Stored taught forms on his phone assumed label + recorded forms as
  taught; merge-on-reteach only helps after he re-teaches with ≥4
  phrasings.
- Wake enrollment slots are in the setup wizard; re-running setup or
  re-teaching wake adds radar forms. Built-in radar fuzzy works
  without enrollment.

## Field checklist

1. Download on Wi-Fi (~102 MB); install as update over 1.0.10
   (do not uninstall; taught data kept).
2. «يا رادار» → «جاهز» (also «يا بطل» still works).
3. Teach close again with ≥4 phrasings: «اقفل على اكسبريس» ×4
   (forms merge into the existing entry), same for open if wanted.
4. «افتح على اكسبريس» opens; «اقفل على اكسبريس» closes.
5. «ارجع للخلف» → back.
6. Repeat in shop noise; judge response speed.
