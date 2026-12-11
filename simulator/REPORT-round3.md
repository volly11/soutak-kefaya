# «صوتك كفاية» 1.0.2 — Simulator Re-Verification Round 3 (2026-12-10)

Harness: `src/sim/Simulator3.java` (new; Simulator/Simulator2 untouched),
logs `logs/round3_main.log` (cold, 30 cases), `logs/round3_steady.log`
(9), `logs/round3_extra.log` (3). Mirror of round-3 changes exactly:
1. EnergyGate copied verbatim from fix-src, diff-verified clean (20-frame
   warmup, floor updated ONLY from frames rms < floor*1.2+50 alpha 0.2,
   init floor=first frame rms, cap 6000; after warmup idle-only EMA 0.02;
   threshold max(400, floor*1.35)).
2. Contiguous buffering: once utterance started (first FEED + 600 ms
   pre-roll), IDLE frames also appended until flush (700 ms after last
   FEED; append-then-flush). Gate decides start/end only. Dictation: same
   contiguous append once started, flush >1 s and pre-roll drain/discard
   kept as round 2 (assumption noted).
3. Wake-priority in WAKE mode: scan matchAll for WAKE_* first; one-breath
   remainder strip + re-match + route as round 2.
4. Registry from tree-full/assets/registry.json (21 rows, 46 forms;
   WAKE_BATAL يابطل/يابطر/يابطن/يابت, OPEN_CAMERA +كامير+كمير,
   WAKE_RADAR +ياردر). Unit: matchNorm(كمير)=OPEN_CAMERA,
   matchNorm(ياردر)=WAKE_RADAR, matchNorm(ءرتحلكميرت)=OPEN_CAMERA(كمير@5),
   matchNorm(ياردرفيتنامطبيارادت)=WAKE_RADAR(ياردر@0).
Same audio as round 2 (cold 1 s lead + steady 3 s prepended silence).

## Headline: all three round-2 flaws fixed; every key regression passes

Cold يا بطل clear 4/4, noise SNR+10 and +5 both wake, one-breath
wake+dispatch cold AND steady, separate كمير command dispatches,
noise-only feed=0, dictation recognizable cold/steady/SNR+10, repeat
5/5, wake-silence-wake 2/2 (both voices), no false wake. Remaining
fails are model/voice limits, not gate/matcher: user يا رادار SNR+5,
user wakecmd SNR+10 (both decode ءلا… prefix, no form), TTS يا رادار
ذرد 0/2 (TTS voice, as round 2).

## Per-case results (cold = as-specified audio; steady noted)

| Case | Result | Evidence (decoded norm; floor/thresh) |
|---|---|---|
| 1 silence 10 s | **PASS** | feed=0, transcribe=0, floor=0 thresh=400, dormant WAKE |
| 2 «يا بطل» clear ×4 cold | **PASS 4/4** | med/slow/fast ءيابطل, low ءيابطن → WAKE_BATAL → جاهز; floor stays 0 thresh 400 (speech in warmup no longer poisons: rms 8052 frame ignored by min-statistics) |
| 2 steady ×4 | **PASS 4/4** | identical decodes ءيابطل×3, ءيابطن; floor=0 thresh=400 |
| 2x repeat clear (×2 in one utterance) | **PASS** | يابطريابطل, both forms matched, wake HIT |
| 3 «يا بطل» noise SNR+10 | **PASS** (was FAIL) | floor→2518 thresh→3399, FEED t=2.3 rms=4944, 5 feed frames + contiguous IDLE holes kept, utterance 1.90 s, ءيابطل → جاهز |
| 3 «يا بطل» noise SNR+5 | **PASS** (was FAIL) | floor→4541 thresh→6131, FEED t=2.4 rms=9756, 3 feed frames, utterance 1.60 s, يابطن → جاهز |
| 3x repeat noise SNR+10/+5 | **PASS/PASS** | ءيابطريابت / يابطريابت → wake HIT both (SNR+5 was FAIL) |
| 4 user «يا رادار» clear | **PASS** | يارادارياردا → WAKE_RADAR → جاهز, floor=0 thresh=400 |
| 4 user noise SNR+10 | **PASS** | floorEnd=2161 threshEnd=2918, يارادارياردت → wake HIT |
| 4 user noise SNR+5 | **FAIL** (unchanged) | floorEnd=3840 threshEnd=5184, ءلارادارياردا, wake=0 — model garble, gate fed 12 frames contiguously |
| 4x user wakecmd clear cold+steady | **PASS wake** (was FAIL) | ءياردرفيتنامطبيارادت / ياردرفيتنامطبيارادت → WAKE_RADAR(ياردر) → جاهز; no dispatch (مطب command not in registry, by design), stays COMMAND |
| 4x user wakecmd noise SNR+10 | **FAIL** | ءلاردرفيتنامتبيارادت, wake=0 (ياردر present but ءلا prefix breaks substring: لاردر ≠ ياردر) |
| 5 one-breath «يا بطل افتح الكاميرا» cold | **PASS** (was FAIL) | يابطرءفتحلكاميرت; allMatches=[OPEN_CAMERA(كامير@10), WAKE_BATAL(يابطر@0)], wake-priority picks WAKE_BATAL → جاهز, remainder ءفتحلكاميرت → DISPATCH OPEN_CAMERA, mode WAKE |
| 5 one-breath steady | **PASS** (was FAIL) | identical decode and routing |
| 5 gap variant (1.5 s) cold+steady | **PASS/PASS** | wake ءيابطل → جاهز; command ءفتحلكميرت → OPEN_CAMERA(كمير@5) DISPATCH |
| 6 non-wake speech TTS+user | **PASS** | لجوحلونتاردتوانامبسوطوي / لجوحلوليومولمحلمفتوح, match=null, wake=0, no dispatch; كمير/ياردر did not false-fire |
| 7 wake-silence-wake user | **PASS 2/2** | يارادارياردا ×2 (t=3.2, 10.8 re-trigger in COMMAND) |
| 7 يا بطل 11 s gap | **PASS 2/2** (was 1/2) | ءيابطل at t=2.6 and t=14.6, COMMAND timeout fired between |
| 7x TTS يا رادار 11 s gap | **FAIL** (voice) | ذرد ×2, wake=0 — TTS يا→ذ, not a gate/matcher issue |
| 8 repeat ×5 يا بطل | **PASS 5/5** (was 4/5) | ءيابطل ×5, wake each cycle |
| 8x user repeat ×5 wakecmd | **PASS 5/5** (was 0/5) | ءياردرفيتنامطبيارادت variants, WAKE_RADAR(ياردر) ×5 |
| 9 noise-only SNR+5 level 10 s (+12 s) | **PASS** | feed=0 (warmup=0, afterWarmup=0), transcribe=0, decodes=0; floorEnd=3616 threshEnd=4882 (12 s: 3519/4751) |
| 10 dictation clear cold | **PASS** (was FAIL) | 3.60 s utterance, «ءَنَاارَيِحَلسسُۥۥقُبَكرَهُلسسُبح» stripped «ءنااريحلسسۥۥقبكرهلسسبح» — recognizable (انا رايح السوق بكره الصبح), floor=1 thresh=400 |
| 10 dictation clear steady | **PASS** | «ءنااراايحلسسۥۥقبكرهلسسبح» stripped, recognizable |
| 10 dictation SNR+10 | **PASS** (was PARTIAL) | 3.30 s, «ءنااريحلسسۥۥقبكرهصصبح» stripped — full sentence recovered, only الصبح→صصبح degraded; floorEnd=1984 threshEnd=2679 |
| 11 wake, silence, «افتح الكاميرا» separate cold+steady | **PASS/PASS** (was FAIL audio) | wake ءيابطل → جاهز/COMMAND; command ءفتحلكميرت → OPEN_CAMERA(كمير@5) DISPATCH |
| 11x TTS radar wakecmd gap | **FAIL wake / correct ignore** | ذرد wake miss; command ءفتحلكميرت matched كمير but correctly ignored in WAKE mode, dispatch=[] |
| Extra COMMAND timeout | **PASS** | steady wake t=4.6 جاهز, timeout → WAKE |
| Extra separate command slow/fast | **PASS/PASS** | slow ءفتحلكاميرت (كامير), fast ءءفتحلكميرت (كمير) → DISPATCH both |

