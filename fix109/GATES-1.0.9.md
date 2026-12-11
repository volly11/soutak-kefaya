# «صوتك كفاية» 1.0.9 — Gate results (actual runs, 2026-12-11)

No build/upload/user contact. Candidate = `tree-1.0.9/` as-is.
Taught-store assumption everywhere below (task-declared): wake entry +
«افتح على اكسبريس» → `com.ali.aliexpresshd`, stored forms
`[افتحعلىاكسبريس, علىاكسبريس, ءفتحعلاكسبريس, علاكسبريس]`. His real store unknown.

## Verdict summary

| Gate | Result |
|---|---|
| 1. Field decodings 14 | **PASS 14/14** (+ taught-BACK sensitivity 14/14) |
| 2. Negatives 44 (pre-declared classification) | **PASS 44/44, zero false dispatch** |
| 3. Prefix early-fire (Aligner109 gate) | **PASS — 0 wrong dispatch / 10 cases** |
| 4. CTC-revision duplication | **PASS** BACK + CLOSE dispatch; append control fails BACK |
| 5. His clips (Sim109, 34 cases) | **PARTIAL FAIL** — wake 6/6 sessions, taught open incl. cmd4 dispatch, NUM_9 hijack **0**, but **1 wrong dispatch: `ACTION:REPEAT_LAST` in cmd2_echo** (pre-existing in 1.0.8 sim too, not fixed by 1.0.9 scope); cmd1/cmd2 sessions miss (decode garble) |
| 6. Latency | **PARTIAL** — dedupe counts ءرجعلخمف **771** (expected ~682 **not met**: exact-variant early exit is NOT in tree-1.0.9 smali, dedupe only), ارجعل **964** (~955 ✓). Bench VM taught=1 **6.45 ms**, taught=10 **36.84 ms** (warm). Audio-thread matcher cost ~0 by MatchWorker design (not device-measured) |

## 0. Port fidelity (what was actually tested)

- `fix109/matcher_test_109.py` = copy of `resume108/matcher_test.py` + exact 1.0.9
  deltas, each verified by smali diff `tree-1.0.8 → tree-1.0.9` before porting:
  `RegistryMatcher.smali` only change = `ScanGuard.reject` hook in registry loop;
  `TaughtFuzzy.smali` only changes = hangup trap deleted ×2, `PhraseScanDedupe`
  begin/shouldScan/record in scorePhrases, `inputsCache109` hoist in
  scoreDerivedClose. `FlexMatch.smali` and PHRASES clinit byte-identical to 1.0.8
  (diff-verified), so PHRASES still parsed from `/tmp/jadx108/.../TaughtFuzzy.java`
  (89 rows) = tree-1.0.9 clinit table. Registry path → `tree-1.0.9/assets/registry.json`
  (identical to 1.0.8, diff-verified; 47 forms). ScanGuard/PhraseScanDedupe/Aligner109
  ported verbatim from `fix109/src/`. Prefix sim also mirrors StreamAligner
  `!shouldFire → clearPending()`.
- `fix109/sim109/` = JVM port updated the same way (src108 copy + ScanGuard/
  PhraseScanDedupe verbatim + Aligner109 with Android/MatchWorker deps adapted to
  passed result/score + StreamAligner replace/latch-900ms-4-quiet/gate/call-gate +
  MisbarEngine.pollText full-text). Model/tokens/registry from `tree-1.0.9/assets/`.
  Sim match is synchronous (= worker result); shipped async mailbox itself not
  exercised. Sim handleRecognized re-matches early-fire text (shipped: single pass
  via pendingResult) — same deterministic dispatch.
- **Harness bug found and fixed during this gate (JVM port only, not shipped code):**
  jadx-reconstructed `scoreEntry` overwrote best/bestLenOk with every candidate
  (last-wins) in both the forms loop and expected-variant loop. Shipped smali
  (.line 759–768) and the Python port keep max-score. Before the fix Sim109 taught
  dispatch was 0/34 with cmd4 score 0.518; after, cmd4 = 0.714 (matches Python
  exactly). Consequence: the 1.0.8 sim's «taught 0/6 sessions» was partly this
  harness bug, not only the taught-store assumption — Bench old-label-full now
  scores cmd4 final 0.714 taught. All numbers below are post-fix runs.

