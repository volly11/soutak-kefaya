# «صوتك كفاية» 1.0.9 — Ship-gate plan (test harness inventory + exact commands)

Date: 2026-12-11. No build/upload/user contact. Sources:
`DIAGNOSIS-1.0.8-resume.md`, `resume108/TEST-matcher.md`, `resume108/SIM-clips.md`.
Everything below marked **verified** was actually run in this session against the
1.0.8 artifacts; 1.0.9 numbers must be produced by re-running the same commands
after re-porting (see §0 — this is the single most important caveat).

## 0. Critical caveat: every harness currently ports 1.0.8 logic, not 1.0.9

- `resume108/matcher_test.py` is a Python port of the **1.0.8** matcher. It reads
  the PHRASES table at import time from `/tmp/jadx108/sources/com/ousha/voiceaccess/fix/TaughtFuzzy.java`
  (ephemeral — will vanish on VM restart) and the registry from the hard-coded
  `tree-1.0.8/assets/registry.json`. For 1.0.9: re-jadx the 1.0.9 dex, point both
  paths at the 1.0.9 tree, and re-port any changed logic (early-fire margin,
  built-in guards, cumulative-text fix) — otherwise the gate tests the old code.
- `resume108/simwork/src108/` is a JVM port of shipped 1.0.8 logic
  (FlexMatch, TaughtFuzzy, StreamAligner, EchoGuard, MisbarEngine,
  RegistryMatcher, PhonemeNormalizer + Android stubs), prebuilt in
  `resume108/simwork/classes108/`. Same rule: re-port from 1.0.9, recompile,
  then run. Reconstructions in the port are documented in `SIM-clips.md` §1.
- `simulator/src/sim/Simulator{3,4,5,Connect}.java` port even older logic
  (1.0.3/1.0.4/1.0.5). They are behavior-regression references only; they do
  **not** test 1.0.9 code unless their logic is updated. Do not present their
  PASS as a 1.0.9 gate.
- Taught-store assumption differs between harnesses and changes verdicts:
  `matcher_test.py his_entries()` = wake entry + «افتح على اكسبريس» →
  `com.ali.aliexpresshd` with 4 stored forms
  `[افتحعلىاكسبريس, علىاكسبريس, ءفتحعلاكسبريس, علاكسبريس]`;
  `Sim108`/`Bench` old-label variant = label-only stored form.
  His real 1.0.8 store is unknown (he re-taught ×3). Every gate run must state
  which assumption it used. Sensitivity (Bench): retaught forms flip cmd4 to
  taught-exact; label-only leaves all 4 cmd clips undispatched.

## 1. Inventory (verified runnable where marked)

### 1.1 `resume108/matcher_test.py` (646 lines) — **verified, all 3 modes run**
Ports: `FlexMatch` (normalize, confusion-weighted local alignment,
distinctive-tail 0.55/0.45 + tail<0.6 cap 0.5, wake/number scoring,
neighbours/expectedVariants/countExpected), `TaughtFuzzy` (echo/wake/open
stripping, close/open verb detection, scoreEntry, scoreDerivedClose,
scorePhrases, choose() ordering + thresholds taught 0.62 / action+call 0.76 /
phrase 0.78+cov0.7 / wake 0.75 / number 0.85+margin, ambiguity margin,
phrase-beats-taught +0.05, hangup-prefix, bare-للخمس), `RegistryMatcher`
exact-substring scan (learned first, length-desc, blanking, then registry),
`PhonemeNormalizer`, `StreamAligner` early-fire rules. Deviations:
choose() long-embed/wake-suffix guards approximated; no audio/decoder —
decodings are text inputs. Modes: `field` (14), `neg` (44), `prefix`
(incremental prefixes of open/close/back field decodings with early-fire),
`count` (expected-forms census), optional 2nd arg `back` (adds taught
ACTION:BACK entry). No assertions/exit-code gate — output must be diffed
against expectations by the runner (see §3.2/§3.3 pass criteria).

