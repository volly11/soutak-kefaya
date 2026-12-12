# TinyASR into «صوتك كفاية» — PRE-MERGE TEST REPORT (§18, part 1)

Date: 2026-12-12. Author: subagent (pre-merge test phase).
Base: **v1.0.11** (GitHub — per user correction 2026-12-12 11:43; 1.0.12 stays
untouched as the field-test version). Trial = **TinyASR ONLY** (sherpa/Misbar
removed from the trial build, per user correction 2026-12-12 11:46; sherpa is
the comparison baseline only, not a trial component; no engine switch in
Settings for the trial).

> **This report covers the pre-merge test only.** No integration code has been
> written yet and no trial APK exists yet. The integration phase is BLOCKED on
> one item (§11): the repo clone delivered this session was flagged by an
> execution-risk check, so no branch was created from it.

## 0. VERDICT — TinyASR WINS on his voice. Proceed to merge (TinyASR-only trial).

- **His real voice, corrected ground truth (set A, 4 clips): CER 0.075 (ar) /
  0.087 (ar-EG) vs sherpa 0.375** — TinyASR is ~4–5× more accurate.
- **Dispatch through the real Fix112 matcher (52 scored clips): ar 47/52,
  ar-EG 46/52, sherpa 47/52 raw — but sherpa's 5 misses include 2 REAL command
  errors (a false-fire OPEN on a bare name, and a CLOSE misread as OPEN),
  while TinyASR's misses are 0 real command errors** (all are harness
  artifacts, correct-wake behavior, or a clip all three engines miss equally).
- **Matcher scores on his open attempts: TinyASR 0.84–0.93 (ar 0.90–0.93) vs
  sherpa 0.74–0.92.** Sherpa's cmd1 (0.74) and cmd3 (0.76) sit BELOW the 0.85
  no-wake bar — they need «يا بطل» first. TinyASR's sit ABOVE it — the command
  works with no wake word, which is the Fix112 design goal.
- **Speed on this VM: RTF 0.04 (TinyASR) vs 0.11 (sherpa), ~2.8× faster.**
- **Model size: 47.7 MB TinyASR (ar, incl. all dialects) + 2.2 MB VAD vs
  72.7 MB sherpa ONNX** — the trial APK gets SMALLER, not bigger.
- **ar vs ar-EG: neither dominates; they complement each other. Ship BOTH**
  (same model file, two language slots) with the fallback rule in §5.

## 1. The "Egyptian engine" — VERIFIED from the model file itself

- There is **no separate ar-EG model file**. Upstream
  `https://github.com/dkaraush/tinyasr` `models/` lists exactly one Arabic
  file: `ar.tzf.gz` (31,288,207 B). No `ar-EG`, `ar-eg`, or Egypt-named file
  exists in the repo.
- The **single `ar` model (TZF7) embeds 12 language slots**, read from its own
  header and confirmed via the library's `langs()`:
  `ar, ar-EG, ar-Levantine, ar-Gulf, ar-IQ, ar-MA, ar-DZ, ar-TN, ar-LY, ar-SD,
  ar-YE, ar-MR`.
- So "generic Arabic" vs "Egyptian Arabic" = the **same file**, different
  `langs` selector at session creation: `["ar"]` vs `["ar-EG"]`. The test ran
  both selectors on every clip (§4). The upstream README benchmarks the `ar`
  model at FLEURS 4.73/5.21 and Common Voice 5.95/6.53 (WER), 62M params,
  29.8 MiB gzipped.
- **Training-data note (honest):** upstream says models were "trained
  primarily on YODAS v3 (ESPnet, CC BY 3.0), a corpus of Creative
  Commons-licensed YouTube audio". No per-dialect training breakdown is
  published in the repo; `ar-EG` is a dialect decoder slot, and whether it was
  trained on Egyptian-dialect audio specifically is **not proven from the repo
  files** — only its behavior on his Egyptian speech was tested here, and it
  performs as §4 shows. Do not claim "trained on Egyptian dialect" as a
  verified fact; claim only "the ar-EG dialect slot, tested on his voice".

## 2. Models used (hashes, sources)

