# TinyASR into «صوتك كفاية» — TRIAL BUILD REPORT (§18, part 2)

Date: 2026-12-12. Author: subagent (integration + trial-build phase).
Base: **v1.0.11 tag + Fix112** (see §0.1 — the one judgment call in this
build). Trial = **TinyASR ONLY** (sherpa/Misbar removed, no engine switch).
User order: «ابنى» 2026-12-12 12:42 (explicit build approval; resolves the
clone execution-risk blocker from part 1 — fresh clone used instead).

## 0. DELIVERABLE

- **Trial APK (private Drive link only — GPL decision pending, never public):**
  [soutak-kefaya-1.0.12-tinyasr.apk](https://drive.google.com/file/d/1X0W6tXd49Z8yl3kIBYSHIDQTayD-Bdgr/view?usp=drivesdk)
  (Drive ID `1X0W6tXd49Z8yl3kIBYSHIDQTayD-Bdgr`, size + MD5 readback
  verified; no approval card appeared; `shared: false`)
- **Size: 47,010,421 B** (~47 MB — 55 MB smaller than 1.0.11/1.0.12)
- **MD5: `e1732e3828979e8066a13a560a52d7a7`**
- **SHA-256: `c84f0b12644e7019bd1547680fb77f12846c24b9b291605930458c79ec128adf`**
- **vc14 / vn1.0.12-tinyasr**, package `com.ousha.voiceaccess`, arm64-v8a only
- **Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`**
  (same soutak key → update over 1.0.11 vc12 AND 1.0.12 vc13; taught data kept)
- **Branch:** `tinyasr-integration` on github.com/volly11/soutak-kefaya
  (from tag v1.0.11; trial sources + changed smali + reports; NO release
  asset, NO APK on GitHub — private Drive only)
- **1.0.12 untouched:** tag v1.0.12, release APK, and `tree-1.0.12/` are
  byte-untouched. The trial was built from a separate copy.

### 0.1 The base judgment call (read this first)

The task said "BASE: tag v1.0.11" and, in the same breath, "existing Fix112
reference matcher unchanged as decision layer". Those two cannot both be
literally true: **Fix112 does not exist in the v1.0.11 tag** (it was built
after 1.0.11 shipped, as smali patches on `tree-1.0.11/` producing
`tree-1.0.12/`), and the pre-merge dispatch numbers (47/52) were measured
through the Fix112 matcher. Building on bare 1.0.11 would have shipped the
known open→close stall and close-hijack bugs that Fix112 fixed, and would
have invalidated every pre-merge number.

So the trial base is the **1.0.12 code state = v1.0.11 + all Fix112 fixes**,
with ONLY the engine swap (sherpa→TinyASR) + version bump on top. The
1.0.12 release itself (tag, APK, tree) was not modified. If the parent
wants the trial rebased onto bare 1.0.11 instead, the engine-swap work is
isolated (5 new files + 3 small smali edits) and can move — but that build
would need its own dispatch re-measurement, because the 1.0.11 matcher
scores differently.

Version note: vc14 (not vc13) because 1.0.12 already occupies vc13 — a
vc13 trial could not install as an update over a 1.0.12 install. vn
`1.0.12-tinyasr` marks it unmistakably as the trial, not the field-test
1.0.12.

## 1. VERDICT — trial built, all offline gates pass, phone verdict pending

- **Trial APK exists, signed with the same key, installs as an update.**
- **Closure ×1 PASS, verifier ×2 PASS (0 FAIL whole dex — better than
  1.0.12's 1 pre-existing androidx FAIL).**
- **Host integration test of the REAL engine + REAL JNI + REAL library:
  17/17 PASS** on his clips (live stream = file decode on all 7 clips,
  ar one-shot, silence → empty).
- **Adapter + matcher end-to-end (Fix112 port, adapted texts): ar-EG 46/52,
  ar 46/52, 0 real command errors** — same verdicts as raw text, with
  scores HIGHER across the board (his open attempts 0.92–0.95, all above
  the 0.85 no-wake bar).
- **Nothing here is a device result.** Mic path, on-phone latency,
  battery/heat, and update-over taught-data preservation are UNMEASURED
  until his field test. The phone is the final judge, as always.

## 2. WHAT CHANGED (files)

### 2.1 New files (Java, compiled javac+d8+baksmali — not hand-written smali)

In `tinyasr-work/src/java/` (branch: `tinyasr/src/java/`):

| file | what it is |
|---|---|
| `engine/TinyAsrJni.java` | Native declarations for `libtinyasr.so` (`nativeLoad/FreeModels/NewSession/Push/Finish/FreeSession/TranscribeFile/Version`); `System.loadLibrary("tinyasr")` in static init. |
| `engine/TinyAsrEngine.java` | The engine. Same public surface as removed MisbarEngine (`load/feed/pollText/startStream/stopStream/release/transcribeOnce/isLoaded/isStreaming/getLoadTimeMs` + `SAMPLE_RATE`) so call sites needed only the type rename. Adds `transcribeOnceLang(samples, lang)` for the ar fallback. Loads models from assets into memory (hash-checked), single live session ar-EG, single thread, no core pinning. `pollText()` returns FULL cumulative text (committed + current partial), exactly like shipped MisbarEngine.pollText. |
| `engine/ArabicTextAdapter.java` | Pure-Java adapter: strips punctuation/diacritics/tatweel, folds ؤ/ئ/أ/إ/آ/ى, maps ة→ه, keeps word spaces. Never routes TinyASR text through PhonemeNormalizer (see §6). |
| `fix/TinyAsrFallback.java` | Flush-path ar fallback: decodes ar-EG first, scores through the real matcher (`TaughtFuzzy.lastScore`, reset to 0 first), re-decodes with ar iff score < 0.85, keeps the higher. Sequential, one live session. |
| `fix/ArabicDictation.java` | REWIRED dictation (same `load/transcribe/release/isLoaded` API, no call-site change): sherpa Zipformer one-shot → TinyASR file-mode decode. See §2.4. |

In `tinyasr-work/src/jni/` (branch: `tinyasr/src/jni/`):
| file | what it is |
|---|---|
| `tinyasr_jni.cpp` | Thin JNI bridge over the TinyASR C API v9 (see §5). |

### 2.2 Deleted

- `smali/com/ousha/voiceaccess/engine/MisbarEngine.smali` +
  `MisbarEngine$Companion.smali`
- `smali/com/k2fsa/**` (20 files — the whole sherpa-onnx Java API; after
  the engine swap + dictation rewire, zero references remained)
- `lib/arm64-v8a/libsherpa-onnx-*.so` + `libonnxruntime.so`
- `assets/ousha_sherpa/` (72.7 MB ONNX + tokens.txt + README)

### 2.3 Patched smali (3 files, mechanical + 1 hook)

- **Engine rename** `MisbarEngine` → `TinyAsrEngine` (type descriptor only):
  ListeningService 51×, StreamAligner 6×, VoiceTranscriber 9×.
- **PhonemeNormalizer → ArabicTextAdapter** at 3 engine-output sites:
  `ListeningService.handleRecognized` (p1→p2), `fixMaybeFlushUtterance`
  WAKE branch (v0→v1), `VoiceTranscriber.transcribe` (p0→p0). The
  dictation `flushUtterance` site was deliberately LEFT as-is (see §2.4).
- **Fallback hook** in `fixMaybeFlushUtterance` (`.locals 8→9`, samples
  saved in new v8, `transcribeOnce` call replaced by
  `TinyAsrFallback.transcribeBest(engine, samples, matcher)`).
- `apktool.yml`: vc13→14, vn `1.0.12`→`1.0.12-tinyasr`.

### 2.4 Dictation — what "untouched" actually meant

`MoonshineDictation.kt` (the repo source) is **not in the shipped APKs at
all** — there are no moonshine models and no such class in 1.0.11/1.0.12.
The SHIPPED dictation is `ArabicDictation` (fix class) running one-shot
decodes on the sherpa Zipformer model. Removing sherpa would have killed
the shipped dictation outright, so the trial rewires `ArabicDictation` to
TinyASR file-mode decode behind the identical API. Dictation keeps
working (and TinyASR's clean word output is strictly better for insertion
than sherpa phoneme garble, which the old code had to strip diacritics
from). One pre-existing finding, NOT fixed in the trial: the dictation
stop-phrase check in `flushUtterance` (`normalized.contains("وقف الكتاب")`)
can never match, because the needle contains a space and
PhonemeNormalizer strips all spaces — dead in 1.0.12 too. Left exactly
as-is; out of trial scope.

### 2.5 Untouched (verified, not assumed)

- **TaughtStore / taught data**: no schema change, no DB version change.
  Update-over preserves taught commands (field-verification item §13.8).
- **Fix112 decision layer**: `referenceMatch`, `allowInWake`, StreamAligner
  gates, EchoGuard, EnergyGate, `TaughtFuzzy`/`FlexMatch` — byte-identical
  except the 3 adapter call sites and the fallback hook.
- **Recorded confirmations**: «جاهز»/«حاضر»/«سجلت» still play from recorded
  asset files; TinyASR adds no audio output. Silent miss unchanged.
- **One mic / one channel / one live session**: the ar fallback is a
  sequential re-decode of buffered audio, never a second live engine.
- **No INTERNET permission added.** No audio leaves the device.
- `TaughtFuzzy.lastScore/lastKind/lastTail` are the score channel the
  fallback reads (public static volatile fields, verified in smali).

## 3. BUILD

- Working tree: `~/workspace/soutak-kefaya/tinyasr-work/tree-trial/`
  (copy of `tree-1.0.12/`; original untouched).
- Native: `libtinyasr.a` (prebuilt, §5) + `tinyasr_jni.cpp` → NDK r27c
  `aarch64-linux-android29-clang++ -O2 -fPIC -shared -static-libstdc++`
  → `libtinyasr.so` 6,872,984 B, SHA-256
  `fcfeaca1abf2a01489cb1ff5d5f8588c5c73e0470d6e9e059b851a0646f8333f`.
  NEEDED: only liblog/libm/libdl/libc (no `libc++_shared` — statically
  linked; the first link needed it and was rebuilt).
- Java: `javac --release 8 -encoding UTF-8` (android.jar API 36) + `d8
  --min-api 29` + baksmali 2.5.2. (d8 36 rejects a directory input — pass
  the .class files explicitly.)
- APK: apktool 2.11.1 → repack (seekable writer, 0 data descriptors) →
  `zipalign -p 4` → apksigner with soutak keystore (alias `soutak`).
  **Signing state: v3-only in effect** (v1/v2/v4 false, v3 true) — this is
  IDENTICAL to the shipped 1.0.12's verified state (same apksigner, same
  flags), not a trial defect; minSdk is 29 so v3 suffices.
- **Build incident, fixed before ship:** the first signed build FAILED
  the verifier (see §8.1) AND a stale `trial-aligned.apk` made zipalign
  refuse to overwrite, so the re-sign briefly re-signed the OLD file
  (same MD5 gave it away). Both caught by the gates; the shipped file is
  the rebuilt one (new MD5 `e1732e38…`).

## 4. MODELS (location + hashes)

In the APK under `assets/tinyasr/` (read by the engine via AssetManager,
never extracted to files — `tinyasr_load` takes memory):

| file | size | SHA-256 (verified in-APK by readback) |
|---|---|---|
| `assets/tinyasr/ar.tzf` | 47,732,701 B | `9d7104277ee5cb5e6e2b66ad135ea1eea841ea43b1eb4108227e1ad47bcfaf41` |
| `assets/tinyasr/silero_vad.onnx` | 2,204,103 B | `f6f4407b41e05e277e7f5cfd9b9ae957b1dfe763c6076a934734c0b448e09b31` |

Single `ar.tzf` file, 12 language slots; trial uses `ar-EG` live and `ar`
for the flush fallback re-decode. The engine hash-checks both files in
Java before native load and refuses to load on mismatch (logs + returns
false; the trial has no sherpa to fall back to — the service reports
«نموذج السمع مش راضي يتحمّل» exactly as before on load failure).

## 5. JNI BRIDGE

`tinyasr_jni.cpp` (203 lines) maps 8 native methods 1:1 onto the C API:

| Java | C API |
|---|---|
| `nativeVersion()` | `tinyasr_version()` (expect 9) |
| `nativeLoad(asr, vad)` | `tinyasr_load(bytes, len, …)` — the library COPIES the bytes; Java arrays are dropped after load |
| `nativeFreeModels(h)` | `tinyasr_free` (NULL-safe) |
| `nativeNewSession(h, langs)` | `tinyasr_session_new(m, langs, NULL, NULL, beam 0, low_cpu 0)` |
| `nativePush(s, pcm, n)` | short→float (/32768), `tinyasr_session_push`, returns event JSON |
| `nativeFinish(s)` | `tinyasr_session_finish`, returns final event JSON |
| `nativeFreeSession(s)` | `tinyasr_session_free` (NULL-safe) |
| `nativeTranscribeFile(h, pcm, n, langs)` | `tinyasr_file_new` + `file_next` loop; extracts `"text"` words in C++ and returns plain space-joined text |

All native functions null-check handles and never throw. All calls are
serialized by the engine's `synchronized` methods; the library runs
single-threaded (no `tinyasr_set_threads`, no core pinning — RTF ~0.04
leaves 25× headroom and the phone stays cool; revisit only if the field
test shows latency trouble). EOU events are ignored by design (EnergyGate
stays authoritative — the EOU head emitted nothing on any eval clip).

## 6. WHY THE ADAPTER (and why PhonemeNormalizer stays for the matcher)

`PhonemeNormalizer.normalize` was built for sherpa garble: it strips
spaces, collapses repeats, and maps ة/ه→ت. `FlexMatch.normalize` (the
matcher's own normalizer) does the same folds — the two agree on clean
text except punctuation, which NEITHER strips. TinyASR emits punctuation
("افتح برنامج علي اكسبرس."), so the adapter's real job is the punctuation
strip (+ diacritics/tatweel + letter folds), keeping word spaces for the
matcher to strip itself. Proof it helps: adapted matcher scores are
HIGHER than raw on 38/55 clips (e.g. his cmd3 0.84→0.93 ar-EG,
close_full 0.98→1.00, teach family 0.91→0.94). `PhonemeNormalizer` itself
stays in the tree — the matcher's internals (`RegistryMatcher.scan`,
`matchAll`, `CommandRouter.route`) still use it on their own paths, and
the dictation stop-phrase site still calls it (dead check, §2.4).

## 7. SIZE

| component | 1.0.11 / 1.0.12 | trial 1.0.12-tinyasr |
|---|---|---|
| APK total | 102,212,573 / 102,228,957 B | **47,010,421 B** (−55 MB) |
| speech model in APK | 72.7 MB ONNX | 47.7 MB `ar.tzf` |
| VAD | — | 2.2 MB `silero_vad.onnx` |
| native libs | 36.5 MB sherpa .so set | 6.9 MB `libtinyasr.so` |
| classes.dex | ~6.1 MB | 6,167,376 B |
| entries / data descriptors | 449 / 0 | 445 / 0 |

Wi-Fi download still recommended (47 MB), but the trial is less than half
the old size.

## 8. GATES (all pass on the shipped file)

### 8.1 Verifier (dexverify.py — register type-flow, the hard gate)

- **Ousha scope: 2,078 PASS / 0 FAIL. Whole dex: 32,088 PASS / 0 FAIL.**
  (1.0.12 whole dex was 32,410 PASS + 1 FAIL in untouched androidx code;
  this build is clean throughout.)
- **The verifier caught a real bug before ship:** my first fallback hook
  passed the samples array (`[S`) where `transcribeBest` expected the
  decoded text (`String`) — `[0x0048] v0 has type Ref([S) which is not
  assignable to Ljava/lang/String;`. Fix: `transcribeBest` now takes
  `(engine, samples, matcher)` and does the ar-EG decode itself. The
  verifier passes on the rebuilt APK. This is the gate working as
  designed — the hook's Java logic was right, its smali wiring was wrong,
  and the type-flow check caught it.
- **Branch-polarity audit** of the hand-written smali (hook + 3 adapter
  sites + rename): the hook saves samples in new v8 before any reuse,
  v8 is untouched between save and call, the invoke descriptor matches
  `(TinyAsrEngine;[SLRegistryMatcher;)String`, and all downstream paths
  (blank check, WAKE branch, handleRecognized) are byte-identical to
  1.0.12. The logic itself lives in compiled Java, not hand-written smali.

### 8.2 Closure audit (closure112.py, on the shipped APK)

- **CLOSURE110 PASS**: defined 4787, referenced 5748, unresolved 3 =
  xmlpull baseline only (same 3 as 1.0.11/1.0.12), malformed
  `Ljava/<Capital>` 0, method refs 36,046 bad 0, field refs 13,806 bad 0,
  duplicates 0, defpackage 0, moonshine 0.

### 8.3 Host integration test (REAL engine + REAL JNI + REAL library)

`host-test/HostTest.java` — same `tinyasr_jni.cpp`, host-built
`libtinyasr.so`, real `TinyAsrEngine.java`, stub Android classes, real
model bytes, his clips. **17/17 PASS:**

- load=true, loadTimeMs 978 ms (host; includes 50 MB asset read).
- Live stream (100 ms chunks + 1.0 s tail silence) == file decode on all
  7 clips: his wake/cmd1/cmd2/cmd3/cmd4, radar wake, non-wake speech.
- `transcribeOnce` (ar-EG) and `transcribeOnceLang` (ar) match the
  pre-merge eval texts on cmd1/cmd4.
- Silence (10 s) decodes to empty.
- First partial 0.03–0.47 s after feed start on host (clips carry lead
  silence; eval-measured 0.4–0.7 s after speech start).

### 8.4 Simulator — adapter + Fix112 matcher end-to-end

Real Java `ArabicTextAdapter` run over all 64 pre-merge TinyASR raw
outputs, then the Fix112 matcher port (`dispatch_check.py`, 52 scored
clips):

| engine | dispatch (adapted) | dispatch (raw, part 1) |
|---|---|---|
| TinyASR ar-EG | **46/52** | 46/52 |
| TinyASR ar | **46/52** | 47/52 |
| sherpa (1.0.11, part 1) | 47/52 raw, **2 real command errors** | — |

**0 real command errors for both TinyASR dialects.** The 6 misses per
engine are the same explained set as part 1: `wake_cmd_express` +
`wake_false_souq` (wake-only dispatch — correct: wake heard, no command,
app waits); `open_bare` (bare «اكسبريس», 0.92/0.83 — blocked in the real
app by the Fix112 verb gate; FIELD-TEST item §13.4); `batal_repeat5`
(harness artifact — first wake early-fires live); `tts_wake_clear`
(missed by ALL THREE engines incl. sherpa); `tts_wakecmd_clear` (a radar
utterance, n/a for soutak). The one ar verdict change vs raw
(`wake_cmd_express`: None→WAKE_BATAL) is the adapter IMPROVING wake
recognition (punctuation strip lets the built-in wake scan match
exactly) — the harness's EXPECT=None was already too strict per part 1.

Scores on his open attempts (adapted): cmd1 0.95, cmd3 0.93, cmd4 0.95 —
all comfortably above the 0.85 no-wake bar (sherpa: 0.74/0.76/0.92).
Close forms 0.77–1.00; the 0.77 (close_short, ar) is exactly the case the
flush fallback re-decodes (ar-EG 0.89 there — fallback keeps ar-EG).

### 8.5 Packaging checks (on the shipped file)

- `apksigner verify`: cert `f7b3f6ba…` ✓, v3 true (v1/v2/v4 false — same
  as shipped 1.0.12, §3).
- `zipalign -c -p 4`: OK. 445 entries, 0 data descriptors (repack
  verified). `aapt2 dump badging`: `com.ousha.voiceaccess` vc14
  vn1.0.12-tinyasr.
- In-APK model hashes match §4 (readback through the zip). `lib/` holds
  ONLY `libtinyasr.so`. No `MisbarEngine` / `k2fsa` / `ousha_sherpa`
  strings remain in the dex (grep-verified).
- Drive readback: MD5 `e1732e38…` == local, size 47,010,421 == local,
  `shared: false`.

## 9. MEMORY / CPU (honest: host numbers only, phone unmeasured)

- Model on disk 47.7 MB + VAD 2.2 MB; loaded ~46 MB int4 (stays int4) +
  VAD; ONE engine in RAM at a time (trial has only TinyASR; the ar
  fallback re-uses the same loaded models — different session, same
  `Models` object — no second copy).
- Host load 978 ms (VM, includes asset read); eval-VM model load ~300 ms.
  RTF 0.04 file-mode, ~0.04–0.18 streaming (this VM, 1 thread).
- Single-threaded decode, no core pinning, no extra threads.
- **Phone CPU/RAM/battery/heat during a long listening session:
  UNMEASURED.** The field test (§13.7) is the only measurement that
  counts. No claim is made here about on-phone latency or temperature.

## 10. EGYPTIAN PERFORMANCE (his voice — the only metric that matters)

- Corrected set A (4 clips, «افتح برنامج على اكسبريس» / «يا بطل»):
  TinyASR CER **0.075 (ar) / 0.087 (ar-EG) vs sherpa 0.375** (part 1).
- Radar-sim set B: CER 0.068/0.070 vs sherpa 0.453. TTS controls: 0.164/
  0.168 vs sherpa 0.353. Shop noise SNR 10 and 5: decodes correctly at
  both levels; noise-only and 10 s silence decode to empty (no
  hallucination, no false wake).
- ar vs ar-EG: neither dominates; they complement (part 1 §5). Trial
  ships BOTH slots in the one file with the §5 rule: live ar-EG, flush
  re-decode with ar iff best reference score < 0.85.
- "Egyptian-trained" is NOT claimed: `ar-EG` is a dialect decoder slot
  in the one `ar` model; only its BEHAVIOR on his Egyptian speech was
  tested (part 1 §1).

## 11. MISBAR vs TINYASR (trial)

| | Misbar (sherpa Zipformer, 1.0.11/1.0.12) | TinyASR (trial) |
|---|---|---|
| Model | 72.7 MB ONNX + tokens.txt | 47.7 MB TZF + 2.2 MB VAD |
| Native libs | 36.5 MB (3 .so + onnxruntime) | 6.9 MB (1 .so, Rust staticlib + thin JNI) |
| Output text | spaceless diacritic garble, needs PhonemeNormalizer | clean punctuated Egyptian Arabic with spaces |
| Matcher input | phoneme-normalized | ArabicTextAdapter (punctuation strip) |
| His voice CER | 0.375 | 0.075 / 0.087 |
| Dispatch (52) | 47/52, 2 REAL errors (false-fire OPEN on bare name; CLOSE misread as OPEN) | 46/52, 0 real errors |
| No-wake open scores | 0.74–0.92 (two below the 0.85 bar) | 0.92–0.95 (all above) |
| Speed (VM) | RTF 0.11 | RTF 0.04 |
| Dictation | sherpa one-shot (phoneme garble) | TinyASR file decode (clean words) |
| APK total | ~102 MB | ~47 MB |

## 12. FIXED (in this trial)

1. The 1.0.9 one-letter matcher typo class of bug is structurally gone
   for the command path: the engine now returns words, not phonemes.
2. Sherpa's false-fire OPEN on a bare name and CLOSE→OPEN misread (part 1
   §4.2) do not occur with TinyASR (both dialects dispatch those clips
   correctly in the port).
3. No-wake open no longer needs «يا بطل» first on his voice: his open
   attempts score 0.92–0.95, above the 0.85 bar (sherpa needed the wake
   for cmd1/cmd3).
4. Dictation text is clean words, not phoneme garble.
5. APK shrank 55 MB; one engine, one native lib, no ONNX runtime.

## 13. REMAINING / FIELD CHECKLIST (his phone is the final judge)

1. Install on Wi-Fi (~47 MB) as an UPDATE over 1.0.11/1.0.12 — do NOT
   uninstall; taught data must survive (verify one old taught command
   still works after the update).
2. Teach/keep «افتح على اكسبريس» (≥4 phrasings); say it — must open,
   with and without «يا رادار» first.
3. «يا رادار» wake → «جاهز» (recorded file) → command → executes;
   miss stays silent (no «ما فهمتش» spoken).
4. Bare «اكسبريس» alone, no wake → must NOT open (verb gate; the port
   scores it 0.92 — the gate, not the score, is what blocks it).
5. Close without wake («اقفل على اكسبريس», «اقفل برنامج على اكسبريس») →
   closes once, does not re-open. Back («ارجع للخلف»), camera, dictation.
6. Shop noise, fast/slow speech, his real voice (not TTS).
7. Battery/heat during a long listening session; first-result latency
   on his HONOR (early-fire timing was tuned on sherpa's ~100 ms partial
   cadence; TinyASR's first partial is 0.4–0.7 s after speech start —
   watch whether wake/command feel late).
8. Load failure has no fallback in the trial (no sherpa): if the model
   fails to load the service reports it; 1.0.11/1.0.12 remains the
   working fallback build.
9. `tts_wake_clear.wav` miss is shared by all engines — still check a
   clean «يا بطل» on the phone (the passing `wake.wav` case).
10. One-breath wake+close («يا رادار اقفل…») is a PRE-EXISTING 1.0.12
    limit (jahez-clip mute swallows «اقفل») — NOT fixed here; say the
    close as a separate utterance or without a wake word.

## 14. KNOWN LIMITS (not fixed, not hidden)

- No device result exists yet (§1). Everything phone-side is unproven.
- Early-fire timing re-check needed (§13.7).
- EOU head emitted nothing on eval clips; EnergyGate stays authoritative.
- The dictation stop-phrase check is dead (pre-existing, §2.4).
- The ar fallback only runs at flush time (complete utterances), not on
  live partials — by design (§5 rule, one live session).
- `TaughtFuzzy.lastScore` is read immediately after the helper's own
  `matcher.match()` on the same thread; a concurrent live-path match
  could theoretically interleave the static fields — the flush runs when
  speech has ended (≥700 ms silence), so no live matching is in flight;
  and the score is only a which-text heuristic, never a safety decision.
- Verifier/closure/simulator prove the code and the logic, not the mic
  path, AEC/NS, or shop-noise rendering on the HONOR X7b.

## 15. LICENSE STATUS (unchanged from part 1 — NO decision made)

- **TinyASR engine + `ar` model: GPL-3.0-or-later** (upstream README +
  Cargo.toml). Silero VAD: MIT (keep its notice). Training data: YODAS
  v3, CC BY 3.0.
- The trial APK is a **private Drive link only** (owner-only,
  `shared: false`, no permissions granted, no GitHub release asset, no
  store listing). That is still distribution, so GPL applies to it.
- **Before ANY public distribution** of a TinyASR build, one of these
  must happen (USER decision required — NOT decided here):
  1. Release the app's source under GPL-3.0-or-later (the clean route:
     the trial branch already publishes the integration source on the
     public repo — the remaining step is a GPL notice + upstream LICENSE
     + YODAS/Silero attribution in the app), OR
  2. Obtain a different license from the TinyASR author (no evidence
     such an offer exists — do not assume it), OR
  3. Do not distribute the TinyASR build at all (private trial only).
- The signing key is unaffected by the license question (same key, same
  cert; the key itself is never published).

## 16. KEY STATUS

- Keystore `~/workspace/soutak-kefaya/signing/soutak-kefaya.keystore`
  (alias `soutak`, cert SHA-256 `f7b3f6ba…`), same key as 1.0.11/1.0.12.
  No rotation, no new key. Password value never recorded (`.pass` file,
  600 perms, used via stdin piping only).
- The trial installs as an update over 1.0.11 (vc12) and 1.0.12 (vc13)
  by versionCode (vc14) + same cert. Taught data lives in the app's
  private store and is untouched by the update path.

## 17. FILES (this phase — workspace)

Created:
- `tinyasr-work/tree-trial/` — patched working tree (copy of tree-1.0.12)
- `tinyasr-work/src/java/com/ousha/voiceaccess/engine/{TinyAsrJni,TinyAsrEngine,ArabicTextAdapter}.java`
- `tinyasr-work/src/java/com/ousha/voiceaccess/fix/{TinyAsrFallback,ArabicDictation}.java`
- `tinyasr-work/src/jni/tinyasr_jni.cpp`
- `tinyasr-work/src/stubs/com/ousha/voiceaccess/{engine/RegistryMatcher,fix/TaughtFuzzy}.java` (compile-time only)
- `tinyasr-work/patch_trial.py` (the tree patch, assertion-guarded)
- `tinyasr-work/libtinyasr.so` (6,872,984 B, SHA-256 `fcfeaca1…f8333f`)
- `tinyasr-work/soutak-kefaya-1.0.12-tinyasr.apk` (shipped file)
- `tinyasr-work/host-test/` — host JNI .so + engine test (17/17) +
  adapter batch + adapted dispatch output
- `tinyasr-work/REPORT-TRIAL-BUILD.md` — this file
- `tinyasr-work/verifier-trial-{ousha,wholedex}.txt`, closure run (in-line §8.2)

Modified: none in the original trees. **tree-1.0.11, tree-1.0.12, the
1.0.12 APK/tag/release, the signing keystore, and the v1.0.11 tag were not
touched.** Fresh clone at `tinyasr-work/sk-clone/` (tag v1.0.11); branch
`tinyasr-integration` pushed from it.

## 18. NEXT STEPS

1. His field test (§13) — the only remaining gate. If it passes, the
   license decision (§15) is the next thing he must make before any
   public distribution.
2. If the field test shows early-fire lateness, the first knob is the
   StreamAligner pending-hold / early-fire thresholds (tuned on sherpa
   timing), not the engine.
3. If the field test shows a systematic ar-EG weakness on some command
   family, the fallback already covers it at flush time; a live-path
   change would need his word (one live session is the design).
4. Do NOT build a 1.0.13 from this trial without his word — the trial is
   a separate line; 1.0.12 stays the field-test version.