Run (from `~/workspace/soutak-kefaya`):
```bash
python3 resume108/matcher_test.py field    # verified: 14/14 correct, ~22 s
python3 resume108/matcher_test.py neg      # verified: baseline §3.3, ~66 s
python3 resume108/matcher_test.py prefix   # verified: 10 early-fires, all correct, ~57 s
python3 resume108/matcher_test.py count    # census only, not a gate
```
Python per-choose ms printed by `field` mode (0.5–4.6 s) is port overhead —
**never** use it as the latency gate (§3.5).

### 1.2 His clips + simulator
- `simulator/cases-field/` — his actual voice, 16 kHz mono, from the 1.0.5
  field video: `field105_wake.wav` («يا بطل», 1.30 s), `field105_cmd1..4.wav`
  (4 attempts at taught «افتح على اكسبريس», 2.30/2.70/1.80/2.80 s). Verified
  present, 16 kHz mono.
- `resume108/simwork/cases/` — 35 wavs: the 5 raw clips + 30 variants from
  `make_variants.py` (clean 0.3 s pad; echo = shipped jahez clip gain 0.5 +
  0.2 s gap; echooverlap = cmd starts 0.3 s into jahez; pink-noise beds
  SNR +10/+5/0 dB — generated, no shop-noise asset exists).
- Model: `tree-1.0.8/assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx`
  (70 MB) + `tokens.txt`; registry `tree-1.0.8/assets/registry.json`
  (20 commands / 47 forms). For 1.0.9 use the 1.0.9 tree's assets.
- `resume108/simwork/Sim108.java` (313 lines): full session replication —
  100 ms chunks, high-pass, EnergyGate + 600 ms pre-roll, StreamAligner
  early-fire, 700 ms-silence flush via transcribeOnce, handleRecognized
  (dedupe 2 s, miss-1 silent / miss-2 «ما فهمتش»→WAKE), EchoGuard clip mute
  (clip dur + 300 ms, frames dropped, stream reset on unmute), COMMAND
  eid_tani 6 s / timeout 10 s, virtual clock. Hard-coded 34 cases:
  6 sessions (wake+cmd1–4 gap 1.5 s, cmd4 gap 0.3/0.8 s), 24 cmd variants in
  COMMAND (clean/echo/echooverlap/pink10/pink5/pink0 × cmd1–4), 4 wake
  variants. Prints per-partial `matchMs=`/`forms=` and dispatch/miss lines.
  Log of the 1.0.8 run: `resume108/simwork/sim108.log`. **Not re-run in this
  session** (34 cases, model decode); command in §3.1. Note: app clip audio
  is not injected unless the case wav contains it (echo variants do).
- `resume108/simwork/Decode.java` (69 lines): raw streaming partials at
  100 ms cadence, shipped recognizer config, per-chunk decode ms.
  **Verified** after compiling (no prebuilt Decode.class):
  wake → «يَاابَطَل» final; cmd4 → «ءِفتَححبَدنَاامَجعَلَيكسَبرَس»;
  decode 6–10 ms/chunk avg on this VM.
- `resume108/simwork/Bench.java` (78 lines): text-level sensitivity
  (4 taught-store variants × 12 finals) + latency bench vs taught-entry
  count (1/10/30/60, 8 partials × 20 reps, warm). **Verified re-run**:
  taught=1 avg 9.42 ms / 639 forms; 10 → 44.32 ms / 4,343;
  30 → 133.70 ms / 12,904; 60 → 275.28 ms / 25,854 (≈87 s total, mostly
  the 30/60 rows). Needs `-Dfile.encoding=UTF-8` or Arabic prints as `?`.