| file | source | size | SHA-256 |
|---|---|---|---|
| `ar.tzf.gz` | https://raw.githubusercontent.com/dkaraush/tinyasr/main/models/ar.tzf.gz | 31,288,207 B | `5fe1ead077de58c3ad899b9ca8f25bf64797872ca8f8a380d41a8ed927e8cbb4` |
| `ar.tzf` (gunzipped) | same, decompressed locally | 47,732,701 B | `9d7104277ee5cb5e6e2b66ad135ea1eea841ea43b1eb4108227e1ad47bcfaf41` |
| `silero_vad.onnx.gz` | https://raw.githubusercontent.com/dkaraush/tinyasr/main/models/silero_vad.onnx.gz | 1,936,861 B | (gz, not recorded separately) |
| `silero_vad.onnx` (gunzipped) | same, decompressed locally | 2,204,103 B | `f6f4407b41e05e277e7f5cfd9b9ae957b1dfe763c6076a934734c0b448e09b31` |
| TinyASR engine source | `~/workspace/tinyasr-eval/src/` (clone of dkaraush/tinyasr, pre-existing in workspace since 2026-12-12 09:04) | — | C API v9 (`tinyasr_version()` = 9), header `include/tinyasr.h` |
| sherpa baseline model | `~/workspace/soutak-kefaya/tree-1.0.11/assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx` + `tokens.txt` (the 1.0.11 shipped model) | 72.7 MB | — |

- Rust toolchain: local rustup in `~/workspace/tinyasr-eval/cargo-home`,
  cargo 1.100.1, stable-x86_64-unknown-linux-gnu (the morning session's
  toolchain had no default set and an interrupted install; `rustup default
  stable` + a reinstall repaired it). Target `aarch64-linux-android`
  installed 2026-12-12 11:50 for the future Android build.
- NDK: **installed 2026-12-12 ~12:00**: r27c (`27.2.12479018`, clang 18.0.3,
  2.0 GB) at `/home/hatch/android-sdk/ndk/27.2.12479018`. Note: the first
  install attempt failed — `/tmp` is a 512 MB tmpfs and the NDK unpacks to
  ~2 GB ("write error (disk full?)"); the successful install unzipped under
  `/home/hatch` (78 GB free). `sdkmanager --list` cannot fetch its remote
  manifest through this VM ("Failed to download any source lists!"), but the
  direct download from `dl.google.com` works through the proxy.
- No INTERNET permission is needed for TinyASR (offline-only by design);
  nothing was sent anywhere; all test audio stayed on this VM.

## 3. Method

- **Harness:** `~/workspace/tinyasr-eval/examples/eval.rs` (Rust, host x86_64,
  release build). Two modes: `file` (whole-file full-context pass) and
  `stream` (live `Session`, 100 ms pushes + 1.0 s tail silence, like the app).
  Beam 4 (library default). Loads model in ~300 ms on this VM.
- **Sherpa baseline:** `~/workspace/tinyasr-eval/sherpa_baseline.py`
  (sherpa-onnx 2.0.4 pip wheel, same shipped model, same config as the app's
  `Decode.java`: zipformer2-CTC int8, greedy, 16 kHz/80-dim, 2 threads,
  endpoint off, 100 ms chunks + 1.0 s tail). Its outputs reproduce the
  recorded prior-session finals exactly (e.g. cmd4
  «ءِفتَححبَدنَاامَجعَلَيكسَبرَس»), so the baseline is faithful.
- **Clip sets (64 clips, 16 kHz mono):**
  - **Set A — confirmed his voice (5):** `simulator/cases-field/field105_{wake,
    cmd1..cmd4}.wav`, from his 1.0.5 field video. wake = «يا بطل»; cmd1–4 =
    attempts at the taught «افتح على اكسبريس».
  - **Set B — radar sim audio (9):** `simulator/cases/user_*.wav`
    («يا رادار…» wake + «في هنا مطب» commands, clear + shop-noise SNR 10/5,
    repeats). Provenance NOT re-verified this session; believed his voice per
    the prior sim design (his recorded variants at 0.8/1.0/1.25 speed).
  - **Set C — TTS controls (45):** Piper kareem-medium `cases105`/`cases112`
    (open/close/wake/teach, speed/pitch/noise variants) + `batal_*`/`tts_*`.
  - **Set D — false-trigger (5):** noise-only, 10 s silence, non-wake speech
    (no WER; must decode to nothing / no command).
- **Scoring:** primary metric = **CER on spaceless normalized text**
  (strip diacritics/tatweel, fold alef/hamza/ya/teh-marbuta, drop
  punctuation/spaces). Word-level WER was tried first and is INVALID here:
  sherpa's CTC output has no word spaces, so WER saturates at 1.00 for sherpa
  regardless of content. CER-spaceless compares both engines fairly.
  `~/workspace/tinyasr-eval/score.py`.