## 1. Field 14 — PASS 14/14 (`matcher-field-109.txt`)

| # | decoding | dispatch | kind | score | tail | scoreForm |
|---|---|---|---|---|---|---|
| 1 | ياابطل | WAKE_BATAL | built-in | 1.000 | 1.000 | 650 |
| 2 | ياابطر | WAKE_BATAL | built-in | 1.000 | 1.000 | 650 |
| 3 | تبااطل | WAKE_BATAL | wake | 0.906 | 0.906 | 906 |
| 4 | يلياابطلاا | WAKE_BATAL | built-in | 1.000 | 1.000 | 650 |
| 5 | ءفتحعليكسبس | افتح على اكسبريس | taught | 0.797 | 0.805 | 1173 |
| 6 | شااهزءفتااحعليءكتبرس | افتح على اكسبريس | taught | 0.803 | 0.841 | 619 |
| 7 | عفتحعليكسبسرس | افتح على اكسبريس | taught | 0.764 | 0.761 | 628 |
| 8 | فتحبتمجدعليسبرس | افتح على اكسبريس | taught | 0.860 | 0.845 | 1142 |
| 9 | ترنامجلسبرس | افتح على اكسبريس | taught | 0.811 | 0.851 | 639 |
| 10 | تجااهزقفلعليكبرس | CLOSE:com.ali.aliexpresshd | close | **0.711** | 0.707 | 375 |
| 11 | تغلقعليءكسبرس | CLOSE:com.ali.aliexpresshd | close | 0.874 | 0.841 | 358 |
| 12 | جااهزفلعليءكسبرس | CLOSE:com.ali.aliexpresshd | close | 0.872 | 0.841 | 369 |
| 13 | ءرجعللخمس | ACTION:BACK | phrase | 0.950 | 0.810 | 899 |
| 14 | ءرجعللخمف | ACTION:BACK | phrase | 0.950 | 0.810 | 771 |

Close #10 margin unchanged: 0.711 vs 0.70 early line (hair margin, known).
Sensitivity `field back` (taught ACTION:BACK entry added): **14/14**, back rows
kind=action 0.947. `inputs()` calls per choose: 2–4 (hoist; was ~264 rebuilds
inside scoreDerivedClose alone in 1.0.8).

## 2. Negatives 44 — PASS 44/44 (`matcher-neg-109.txt`)

Pre-declared (task): #20/#21 scroll = intended positives; #5,14,22,31,39 must
become None; positives still dispatch; echo None; #16/#34 None-or-CLOSE_FOREGROUND.

- Must-fix five, all now **None**: #5 اقفل الكاميرا (was OPEN_CAMERA), #14
  هاتخمسهكيلوسكر (was NUM_5), #22 عاوزخمسهجنيه (was NUM_5), #31 روحعليالمدرسه
  (was NUM_6), #39 خمسهوعشرين (was NUM_20).
- Positives still dispatch: #4 OPEN_CAMERA, #6 NUM_5, #7 ACTION:BACK,
  #8/#20 ACTION:SCROLL_UP (0.950), #9/#21 ACTION:SCROLL_DOWN (0.871),
  #40/#41/#44 taught open.
- Echo #42 جاهز / #43 عيدتاني → None (echo-only). #16 اقفلالباب / #34 اقفلالمحل
  → None (declared either). All other 27 negatives → None.
- Extra probes (`matcher-extra-109.txt`, 28): افتح الكاميرا/كاميرا→OPEN_CAMERA,
  افتح النوت/نوت→OPEN_NOTES, solo خمسة/عشرين/كس/مست/ستت/ستة/خمسين/عشرة/اربعة/
  سبعة/تمانية/تلاتين/اربعين → correct NUM_*; جاهز/عيدتاني/يجاهز/ياجاهز → None;
  اقفلها→CALL_HANGUP 1.000, ءقفلتا/قفلتا→CALL_HANGUP 0.960 (phrase path, trap gone);
  اقفلتاعليكسبريس→CLOSE 0.883 (was CALL_HANGUP trap); حط خمسة→None, ستين→None.