Environment for all JVM runs (java is NOT on PATH):
```bash
export PATH=/home/hatch/jdk17/bin:$PATH
SHERPA_JAR=$HOME/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-jvm-2.0.4.jar
SHERPA_LIB=$HOME/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-v2.0.4-linux-x64-jni/lib
MODEL=tree-1.0.8/assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx   # → 1.0.9 tree
TOKENS=tree-1.0.8/assets/ousha_sherpa/tokens.txt
REGISTRY=tree-1.0.8/assets/registry.json
```
Recompile after re-porting 1.0.9 logic into `simwork/src109/` (example):
```bash
mkdir -p /tmp/sim109-classes
javac -encoding UTF-8 -cp "$SHERPA_JAR" -d /tmp/sim109-classes \
  $(find resume108/simwork/src108 -name '*.java') \
  resume108/simwork/Sim108.java resume108/simwork/Bench.java resume108/simwork/Decode.java
```

### 1.3 Echo / connect / dictation regression harnesses (older logic — reference)
- Echo: `simulator/src/sim/Simulator4.java` + `simulator/cases104/`
  (17 wavs + `clips/` 6 shipped clips as wav): polite_wait, immediate,
  immediate_after, split_0.9, echo_only (gains 0.25/0.5/1.0), echo_leak,
  baked-echo variants, miss_then_retry, two_misses_then_cmd, onebreath,
  polite_noise_snr10/5, nonwake, noise_only, dictation, wake_timeout_rewake,
  connect_mic/panel/no-mic. SHIPPED_103 vs INTENDED_104 behaviors, 30
  assertions. Last log `simulator/logs/simulator4-regression-1.0.5.log`:
  ASSERT pass=30 fail=0. Cases built by `simulator/make_1_0_4_cases.py`.
- Connect: `simulator/src/sim/SimulatorConnect.java` + `simulator/cases/`
  (62 wavs): lifecycle state machine (modelled, not Android) + real
  gate/decode/matcher; cases A–G incl. E_dictation, no-mic refusal,
  foreground-refused. Last log `logs/connect-regression-1.0.5.log`:
  PASS=7 FAIL=1 — the FAIL is B SNR+5 seed 75, a known marginal-noise wake
  garble (ءذابطن), canary, not a regression to "fix" silently.
  Optional `seeds` arg = SNR+5 seed sweep 55/65/85 (PASS 3/3).
- Dictation: Simulator4 `dictation` case (`cases104/dictation.wav`, asserts
  decoded text contains بكره), SimulatorConnect E_dictation,
  Simulator5 `dictation.wav` NOT_TAUGHT check (`cases105/`, Piper TTS cases
  from `make_1_0_5_cases.py`), plus `cases/tts_dictation_*.wav`,
  `user_dictation_wakecmd.wav`. Simulator5 (`classes-105/`, taught-command
  audio + text probes + rank/bg checks): last log
  `logs/simulator5-1.0.5.log`: pass=55 fail=0.
- Run shape (all): `java -Dfile.encoding=UTF-8 -Djava.library.path=$SHERPA_LIB
  -cp simulator/classes-104:$SHERPA_JAR sim.Simulator4 $MODEL $TOKENS simulator/cases104`
  (Simulator5: `classes-105` + `cases105`; Connect: `classes-connect` +
  `cases` [+ `seeds`]). **Not re-run in this session**; and per §0 these test
  old logic — for 1.0.9 the echo/dictation behaviors must be re-asserted
  inside the re-ported Sim108 (echo/echooverlap variants + echo-only
  جاهز/عيدتاني negatives) or the harnesses updated. Connect lifecycle is
  modelled state, never proof the APK implements it.