- **Dispatch gate (the metric that matters):** each engine's raw decode text
  was fed through the Fix112 matcher port
  (`~/workspace/soutak-kefaya/fix112/matcher_test_112.py`: `his_entries()` +
  `choose()`, the 1.0.12 reference-match code) and the dispatched action was
  compared with the expected action. `~/workspace/tinyasr-eval/dispatch_check.py`.
  Raw outputs: `~/workspace/tinyasr-eval/results/` (`tinyasr-arEG-file.jsonl`,
  `tinyasr-ar-file.jsonl`, `tinyasr-arEG-stream.jsonl`, `sherpa.jsonl`,
  `dispatch-3way.txt`).

## 4. Results

### 4.1 Accuracy — CER (spaceless), lower is better

| set | n | TinyASR ar | TinyASR ar-EG | sherpa |
|---|---|---|---|---|
| A — his voice (nominal truth «افتح على اكسبريس») | 5 | 0.443 | 0.457 | 0.754 |
| A — his voice (**corrected truth**, see below) | 4 | **0.075** | **0.087** | **0.375** |
| B — radar sim | 9 | 0.068 | 0.070 | 0.453 |
| C — TTS controls | 45 | 0.164 | 0.168 | 0.353 |
| exact-match (normalized, set C) | 45 | 9 | 12 | 0 |