## 3. Prefix early-fire — PASS, 0 wrong / 10 (`matcher-prefix-109.txt`)

Char-prefix partials of open/close/back field decodings through 1.0.8 early
thresholds + Aligner109.gate (callActive=false), unchanged-chunk pollPending,
then flush. All 10 dispatch the expected command, zero wrong early-fire:

- Open ×5: 4 via pollPending stable#2 at full text, 1 via early-gate one char
  before full (عفتحعليكسبسر). No NUM_9/OPEN_CAMERA intermediate dispatch
  (scan guards kill كس/كبر substrings; intermediates are None or taught-low).
- Close ×3: pollPending stable#2 at full text (incl. #10 at 0.711 — held, not
  early-fired, releases on stability; correct but adds ~2 unchanged chunks).
- Back ×2: ءرجع (0.833) held by BACK prefix-hold (hold=4), intermediate
  ءرجعللخ=None clears pending, fires early-gate at full ءرجعللخمس/ءرجعللخمف.

## 4. CTC-revision duplication — PASS (`matcher-ctc-109.txt`)

Replace semantics via Aligner109.applyFullText + gate:

- `[ارجعللخلف → ءرجعللخمف]`: cum ارجعلخلف (BACK 0.950, gate hold) →
  cum ءرجعلخمف (BACK 0.950, gate fire) → **dispatch ACTION:BACK**.
  Negative control append cum=ارجعلخلفءرجعلخمف → **None** (phrase best 0.067) ✓ fails as expected.
- Close `[قفلعليكبرس → تجااهزقفلعليكبرس]`: CLOSE 0.711 hold → CLOSE 0.711 fire →
  **dispatch CLOSE:com.ali.aliexpresshd**. Append control also CLOSE 0.711
  (close survives duplication, known from diagnosis — control only discriminates BACK).