### 1.4 `verifier/dexverify.py` (1,264 lines) — **verified**
Register type-flow verifier simulation; exit 0 PASS / 1 FAIL / 2 usage-IO.
Input: `.apk`, `.dex`, smali tree dir, or single `.smali`. Default scope
`Lcom/ousha/`; `--prefix ''` = whole dex; `--method SUBSTR`, `--report FILE`,
`--quiet-pass`. Pure Python stdlib. Gate rule (README): no build ships
unless exit 0 on the final APK, ideally also on the tree before building.
1.0.8 baseline (verified this session):
- APK default scope: **1984 PASS, 0 FAIL**, 36,650 insns, exit 0 (~1 s)
- APK whole dex: **32,328 PASS, 0 FAIL**, 408,730 insns, exit 0 (~8 s)
- `tree-1.0.8/smali` default scope: identical to APK (1984/0)

### 1.5 `audit.py` closure (30 lines) — **verified, ×2 identical**
Imports `closure_audit.audit` from `~/workspace/radarbot-work/v2473/`
(external dependency — if that tree moves, audit.py breaks). Takes one APK
path; prints dex list, defined/referenced, unresolved non-framework,
duplicates, defpackage descriptors, app-defined classes. No exit-code gate;
numbers must be compared to baseline. 1.0.8 baseline (verified, two runs
byte-identical; MD5 `cdf49cdd409e74d907e772d9578d80bd`):
- `dexes=1 ['classes.dex']`, `defined=4790 referenced=5751`
- `unresolved_nonframework=3` (all `Lorg/xmlpull/v1/*` — framework-provided)
- `duplicates=0`, `defpackage_descriptors=0`
- `app_defined_classes=415` (of which 394 `Lcom/ousha/*`; rest
  `Landroid/support/v4/*` etc. counted as "app" by its LIB filter)

## 2. The explicit test lists

### 2.1 The 14 field decodings (`matcher_test.py FIELD`, verified 14/14 in 1.0.8)
| # | group | decoding | expected dispatch | 1.0.8 score |
|---|---|---|---|---|
| 1 | wake | ياابطل | WAKE_BATAL (built-in) | 1.000 |
| 2 | wake | ياابطر | WAKE_BATAL (built-in) | 1.000 |
| 3 | wake | تبااطل | WAKE_BATAL (wake-flex) | 0.906 |
| 4 | wake | يلياابطلاا | WAKE_BATAL (built-in) | 1.000 |
| 5 | open | ءفتحعليكسبس | افتح على اكسبريس (taught) | 0.797 |
| 6 | open | شااهزءفتااحعليءكتبرس | افتح على اكسبريس (taught) | 0.803 |
| 7 | open | عفتحعليكسبسرس | افتح على اكسبريس (taught) | 0.764 |
| 8 | open | فتحبتمجدعليسبرس | افتح على اكسبريس (taught) | 0.860 |
| 9 | open | ترنامجلسبرس | افتح على اكسبريس (taught) | 0.811 |
| 10 | close | تجااهزقفلعليكبرس | CLOSE:com.ali.aliexpresshd | **0.711** (early-fire margin 0.011 over 0.70) |
| 11 | close | تغلقعليءكسبرس | CLOSE:com.ali.aliexpresshd | 0.874 |
| 12 | close | جااهزفلعليءكسبرس | CLOSE:com.ali.aliexpresshd | 0.872 |
| 13 | back | ءرجعللخمس | ACTION:BACK (phrase) | 0.950 |
| 14 | back | ءرجعللخمف | ACTION:BACK (phrase) | 0.950 |

Prefix mode (verified): no wrong early-fire; early-fire at/near full text,
except back fires correctly at ءرجع (0.833). Wrong intermediate dispatches
(NUM_9 via كس, OPEN_CAMERA via كبر) are saved only by matched-form length <4.

### 2.2 The 44 negatives (`matcher_test.py NEG`, verified baseline)
Expected `None` = must not dispatch. `?` = ambiguous by design (see notes).
1.0.8 actual false dispatches are **bold**.