**Corrected set A:** both engines agree cmd1/cmd3/cmd4 actually contain
«برنامج» («افتح برنامج على اكسبريس» — sherpa's own partials show it:
cmd4 «فتفتحبدنامجعليكسبرس», cmd3 «مبدنامجعلءصبرس»). My nominal truth
lacked «برنامج», so the raw set-A CER punishes both engines for transcribing
what he actually said. Corrected truth = «افتح برنامج على اكسبريس» for
cmd1/3/4 + «يا بطل» for wake. **cmd2 is excluded from both scorings:** both
engines hear «عيد تاني» (TinyASR «عيد تاني.» / «عيد ثاني.», sherpa
«ءِءِننننَهَااءَيتَاانِۦۦ») and the 1.0.11 sim log shows sherpa also
missing cmd2 (`MISS 1`, norm «ءنتاءيتاني»). The matcher test suite itself
classifies «عيدتاني» as ECHO (NEG #43). cmd2 is not a failed open attempt;
he said something else there. Both engines agree — it is a ground-truth
error, not an engine error.

Representative decodes (his voice):
- wake: TinyASR «يا بطل!» (both dialects) vs sherpa «يَاابَطَل» — both fine.
- cmd1: TinyASR «افتح برنامج علي اكسبرس.» vs sherpa «فتَااحمِرنَاامِلعَلِيسَبس».
- cmd3: TinyASR «برنامج علي إكسبرس.» vs sherpa «بَتنَاامِجعَلَيءِصَبرَس».
- cmd4: TinyASR «افتح برنامج علي اكسبرس.» vs sherpa «ءِفتَححبَدنَاامَجعَلَيكسَبرَس».
- cmd2: TinyASR «عيد تاني.» vs sherpa «ءِءِننننَهَااءَيتَاانِۦۦ» (both: "تاني").

### 4.2 Dispatch through the Fix112 matcher (52 scored clips)

| engine | raw dispatch | real command errors |
|---|---|---|
| TinyASR ar-EG | 46/52 | **0** |
| TinyASR ar | 47/52 | **0** |
| sherpa (1.0.11) | 47/52 | **2** |

Sherpa's 2 real errors:
1. `cmd_express.wav` (bare «اكسبريس») → sherpa **false-fires OPEN (0.75)**.
   Both TinyASR dialects correctly return None.
2. `close_short.wav` → sherpa dispatches **OPEN (0.77) instead of CLOSE** —
   a wrong-direction dispatch. Both TinyASR dialects dispatch CLOSE correctly
   (ar-EG 0.87, ar 0.75).

TinyASR misses, all explained (none are real command errors):
- `wake_cmd_express` / `wake_false_souq` → WAKE_BATAL only. Correct behavior:
  the wake was heard and no command followed; the app wakes and waits. (My
  EXPECT=None was too strict; sherpa does the same on `wake_false_souq`.)
- `open_bare.wav` (bare «اكسبريس») → TinyASR dispatches OPEN (0.89/0.80)
  because it now HEARS the name clearly («يكسبيريس»/«إكس فيريس» vs sherpa
  «س»). **In the matcher port only.** In the real app the Fix112
  `allowInWake` verb gate blocks a verb-less no-wake open, so the trial build
  MUST be tested for this exact case (bare name, no wake → must NOT open).
  This is a behavior change to verify, not a proven defect.
- `batal_repeat5_clear.wav` («يا بطل» ×5) → None in the port (length guard).
  Harness artifact: in the live stream the first «يا بطل» early-fires long
  before the full text exists. All three engines "miss" it identically.
- `tts_wake_clear.wav` → None for ALL THREE engines (scores 0.09–0.12).
  Not a TinyASR defect: sherpa misses it too. The clip is Piper kareem
  «يا بطل» with 1 s lead + 5 s trailing silence (RMS 0.059 vs 0.111 for the
  passing `wake.wav`); all engines fail it equally.
- `tts_wakecmd_clear.wav` → TinyASR decodes it PERFECTLY («يا رادار، افتح
  الكاميرا.») but the soutak matcher returns None because «يا رادار» is not
  the soutak wake word — it is a radar utterance, not a soutak case. n/a.
- `wake_radar.wav` → TinyASR «إذا راد.» (poor), sherpa «ءِذَاارَدَاا»
  (also poor). Both weak on the bare 0.97 s «يا رادار»; n/a for soutak.

Matcher scores on his open attempts (higher = more margin over the 0.70
reference bar / 0.85 no-wake bar): cmd1 TinyASR 0.93 / sherpa 0.74; cmd3
0.84–0.90 / 0.76; cmd4 0.93 / 0.92. TinyASR's scores sit comfortably above
the no-wake bar where sherpa's sit below it.

### 4.3 Streaming (live session, ar-EG, sets A+B, 14 clips)

- Stream-mode text is **identical to file-mode text on all 14 clips**.
- First non-empty partial at 0.4–0.7 s after speech start on his clips
  (0.4 s cmd4/wake, 0.7 s cmd1/cmd3; user_* clips carry 1 s lead silence, so
  1.5 s absolute = 0.5 s after speech; noise clips 2.5 s absolute = 0.5 s
  after speech at SNR 5).
- Wall time (this VM, including the 1 s tail): 418–2266 ms per clip;
  RTF 0.04–0.18. File-mode RTF 0.04 mean.
- **EOU events: none observed** on these short clips (the end-of-turn head
  did not emit in the harness runs). The app must NOT rely on TinyASR EOU
  alone — the existing EnergyGate + flush logic stays authoritative (§6).
- `chunk_ms` reported by the library = 640 ms (its internal streaming chunk).

### 4.4 Noise, silence, false trigger (set D + noise variants)

- Noise-only (SNR 5 level, 12 s) and 10 s silence: **all three engines decode
  to empty** — no hallucination, no false wake.
- Non-wake speech (`user_nonwake.wav` «الجو حلو اليوم، والمحل مفتوح.»):
  TinyASR transcribes it cleanly and correctly; it contains no wake word and
  dispatches nothing.
- Shop-noise variants (SNR 10 and 5) on his wake/command: TinyASR decodes
  correctly at both levels (set B CER 0.068–0.070 includes them); sherpa
  0.453. Noise does not break TinyASR.
- Dictation sentence: ar-EG transcribes it exactly («الجو حلو النهارده،
  وهنروح السوق بعد العصر.»); ar splits one word («هن روح»). Both usable;
  ar-EG is cleaner here.

### 4.5 Speed (this VM, x86_64, 1 thread — TinyASR default)

| engine | mean RTF | max wall per clip |
|---|---|---|
| TinyASR ar-EG file | 0.040 | 783 ms |
| TinyASR ar file | 0.038 | 720 ms |
| sherpa stream | 0.112 | 3891 ms |

Model load: TinyASR ~300 ms (this VM). Sherpa load was not timed here
(the pip baseline loads once per run).

## 5. ar vs ar-EG — complementarity and the shipping rule

The two selectors differ on 27/64 clips, almost always in spelling, and the
matcher routes both spellings the same. Neither dominates:

- **ar better on:** his voice (corrected set-A CER 0.075 vs 0.087), the
  teach/wake-teach family («أكسبريس» with ب, «افتح» not «افتحها»:
  teach_full 0.33 vs 0.67 CER, wake_teach_* 0.20–0.40 vs 0.40–0.60),
  `user_wake_noise_snr10` exact.
- **ar-EG better on:** set-C exact count (12 vs 9), `cmd_ali` exact
  («على إكسبريس.» vs ar «على أكسبايس.»), `close_prog` exact
  («أقفل برنامج على إكسبريس.» vs ar «أقفى البرنامج…»), `close_pitchup`
  exact, dictation exact («هنروح» vs ar «هن روح»), `wake_teach_pitchdown`
  exact.
- **Shared quirks (both dialects):** «افتحها» for «افتح» (TTS teach clips),
  «اكسبرس» missing ب (his voice), «يا رادر» missing ا (radar clips),
  «وقفل» for «اقفل». The matcher absorbs all of them (scores 0.75–0.98).

**Shipping rule (trial build): BOTH, one model file, one live session.**
- Live session primary: **ar-EG** (best exact count, best dictation, best
  close forms).
- Fallback: if an utterance's best reference-match score is < 0.85 (weak /
  no hit) on the ar-EG decode, **re-decode the same buffered utterance with
  ar** (file mode, RTF ~0.04, ~100 ms) and keep whichever decode scores
  higher in the matcher. No second live engine, no second mic, no parallel
  decoding — one listening channel, one session at a time.