- Trap: اقفلتاعليكسبريس → CLOSE 0.883 dispatch (pollPending#2).
  Real hangup اقفلها/ءقفلتا → CALL_HANGUP 1.000/0.960, gate=0 with
  callActive=false (call-kind gate blocks early-fire), dispatch via flush.
  Note: flush still routes hangup without a call; wake-mode ringing gate is
  downstream (allowInWake), not exercised here.

## 5. His clips Sim109 — PARTIAL FAIL (`sim109.log`, 34 cases)

Wake: **6/6 sessions** WAKE→COMMAND; wake_clean ✓, wake_pink10 ✓,
wake_pink5/pink0 ✗ (model garble, known, not a 1.0.9 blocker).
Taught open: sessions **4/6** (cmd3, cmd4 gap1.5/0.3/0.8 dispatch
«افتح على اكسبريس» 0.709/0.714; cmd1 miss final 0.576, cmd2 miss echo-only
garble ءناءيتاني). **cmd4 session dispatch ✓** (gate criterion).
Cmd variants 24: taught dispatch **12/24** (clean 2, echo 2, echooverlap 2,
pink10 2, pink5 3, pink0 1), miss 11, wrong dispatch 1.
**NUM_9 hijack: 0 in all 34 cases** ✓ (1.0.8: ×8).
**FAIL item:** cmd2_echo dispatches `ACTION:REPEAT_LAST` — cum جاتزتاءيتاني,
echo-strip leaves تاءيتاني, phrase تاني scores 0.814. Pure jahez echo never
dispatches (echo probes None, echo variants otherwise behave as clean), but
this echo-variant wrong dispatch remains; it also occurred in the 1.0.8 sim
(REPEAT_LAST ×1) and 1.0.9 scope does not address REPEAT_LAST phrase scoring.
Per-case table: sessions cmd1 miss/cmd2 miss/cmd3 ✓/cmd4 ✓×3 gaps;
clean cmd1✗ cmd2✗ cmd3✓ cmd4✓; echo cmd1✓ cmd2 REPEAT_LAST cmd3✓ cmd4✗;
echooverlap cmd1✓ cmd2✗ cmd3✗ cmd4✓; pink10 cmd1✗ cmd2✗ cmd3✓ cmd4✓;
pink5 cmd1✓ cmd2✗ cmd3✓ cmd4✓; pink0 cmd1✗ cmd2✗ cmd3✗ cmd4✓.

## 6. Latency (`matcher-counts-109.txt`, `bench-109.log`)

scoreForm calls per choose (1 taught entry, Python / JVM retaught variant):
ءرجعلخمف **771 / 770**, ارجعل **964 / 963**, close field 375, wake يابطل 650,
taught-exact افتحعلياكسبريس 645. Vs 1.0.8 replica ~1,283 / ~1,467: −40% / −34%.
**Expected ~682 for ءرجعلخمف not met** — that estimate assumed dedupe +
exact-variant early exit (D1+D2); tree-1.0.9 scorePhrases has dedupe only
(no 0.999 exit const in smali). ارجعل 964 ≈ expected ~955 ✓.

Bench JVM (warm, 8 partials × 20 reps, VM): taught=1 **avg 6.45 ms /
591 forms** (1.0.8: 9.42 ms / 639); taught=10 **avg 36.84 ms / 4,295 forms**
(1.0.8: 44.32 ms / 4,343). In-session partial matchMs (includes decode+match,
synchronous sim): case avgs mostly 27–48 ms, max 267 ms cold first case.
Honest bounds: VM ≠ X7b (phone plausibly 1.5–3× → taught=1 ≈10–19 ms,
taught=10 ≈55–110 ms worker time, over the <50 ms estimate at 10 entries).
Audio-thread cost is now ~0 for matching by MatchWorker design (submit/poll
only; decode still on loop thread) — design claim, not device-measured.
Worker latency now costs response delay, not audio drops. Cold first-partial
variant-cache/JIT cost visible in Bench first probes (up to ~180 ms VM first
call in earlier run) — not hidden by warmup in-session.

## 7. What this does not prove

His live partials/decodings, on-phone ms, his actual taught store, AEC/NS +
shop acoustics, async mailbox timing on device, latch/flush-suppress behavior
under real chained speech, verifier/closure/packaging (separate gate).
REPEAT_LAST echo-variant hijack and cmd1/cmd2 decode misses remain open.
Simulator+matcher PASS ≠ field verdict.

## 8. REPEAT_LAST fix + re-gate (same day, before upload)

Root cause: echo-only check ran only on pre-strip norm; after stripping
«جاتز» the remainder «تاءيتاني» is itself echo-only (تاني at i=4) but was
never re-checked, so phrase «تاني» scored 0.814 → REPEAT_LAST. Fix (in
short-guard/echo scope): `choose()` re-checks `isEchoOnly(s)` after
stripEcho/stripWake/stripEcho; bare «تاني» (i=0) still routes REPEAT_LAST.
Smali hook in TaughtFuzzy.choose (unique label cond_echo109 after a
duplicate-label verifier catch). Ports updated identically
(matcher_test_109.py, sim109 TaughtFuzzy.java).

Re-gate results: field **14/14** (`matcher-field-109b.txt`), negatives
**44/44** (`matcher-neg-109b.txt`), Sim109 rerun 34 cases
(`sim109b.log`): taught-open DISPATCH ×16, **REPEAT_LAST 0, NUM_9 0**.
Verifier final APK: ousha 2022/0, whole dex 32366/0. Closure ×2
identical (defined 4799, referenced 5761, unresolved 3 xmlpull,
duplicates 0, defpackage 0). Final APK MD5
`fff3c6d20b8b3e5237066a43e491dd9f`, 102,212,573 B.
Latency note stands: scoreForm ءرجعلخمف 771 (dedupe only, no
exact-variant exit in shipped smali); Bench VM taught=1 6.45 ms
(<20 ms budget), taught=10 36.84 ms; audio-thread matching ~0 by
MatchWorker design, not device-measured.