| # | input | expected | 1.0.8 actual |
|---|---|---|---|
| 1 | على البيت | None | None (taught 0.463) |
| 2 | افتح على السوق | None | None (0.500) |
| 3 | على السوق | None | None (0.409) |
| 4 | افتح الكاميرا | OPEN_CAMERA | OPEN_CAMERA ✓ |
| 5 | اقفل الكاميرا | CLOSE? | **OPEN_CAMERA ✗** (form كامير, no close-verb guard) |
| 6 | خمسة | NUM_5? | NUM_5 ✓ |
| 7 | ارجع | BACK | ACTION:BACK ✓ |
| 8 | اطلع لفوق | SCROLL_UP | ACTION:SCROLL_UP ✓ |
| 9 | انزل لتحت | SCROLL_DOWN | ACTION:SCROLL_DOWN ✓ |
| 10 | ءفتحعليبيت | None | None (0.500) |
| 11 | فتحعلسوء | None | None |
| 12 | عليسوء | None | None |
| 13 | حطعلتربيزه | None | None |
| 14 | هاتخمسهكيلوسكر | None | **NUM_5 ✗** (مست inside خمسة) |
| 15 | ءفلعلباب | None | None |
| 16 | اقفلالباب | CLOSE_FG? | None (close 0.407) |
| 17 | ءقفلنور | None | None |
| 18 | ارجعللبيت | None | None |
| 19 | ءرجعللمحل | None | None |
| 20 | طلعلفوق | None | **ACTION:SCROLL_UP ✗?** (0.950 — arguably an intended command) |
| 21 | نزملتحت | None | **ACTION:SCROLL_DOWN ✗?** (0.871 — same) |
| 22 | عاوزخمسهجنيه | None | **NUM_5 ✗** |
| 23 | بكامالكيلو | None | None |
| 24 | السعرغالي | None | None |
| 25 | حطفيالكيس | None | None |
| 26 | شيلمنعليالرف | None | None |
| 27 | ءفتحالباب | None | None |
| 28 | فتحتشباك | None | None |
| 29 | ءغلءالباب | None | None |
| 30 | تعاليهناياابني | None | None |
| 31 | روحعليالمدرسه | None | **NUM_6 ✗** (ست inside مدرست) |
| 32 | جيبعلبهمنالمخزن | None | None |
| 33 | حاسبعليالزبون | None | None |
| 34 | اقفلالمحل | CLOSE_FG? | None (0.254) |
| 35 | ءفتحالمحل | None | None |
| 36 | نزلالبضاعه | None | None |
| 37 | طلعاكياسلفوق | None | None |
| 38 | رجعالفلوس | None | None |
| 39 | خمسهوعشرين | None | **NUM_20 ✗** (شرين substring) |
| 40 | علياكسبريس | OPEN? | taught open 1.000 (by design: bare name opens) |
| 41 | اكسبريس | OPEN? | taught open 0.901 (by design) |
| 42 | جاهز | ECHO | None ✓ (echo-only) |
| 43 | عيدتاني | ECHO | None ✓ (echo-only) |
| 44 | يابطلافتحعلياكسبريس | OPEN | taught open 1.000 ✓ (one-breath) |

Baseline summary: taught channel never false-fires (best ≤0.500 vs 0.62);
all false dispatches are built-in substring fallback (كس/ست/مست/كبر/كامير)
plus the 2 scroll phrases. **Decision needed before the 1.0.9 run:**
reclassify #20/#21 as intended positives (then zero-false = #5,14,22,31,39
must become None, positives #4,6,7,8,9,20,21,40,41,44 must still dispatch,
echo #42/#43 None, #16/#34 None-or-CLOSE_FOREGROUND declared in advance) —
or keep them as negatives and require scroll phrases to not fire on those
garbles. The diagnosis gate «44 سلبيًا صفر إطلاق خاطئ» is ambiguous until
this is declared; do not decide after seeing results.

## 3. Gate plan — exact commands and pass criteria

Prerequisite for gates 1–5: re-port 1.0.9 logic (§0), state the taught-store
assumption, and record git/tree identity of what was ported. A gate run
against 1.0.8 ports proves nothing about 1.0.9.