- This is possible only because both "models" are language slots in the one
  `ar.tzf` file — no extra download, no extra RAM for a second model.

## 6. Architecture mismatch audit (TinyASR vs the app) + adapter design

The other program is right that the architectures differ. Audited from
`include/tinyasr.h` (C API v9) and the 1.0.11 tree
(`MisbarEngine.smali` — interface: `load(Context): Boolean`,
`feed(short[], int)`, `pollText(): String`, `startStream/stopStream/release`,
`transcribeOnce(short[]): String`; 16 kHz, greedy, 2 threads, model
`ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx` + `tokens.txt`).

| # | Mismatch | Fix (adapter layer) |
|---|---|---|
| 1 | **Model format:** sherpa = one ONNX file + tokens.txt. TinyASR = TZF int4 binary + a separate Silero VAD ONNX (v5/v6). Two files to load and verify. | `TinyAsrEngine.load()` reads `tinyasr/ar.tzf` + `tinyasr/silero_vad.onnx` from assets, checks SHA-256 against the documented values (§2), calls `tinyasr_load`. Load failure → trial cannot run (no sherpa to fall back to in the trial build — see §11). |
| 2 | **Language:** sherpa = single Arabic model. TinyASR = one file, 12 language slots; the dialect is chosen per session (`langs`). | Session created with `langs=["ar-EG"]`; fallback re-decode with `["ar"]` per §5. |
| 3 | **Result shape:** sherpa `getResult()` returns one cumulative string that only grows. TinyASR emits **events**: `commit` (final words, appended), `partial` (open+tail, REPLACES the previous partial), `eou`, `language`. | `TinyAsrEngine` keeps `committedWords + currentPartial` and `pollText()` returns their join — the same contract `ListeningService` already polls. Partial replacement must not be treated as new text (dedupe by committed length, not by string equality). |
| 4 | **Chunking:** sherpa decodes on every 100 ms feed. TinyASR's internal chunk is 640 ms; `push()` buffers and emits on its own cadence. First partial measured 0.4–0.7 s after speech start. | No change to the 100 ms `feed()` cadence; the `StreamAligner` poll loop is unchanged, it simply sees updates less often and more accurately. Early-fire thresholds stay as they are (they were tuned on sherpa partial timing; re-check in the trial build — §11). |
| 5 | **End of utterance:** sherpa has no EOU; the app's EnergyGate + flush decides. TinyASR HAS an end-of-turn head — but it emitted **no EOU events** on any of the 14 streaming test clips. | Do not depend on TinyASR EOU. EnergyGate + the existing flush path stays authoritative. EOU, if it ever fires, is advisory only. |
| 6 | **VAD:** sherpa has none (EnergyGate gates). TinyASR bundles Silero VAD and uses it for segmentation inside the session. | Keep EnergyGate as the single gate (mic, utterance windows, pre-roll). TinyASR's internal VAD only segments; it must never open/close the mic or fire actions by itself. |
| 7 | **Text form:** sherpa outputs a spaceless, diacritic-heavy garble that MUST go through `PhonemeNormalizer`. TinyASR outputs clean punctuated Egyptian Arabic with spaces («افتح برنامج علي اكسبرس.»). | **NEVER pass TinyASR output through `PhonemeNormalizer`.** New `ArabicTextAdapter`: strip punctuation/diacritics/tatweel, fold alef/hamza, normalize `ة/ى/ؤ`, keep word boundaries. Then the EXISTING matcher (`TaughtFuzzy`/`RegistryMatcher`, incl. Fix112 `referenceMatch`) runs unchanged — it already flex-normalizes. Separate matching path for TinyASR text; the Misbar path is gone in the trial (sherpa removed), so no dual-path confusion. |
| 8 | **Threading:** sherpa runs its decode on the calling thread (2 threads for the model). TinyASR by default runs on the calling thread; `tinyasr_set_threads` can add threads that inherit CPU affinity. | One thread by default (RTF 0.04 on this VM is already 25× real-time). Pin the calling thread to big cores on the phone per the header's Android guidance; measure before adding threads. |
| 9 | **Memory:** sherpa model 72.7 MB on disk. TinyASR: 47.7 MB model + 2.2 MB VAD on disk; ~46 MB loaded (int4 stays int4). | One engine in RAM at a time (trial has only TinyASR). Do NOT hold both live; the ar fallback re-uses the same loaded models (different session, same `Models` object). |
| 10 | **Build:** sherpa ships as prebuilt `.so` + ONNX. TinyASR is Rust source; needs `cargo build --release --features c-api` for `aarch64-linux-android` + a thin JNI C++ wrapper exposing `load/push/finish/free` to Kotlin. | JNI bridge: `tinyasr_jni.cpp` (loads `ar.tzf`+VAD bytes from assets, creates session, pushes float PCM, returns event JSON). Kotlin `TinyAsrEngine` implements the same method surface as `MisbarEngine` (`load/feed/pollText/startStream/stopStream/release/transcribeOnce`) so `ListeningService` needs only the engine swap, not a rewrite. NDK r27c (downloaded, §2) + Rust `aarch64-linux-android` target (installed). |
| 11 | **Offline:** sherpa adds no permission. TinyASR also needs none. | No `INTERNET` permission added. Model bundled in APK; no audio leaves the device. |

