# «صوتك كفاية» 1.0.10 — build note

Date: 2026-12-11. Base: shipped 1.0.9 tree `tree-1.0.9/` (APK Drive
`1kYFbqKR4g-EhL5UZAlsyIWPcJc0n7LFL`, MD5
`fff3c6d20b8b3e5237066a43e491dd9f`, vc10). User order:
«تمام ابنى النسخه الجديده بنفس التعليمات».

## Root cause (proven)

`RegistryMatcher.smali` line 1203 invoked
`indexOf(Ljava/StringBuilder;Ljava/lang/String;I)I` — descriptor typo,
missing `lang/`. The defined method is
`indexOf(Ljava/lang/StringBuilder;Ljava/lang/String;I)I` (line 710);
the second call site (line 1246) was already correct. Exactly **1**
malformed occurrence in the whole tree (scan of all `Ljava/<segment>`
forms: lang/util/io/nio/math/net/text/security/time + the single
`Ljava/StringBuilder`). At runtime the ScanGuard-reject branch in
`scanInternal` threw `NoSuchMethodError`, the matcher died silently,
total non-response on the phone (clear «يا بطل», no banner, no
«جاهز»). ChatGPT independently confirmed the same defect; its
1.0.10-test.apk was corrupt and never shipped.

Why the 1.0.9 closure audit missed it: the old audit's framework
allowlist contained the blanket prefix `Ljava/`, so
`Ljava/StringBuilder;` counted as framework. New gate
`fix110/closure110.py` uses a refined allowlist (real java.* packages
only) plus method/field-level resolution for every reference whose
owning class is defined in the dex. Proven on the shipped 1.0.9 APK:
FAIL with exactly that one bad method; PASS on 1.0.10.

## Fix (minimal, exactly this)

1. Line 1203 descriptor corrected to `Ljava/lang/StringBuilder;`.
   Tree diff 1.0.9 → 1.0.10: only `RegistryMatcher.smali` (that one
   line) + `apktool.yml` version fields.
2. vc11 / vn1.0.10. No features, no matcher/threshold/audio changes.

## Delivery

- File: `soutak-kefaya-1.0.10-release.apk`
- Drive: [soutak-kefaya-1.0.10-release.apk](https://drive.google.com/file/d/1bGu66RWsSR7amOtPNyTgb2QgpOU3T8Tj/view?usp=drivesdk)
  (ID `1bGu66RWsSR7amOtPNyTgb2QgpOU3T8Tj`, size + MD5 readback verified;
  no approval card appeared)
- GitHub: https://github.com/volly11/soutak-kefaya/releases/tag/v1.0.10
  (source fix in `fix110/` + `source-1.0.10/` changed file)
- Size: 102,212,573 B (~102 MB full, model in APK — download on Wi-Fi)
- MD5: `51c383937353dc4edff487e46f0dc2af`
- vc11 / vn1.0.10, package `com.ousha.voiceaccess`, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same key → update over 1.0.9, taught data kept)
- apksigner v2+v3, v1/v4 off, cert verified. zipalign -p 4 OK.
  449 entries, 0 data descriptors. Single `classes.dex`.

## Gates (all pass; logs in `fix110/`)

- **Closure110 ×2 identical PASS** (`audit-110-pass1/2.txt`):
  defined 4799, referenced 5760, unresolved 3 = xmlpull baseline only
  (`XmlPullParser`, `XmlPullParserException`, `XmlSerializer`),
  malformed `Ljava/<Capital>` types 0, method refs to defined
  classes checked 36,331 bad 0, field refs checked 13,837 bad 0,
  duplicates 0, defpackage 0, moonshine 0. Dex binary scan:
  `Ljava/StringBuilder;` 0 occurrences.
  Same audit on shipped 1.0.9: FAIL, 1 bad method (the defect),
  unresolved 4 incl. `Ljava/StringBuilder;` — gate proven.
- **Verifier** final APK: RegistryMatcher-labelled methods 104 PASS /
  0 FAIL; ousha 2022 PASS / 0 FAIL; whole dex 32,366 PASS / 0 FAIL.
- **Simulator regression** (same harnesses as 1.0.9 re-gate):
  field decodings **14/14**, negatives **44/44** zero false dispatch,
  prefix early-fire 0 wrong / 10, CTC-revision BACK + CLOSE dispatch.
  His clips Sim109 rerun (34 cases, tree-1.0.10 assets): taught-open
  dispatch ×16, **REPEAT_LAST 0, NUM_9 0**, wake «جاهز» clip ×8
  sessions; cmd1/cmd2 decode-garble misses and pink-noise wake garble
  unchanged (known model limits, same as 1.0.9).

## Honest limits

- Simulator/port evidence proves logic on his recorded decodings and
  clips; phone mic path, AEC/NS, shop-noise rendering on the HONOR
  X7b unproven until his field test. The descriptor fix removes the
  proven silent-death path; other field behaviours (close/back/speed)
  carry over from 1.0.9 logic unchanged.
- Stored taught-forms assumption as in 1.0.9 (label + re-teach forms).

## Field checklist

1. Download on Wi-Fi (~102 MB); install as update over 1.0.9
   (do not uninstall; taught data kept).
2. «يا بطل» → «جاهز».
3. «افتح على اكسبريس» → AliExpress opens.
4. «اقفل على اكسبريس» → closes (does not reopen).
5. «ارجع للخلف» → back.
6. Repeat in shop noise; judge response speed.