### Gate 1 — his clips dispatch (wake + open)
```bash
cd ~/workspace/soutak-kefaya
export PATH=/home/hatch/jdk17/bin:$PATH
SHERPA_JAR=$HOME/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-jvm-2.0.4.jar
SHERPA_LIB=$HOME/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-v2.0.4-linux-x64-jni/lib
java -Dfile.encoding=UTF-8 -Djava.library.path=$SHERPA_LIB \
  -cp /tmp/sim109-classes:$SHERPA_JAR Sim108 \
  tree-1.0.9/assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx \
  tree-1.0.9/assets/ousha_sherpa/tokens.txt \
  tree-1.0.9/assets/registry.json \
  resume108/simwork/cases | tee fix109/sim109.log
```
Pass criteria (declare taught assumption first — see §0):
- Wake: `wake_clean` and `wake_pink10` dispatch WAKE_BATAL; wake fires in
  all 6 sessions. (1.0.8: 6/6 sessions, clean+pink10 ✓, pink5/pink0 ✗ —
  pink5/0 failure is model garble يابقط, not a ship blocker unless claimed.)
- Open: with the retaught-forms assumption, taught «افتح على اكسبريس»
  dispatches in sessions (at minimum cmd4, the only clip whose decode
  contains the اكسبريس tail) and **zero** NUM_9/REPEAT_LAST hijacks in any
  of the 24 cmd variants. (1.0.8 label-only baseline: taught 0/6 sessions,
  0/24 variants, NUM_9 ×8, REPEAT_LAST ×1 — this gate is exactly what
  1.0.9 must flip; if the label-only assumption is kept, expect failure and
  say so, don't quietly switch assumptions.)
- Echo variants: jahez echo never dispatches/misses-as-command; cmd after
  echo/echooverlap behaves as clean.
Also decode-only sanity (verified command shape):
```bash
java -Dfile.encoding=UTF-8 -Djava.library.path=$SHERPA_LIB \
  -cp /tmp/sim109-classes:$SHERPA_JAR Decode $MODEL $TOKENS \
  simulator/cases-field/field105_wake.wav simulator/cases-field/field105_cmd*.wav
```

### Gate 2 — 14 field decodings
```bash
python3 resume108/matcher_test.py field | tee fix109/matcher-field-109.txt
python3 resume108/matcher_test.py prefix | tee fix109/matcher-prefix-109.txt
```
Pass: 14/14 dispatch exactly as §2.1 (kind may change only if declared);
close #10 score/tail reported explicitly (margin over early-fire bar);
prefix mode: zero wrong early-fires, back may fire at ءرجع. Also run
`field back` variant (taught ACTION:BACK) as sensitivity — verdicts must
not change.

### Gate 3 — 44 negatives, zero false dispatch
```bash
python3 resume108/matcher_test.py neg | tee fix109/matcher-neg-109.txt
```
Pass: per the pre-declared classification in §2.2 — every `None`/`ECHO`
case returns None; اقفل الكاميرا never returns OPEN_CAMERA; no NUM_*
from inside a longer word (#14,22,31,39); declared positives still
dispatch. Any single false dispatch = gate FAIL (that is the لغبطة source).

### Gate 4 — CTC-revision duplication case
Mechanism: `MisbarEngine.pollText()` returns full text on revision
(not prefix-extending), `StreamAligner.onAudio` appends it to
`cumulativeNorm` (`src108/.../MisbarEngine.java:50`,
`StreamAligner.java:67-75`). Verified in the 1.0.8 port this session:
partials [ارجعللخلف → ءرجعللخمف] ⇒ cumulative ارجعللخلفءرجعللخمف ⇒
choose() = None (phrase best 0.067), while ءرجعللخمف alone = ACTION:BACK
0.950. Taught/close survive duplication; back/scroll phrases die.
Gate (must run through the re-ported 1.0.9 StreamAligner, not just
choose() on the duplicated string — the fix is in cumulative handling):
feed partial sequence ارجعللخلف → ءرجعللخمف (and a close variant,
e.g. قفلعليكبرس → تجااهزقفلعليكبرس) through `StreamAligner.onAudio`
with a stub engine returning those pollText values, or add the case to
Sim108. Pass: cumulative equals the revised full text (replace, not
append) and ACTION:BACK / CLOSE dispatch (early-fire or flush).
No existing harness case does this — it must be added; a choose()-only
check on ارجعللخلفءرجعللخمف is a negative control, not the gate.

### Gate 5 — latency per partial
Budget (diagnosis): matcher <20 ms/partial estimated X7b with 1 taught
entry, <50 ms with 10; matching off the audio thread + cached taught
entries + single match (no re-match on fire). VM measurement:
```bash
java -Dfile.encoding=UTF-8 -cp /tmp/sim109-classes:$SHERPA_JAR Bench \
  tree-1.0.9/assets/registry.json | tee fix109/bench-109.log
grep -E "partial|FLUSH|EARLY-FIRE" fix109/sim109.log   # per-partial matchMs/forms in-session
```
Pass: Bench `BENCH taught=1` and `taught=10` avgMs + formsPerCall reported
against the 1.0.8 baseline (9.42 ms/639 forms; 44.32 ms/4,343 — VM, warm);
1.0.9 must show the reduction from caching/early-exit/cap changes, and
in-session `matchMs` per changed partial must stay well under the
~400–500 ms partial cadence with no growth across the session. Honest
bound: VM ms ≠ X7b ms (phone plausibly 1.5–3×); the gate proves the
scaling law and relative improvement, not absolute phone latency.
Cold-start variant generation (22–33 ms/label VM in 1.0.8) must be
measured on first partial, not hidden by warmup.

### Gate 6 — verifier + closure ×2 vs 1.0.8 baseline
```bash
cd ~/workspace/soutak-kefaya
# tree before building, then final APK; whole-dex once
python3 verifier/dexverify.py tree-1.0.9/smali --quiet-pass; echo exit=$?
python3 verifier/dexverify.py <soutak-1.0.9.apk> --quiet-pass; echo exit=$?
python3 verifier/dexverify.py <soutak-1.0.9.apk> --prefix '' --quiet-pass; echo exit=$?
# closure twice, must be identical and diffed vs baseline
python3 audit.py <soutak-1.0.9.apk> > fix109/audit-109-pass1.txt
python3 audit.py <soutak-1.0.9.apk> > fix109/audit-109-pass2.txt
diff fix109/audit-109-pass1.txt fix109/audit-109-pass2.txt
```
Pass: dexverify exit 0 everywhere, 0 FAIL (baseline §1.4: 1984 ousha
methods / 32,328 whole-dex — counts may grow only by declared new code);
audit ×2 identical, `duplicates=0`, `defpackage_descriptors=0`,
unresolved = only the 3 xmlpull framework descriptors (baseline §1.5:
defined 4790, referenced 5751, app 415 / ousha 394 — any delta explained
class-by-class, no silent loss). Plus packaging checks from the diagnosis
(not covered by these tools): single signer cert `f7b3f6ba…`
(`apksigner verify --print-certs`, JDK17 + build-tools 36), contiguous
dex sequence, MD5 recorded, Drive read-back verification after upload.

## 4. What these gates cannot prove
His live 1.0.9 partials/decodings, on-phone matcher ms, CTC revision
frequency, his actual taught store, AEC/NS + shop acoustics effect on
decode (no simulator models AEC/NS; pink noise ≠ shop noise). Simulator
PASS + matcher PASS + verifier/closure PASS = ready for his field verdict,
not «مية بالمية». The one capture that settles the rest remains a
screen recording / `SoutakFix` route log of wake → افتح على اكسبريس →
اقفل على اكسبريس → ارجع للخلف with banner + taught-list screenshot.