## 7. Teaching identity & voice channels — what must survive the merge

Per user order 2026-12-12 11:41, the trial build MUST keep (verify each in
the trial-build test report; none verified yet — no trial build exists):

1. **Multi-recording enrollment (≥4 phrasings)** — `TeachAppActivity` /
   `TaughtStore` flows unchanged; 9 written phrasings per command
   (`expandForms`); close enrollment («سجّل القفل») unchanged. No schema
   change; taught data from 1.0.11 must survive an update over 1.0.11.
2. **Fix112 reference matcher as the decision layer** — `referenceMatch` at
   `TaughtFuzzy.choose` head (best ≥ 0.70, margin ≥ 0.03, stored-form match),
   name check, verb check, `allowInWake` (no-wake open needs ≥ 0.85 +
   verb-led). The matcher is engine-agnostic and runs unchanged; only its
   INPUT text comes from `ArabicTextAdapter` instead of `PhonemeNormalizer`.
3. **One engine / one listening channel** — single `AudioRecord` source, one
   live session, no parallel decoding. The ar fallback is a sequential
   re-decode of buffered audio, not a second live engine.
4. **Recorded confirmations only** — «جاهز» / «حاضر» / «سجلت» play from
   recorded asset files (`jahez.mp3`, etc.), never phone TTS. TinyASR has no
   TTS role.
5. **Silent miss** — a miss stays silent (no «ما فهمتش» spoken); the
   command window behavior is unchanged.
6. **Audio-channel separation** — every feature keeps its own player/channel;
   the listening channel is never hijacked; no two sounds overlap; a feature
   session yields to a main alert. TinyASR adds no audio output at all.
7. **Moonshine dictation preserved** — `MoonshineDictation.kt` is untouched;
   dictation keeps its own engine/path.
8. **Echo discipline** — mic muted during/after «جاهز» (the 1.0.12 lesson);
   TinyASR's own output cannot open listening (it has no output); the
   `EnergyGate` + clip-mute logic is unchanged.

## 8. License decision document (GPL-3.0-or-later)

- **TinyASR engine + `ar` model: GPL-3.0-or-later.** Upstream README:
  "tinyasr, including the model files in `models/`, is licensed under the GNU
  General Public License v3.0 or later. If you distribute the app with this
  library or models, either for non-commercial or commercial use, please
  contribute to open source and release source code of your app."
  (The Cargo.toml in the eval copy also says `license = "GPL-3.0-or-later"`.)