False-fire watch: across all 42 cases كمير and ياردر fired only on
intended utterances; non-wake decodes produced match=null. Corpus is
small — substring risk in arbitrary speech (e.g. words containing
كمير/ياردر sequences) is untested beyond these clips.

## «يا بطل» reaction step by step

Cold med (logs/round3_main.log): gate floor=0 thresh=400 through warmup
(speech frames rms up to 8052 ignored by min-statistics, floor never
leaves 0) → FEED-START t=1.2 rms=1026 → pre-roll 9600 buffered, 8 FEED
frames → IDLE t=2.0 buffered=22400, IDLE frames appended contiguously →
flush t=2.6 utterance=33600 (2.10 s) → decoded «ءِيَاابَطَل» norm
«ءيابطل» → WAKE_BATAL(يابطل@1) → «جاهز», mode=COMMAND → remainder «ء»
no rematch → waits, timeout 10 s. (Round 2 cold: floor 2090/thresh 2822,
spliced ءيابرب, miss.)

Noise SNR+10: warmup learns noise floor 1863→2518, thresh→3399, zero
feed during warmup → FEED-START t=2.3 rms=4944 → pre-roll + 5 FEED
frames with IDLE holes (t=2.7, 2.9) kept contiguous → flush t=3.5
utterance=30400 (1.90 s) → «ءِيَاابَطَل» → WAKE_BATAL → «جاهز».
SNR+5: floor→4541 thresh→6131 → FEED t=2.4 rms=9756, 3 feed frames →
flush t=3.3, 25600 samples → «يَاابَطَن» → WAKE_BATAL(يابطن) → «جاهز».

## Ship verdict

- **Wake path reliable: YES.** Cold 4/4, steady 4/4, noise SNR+10/+5,
  one-breath wake+dispatch, separate كمير dispatch, repeat 5/5,
  wake-silence-wake 2/2, no false wake. Residual: user يا رادار at
  SNR+5 and wakecmd at SNR+10 still garble at the model (ءلا prefix);
  يا بطل forms remain TTS-derived — user-voice enrollment still advised.
- **Dictation: YES (phonetic).** Recognizable Arabic cold, steady, and
  SNR+10 with diacritics stripped; still phonetic spelling, no
  spaces/punctuation, ۥ (U+06E5) and doubled letters remain.
- **Gate in noise: YES.** Noise-only: zero feed, zero decode after
  warmup; speech in noise now captured contiguously and decoded —
  round-2 splicing flaw gone. Warmup no longer poisoned by early speech.

## Limits
TTS voice ≠ user voice (يا رادار TTS ذ failures don't indict user forms;
يا بطل forms TTS-derived, enrollment advised); generated traffic noise,
not real shop recordings; cold-start-per-case harsher than long-running
service except the real first-2-seconds window (now covered); matcher
wake-in-COMMAND re-trigger, append-then-flush, and dictation contiguous
append are mirror assumptions flagged above; false-fire corpus small;
JVM sherpa 2.0.4 vs phone mic/AGC. No APK built/uploaded; user not
contacted.