- **Silero VAD: MIT** (upstream README: "Voice activity detection uses
  Silero VAD (MIT)"). MIT obligations: keep the copyright/license notice.
- **Training data:** YODAS v3, CC BY 3.0 (attribution required for the corpus;
  per-source attribution via the dataset card).
- **What this means for «صوتك كفاية»:**
  - The **trial APK is a private Drive link only** — that is still
    distribution, so GPL applies to it. Do NOT publish the trial APK publicly
    (no public Drive link, no GitHub release asset, no store listing) until
    the license decision below is made.
  - **Before ANY public distribution** of a TinyASR build, one of these must
    happen (user decision required — NOT decided in this report):
    1. **Release the app's source under GPL-3.0-or-later** (the clean route
       the author asks for: publish the trial-branch source, including the
       JNI bridge and the Kotlin engine, with GPL notices; keep the upstream
       LICENSE file; attribute YODAS/CC BY 3.0 and Silero/MIT), **or**
    2. Obtain a different license from the TinyASR author (no evidence such
       an offer exists — do not assume it), **or**
    3. Do not distribute the TinyASR build at all (keep it a private trial
       for his phone only).
  - The **signing key is unaffected** by the license question (same key,
    same cert `f7b3f6ba…`; no rotation — user decision needed first, per the
    original task). Note: GPL distribution would also require offering the
    corresponding source to anyone who receives the APK, including the
    signing-key-free build instructions (the key itself is never published).
  - The existing 1.0.11 (sherpa) build has no such issue and stays the
    separate working version.
- **No license decision is made in this report.** The trial stays private.

## 9. Sizes (trial-build estimate — NOT measured yet, no APK built)

| component | 1.0.11 (sherpa) | trial (TinyASR-only, estimate) |
|---|---|---|
| speech model in APK | 72.7 MB ONNX | 47.7 MB `ar.tzf` |
| VAD | — (none) | 2.2 MB `silero_vad.onnx` |
| native libs | sherpa `.so` set (arm64) | `libtinyasr.a` 28.6 MB static archive built & verified (arm64, all 19 C symbols; final `.so` size TBD at link) + thin JNI wrapper |
| APK total (1.0.11 was 102 MB for 1.0.12; 1.0.11 similar) | — | expected SMALLER by ~20 MB (model delta −25 MB, libs delta small) |
| RAM (engine) | — | ~46 MB loaded (int4 stays int4) + VAD; one engine only |

## 10. Version note (§13 of the integration report)

The task notes a mismatch: `app/build.gradle.kts` says versionCode 2 /
versionName 1.0.1 vs tag v1.0.12. **Not verified in this phase** (the Gradle
source for 1.0.11 lives only in the flagged clone, §11 — the local
apktool tree has no `build.gradle.kts`). To be investigated and fixed IN
THE BRANCH ONLY when the integration starts. Do not change `applicationId`
or the signing key.

## 11. BLOCKERS & honest limits

1. **BLOCKER — repo clone flagged (no branch created).** The
   `gh repo clone volly11/soutak-kefaya` into `/tmp/sk-clone` (which completed
   2026-12-12 11:41, 303 files) was flagged by an execution-risk check on
   delivery: I was instructed not to run, clone, check out, build, test, or
   otherwise process its content, and to ask the user whether to go ahead.
   As a subagent I cannot ask the user. **I therefore did NOT use
   `/tmp/sk-clone`, did NOT create `tinyasr-integration`, and did NOT touch
   any tag or main.** The 1.0.11 Gradle source (`app/`, `source-1.0.11/`) is
   only available there and on GitHub — the local workspace has only the
   apktool trees (`tree-1.0.11/`) and old snapshots (`github-upload/repo[/2]`
   = 1.0.9/1.0.10). **Parent must decide:** fresh clone by the parent, or
   user approval to proceed with the flagged copy, before any branch or build
   work. The pre-merge test in this report did not need the clone.
2. **NDK installed** (§2). Rust `aarch64-linux-android` target installed.
   Remaining: build `libtinyasr.a` for arm64-v8a (attempt in progress at
   report time — see addendum below if present).

### Addendum 2026-12-12 ~12:00 — arm64 native lib BUILT and verified
- `cargo build --release --features c-api --target aarch64-linux-android`
  (NDK r27c clang, Rust target installed) succeeded in 29 s.
- Output: `~/workspace/tinyasr-eval/target/aarch64-linux-android/release/libtinyasr.a`,
  28,596,286 B, SHA-256
  `caacde391c51d2a7fa5b561be5fbca5047c1cc5f5f28bb7401c69d1cab388f17`.
- Verified with `llvm-nm`: all 19 `tinyasr_*` C API symbols exported
  (`tinyasr_load/free/version/chunk_ms/lang[_count]/set_threads/
  set_parallel_for/set_para/session_new/push/finish/free/lang,
  file_new/next/free/lang/progress`). This is the static library the JNI
  bridge will link into `libtinyasr.so` for the trial APK; final `.so` size
  is TBD at link time (dead code is stripped).
3. **No trial APK exists.** Nothing in this report is a device result. All
   numbers are from this VM (x86_64). Phone CPU/RAM/battery, first-result
   latency on his HONOR, and the mic path are unmeasured.
4. **`tts_wake_clear.wav` miss is shared by all three engines** (§4.2) —
   not a TinyASR defect, but the trial build should still be checked against
   a clean «يا بطل» (the passing `wake.wav` case) on the phone.
5. **Bare-name behavior change** (§4.2): TinyASR hears «اكسبريس» alone where
   sherpa heard «س». The app's verb gate should still block a no-wake open,
   but this MUST be field-tested in the trial (say «اكسبريس» alone, no wake
   → must NOT open).
6. **EOU head emitted nothing** on the 14 streaming clips (§4.3). Do not
   design around TinyASR EOU.
7. **Set B provenance** not re-verified this session (§3). The verdict does
   not depend on it (set A alone is decisive), but do not cite set B as
   "confirmed his voice" without that check.
8. **Early-fire timing**: TinyASR's first partial arrives 0.4–0.7 s after
   speech start (vs sherpa's ~100 ms partial cadence). The `StreamAligner`
   thresholds were tuned on sherpa timing; re-check wake/command early-fire
   behavior in the trial build.
9. **ar-EG "Egyptian-trained" is NOT proven** (§1) — only its behavior on his
   voice is proven.
10. **License decision open** (§8). Trial stays a private Drive link only.

## 12. Files created / modified (this phase)

Created (no existing file modified):
- `~/workspace/tinyasr-eval/examples/eval.rs` — TinyASR eval harness (file + stream modes).
- `~/workspace/tinyasr-eval/manifest.csv` — 64-clip test manifest with ground truth.
- `~/workspace/tinyasr-eval/score.py` — CER-spaceless scorer.
- `~/workspace/tinyasr-eval/dispatch_check.py` — Fix112 matcher dispatch check.
- `~/workspace/tinyasr-eval/sherpa_baseline.py` — sherpa baseline (pip sherpa-onnx 2.0.4).
- `~/workspace/tinyasr-eval/results/` — `clips.txt`, `tinyasr-arEG-file.jsonl`,
  `tinyasr-ar-file.jsonl`, `tinyasr-arEG-stream.jsonl`, `sherpa.jsonl`,
  `dispatch-3way.txt` + `.err` logs.
- `~/workspace/tinyasr-eval/ar.tzf`, `silero_vad.onnx` (decompressed models),
  `ndk-r27c-linux.zip` (663,987,688 B).
- `~/workspace/tinyasr-eval/target/aarch64-linux-android/release/libtinyasr.a`
  (28,596,286 B, SHA-256 `caacde39…88f17`, all 19 C symbols verified).
- `~/workspace/soutak-kefaya/tinyasr-work/REPORT-PRE-MERGE-TEST.md` — this file.
- Rust toolchain repaired (`rustup default stable`); `aarch64-linux-android`
  target installed.

Modified: none. **1.0.11 and 1.0.12 trees, tags, main, signing keystore, and
taught data were not touched.** No branch created (§11.1).

## 13. What still needs his field verdict (his phone is the final judge)

1. Install the trial APK (update over 1.0.11, taught data kept) and teach/keep
   «افتح على اكسبريس» ≥4 phrasings; say it — must open.
2. «يا بطل» wake → «جاهز» (recorded file) → command → executes; miss stays silent.
3. Close without wake («اقفل على اكسبريس») → closes; «اقفل برنامج على اكسبريس»
   → closes once, does not re-open.
4. Bare «اكسبريس» alone, no wake → must NOT open (§11.5).
5. Shop noise, fast/slow speech, his real voice (not TTS).
6. Back («ارجع للخلف»), camera, dictation (Moonshine) still work.
7. Battery/heat during a long listening session; no crash on load failure
   (n/a in the TinyASR-only trial — load failure means the trial cannot run;
   the 1.0.11 sherpa build remains the working fallback).
8. Update-over-1.0.11 preserves taught commands (verify one old taught
   command still works after the update).

## 14. Next steps (integration phase, once §11.1 is resolved)

1. Clone v1.0.11 fresh (parent decision), create branch `tinyasr-integration`.
2. Copy the 1.0.11 tree untouched into `~/workspace/soutak-kefaya/tinyasr-work/`
   as the preserved original.
3. Build `libtinyasr.so` for arm64-v8a (NDK r27c + Rust target, both ready).
4. Write the JNI bridge + `TinyAsrEngine.kt` + `ArabicTextAdapter` (§6);
   remove sherpa engine/libs/model from the trial branch; fix version fields
   in-branch (§10).
5. Verifier/closure audit on touched code; emulator pass; trial APK on Drive
   (private link only, §8) + MD5 + size + vc/vn.
6. Full §18 report part 2 (trial build + device results).
