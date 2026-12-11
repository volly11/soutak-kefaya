# «صوتك كفاية» 1.0.4 — Corrected Simulator (shipped vs intended)

Date: 2026-12-10. New files only; app tree/APK untouched, nothing uploaded.
Log: `logs/sim104_1.0.4.log` (703 lines). **30/30 assertions PASS, exit 0.**
40 audio runs (19 cases × SHIPPED_103 + INTENDED_104, + 2 connect runs),
9 wake-variant text probes, corpus scan of 329 decoded utterances / 22 logs.

## Files created
- `src/sim/Simulator4.java` (449 lines) — corrected simulator.
- `make_1_0_4_cases.py` (166 lines) — timelines, clip decode, noise, corpus scan.
- `cases104/` — 18 case wavs + `clips/` (6 shipped clips decoded from
  `tree-1.0.3/assets/clips/*.mp3`, read-only, via ffmpeg to 16 kHz mono:
  jahez 0.72 s peak 0.708 rms 0.1119; ma_fahemtesh 1.20 s; eid_tani 1.44 s;
  hader 0.72 s; tam 0.60 s; ayy_wahed 1.04 s) + `wake_candidate_corpus.txt`.
- `classes-104/`, `logs/sim104_1.0.4.log`, this report.

## What was wrong with Simulator3 and what Simulator4 does instead
1. **Echo injected closed-loop.** When a clip plays (jahez / ma_fahemtesh /
   eid_tani / tam-on-dispatch), the actual shipped clip PCM is mixed into the
   mic stream from the next 100 ms frame, gain 0.5 (sensitivity 0.25/1.0).
   Simulator3 connect cases had wake+silence+command with no «جاهز» audio.
2. **SHIPPED_103 = smali, verified in `tree-1.0.3` ListeningService:**
   no-match in COMMAND → ma_fahemtesh + hint + WAKE immediately (Simulator3
   kept COMMAND — the documented deviation that hid the bug); non-wake in
   WAKE ignored; wake → jahez + COMMAND (re-wake inside COMMAND too);
   one-breath remainder only in WAKE via fixMaybeFlushUtterance
   (`norm.replace(wakeForm,"")`, re-match, dispatch → WAKE); same-text
   dedupe <2000 ms; `lastHeardMs` set on every non-deduped utterance;
   eid_tani once at >6 s after lastHeard, timeout >10 s.
3. **INTENDED_104:** (a) mic mute during any clip + 300 ms — frames dropped
   (not gated/buffered), gate pre-roll reset at mute start; (b) echo-only
   decode in COMMAND (short norm in {جاتز، جاهز، جتز، …}, no registry match)
   ignored silently, no miss, no clock update; (c) COMMAND survives misses:
   miss 1 → stay COMMAND with **silent overlay hint only, no clip**;
   miss 2 → ma_fahemtesh + WAKE. Timeout/eid_tani clocks as shipped
   (a miss re-arms the 10 s window, since lastHeard updates).
   Gate/buffering/matcher/normalizer/model = Simulator3 verbatim.

## Case table (same timeline, both behaviors; echo gain 0.5 unless noted)

| Case | SHIPPED_103 | INTENDED_104 |
|---|---|---|
| polite_wait (cmd 3.9 s, after jahez) | **Bug reproduced:** echo «جَااهِز»→جاتز t=3.9 → ma_fahemtesh+WAKE; cmd «نَفتَحَلكَاامِۦۦرَت» ignored in WAKE. disp=[] | Echo muted (18 frames); cmd → DISPATCH OPEN_CAMERA(كمير) t=6.1, maF=0 |
| immediate (cmd 2.8 s, over jahez) | Echo+cmd merge «هِرتَححَلكَمِۦۦرَت» → DISPATCH(كمير) | Mute eats «افتح» head; remainder «تُكَاامِۦۦرَ» → DISPATCH(كامير). **Tradeoff: mute can eat a command's first word; saved here only by the كامير form** |
| immediate_after (cmd 3.4 s) | Merged «جَااهِزءَفتَحلكَمِۦۦرَت» → DISPATCH(كمير) | «فَفتَحَلكَمِۦۦرَت» → DISPATCH(كمير) |
| split_0.9 («افتح» +0.9 s+ «الكاميرا») | Echo kills COMMAND at 3.9 before split matters; disp=[] maF=1 | «ءَف» miss 1/2 survived (silent hint); «تَلَححَلكَاامِۦۦرَت» → DISPATCH(كامير) |
| echo_only (wake+silence 17 s) | Echo جاتز → ma_fahemtesh+WAKE t=3.9; ma_fahemtesh echo «مَاافَهِمتَش» silent in WAKE; no eid/timeout | Silent; eid_tani t=8.7 (muted echo); timeout t=12.7 → WAKE; maF=0 |
| echo_only gain 0.25 / 1.0 | Same bug both gains (جاتز / جَجَااهِز) | Mute holds both; eid+timeout path |
| miss_then_retry («افتح» then full cmd) | Echo kills; retry ignored in WAKE; disp=[] | Miss 1 survived; retry → DISPATCH(كمير) |
| two_misses_then_cmd | disp=[] maF=1 | Miss1 survived, miss2 → ma_fahemtesh+WAKE; later cmd ignored (bound works) |
| onebreath («يا بطل افتح الكاميرا») | DISPATCH(كامير) via remainder; **jahez never plays** (see quirk below) | Same dispatch; tam echo muted |
| polite_noise_snr10 (seed 80) | Wake يابطن; echo+noise «شَرَحِس» miss → maF+WAKE; disp=[] | DISPATCH(كمير); maF=0 |
| polite_noise_snr5 (seed 75, observe-only) | DISPATCH(كمير) — noise keeps utterance contiguous, echo merges into cmd | DISPATCH(كمير) |
| nonwake / noise_only (SNR+5 level) | No false wake, no dispatch | No false wake, no dispatch |
| dictation | «ءَنَاارَيِحَلسسُۥۥقُبَكرَهُلسسُبح» stripped recognizable | Identical |
| wake_timeout_rewake | Echo kills both windows; maF=2, disp=[] | eid+timeout → WAKE; re-wake → DISPATCH |
| polite_wait_baked / echo_only_baked (echo pre-baked t=2.7, dynamic off) | Bug reproduced (جاتز → maF+WAKE) — timing cross-check agrees with dynamic | Mute window covers baked echo; dispatch / timeout path |
| echo_leak (jahez echo at 3.8 s, after mute ends ~3.62) | Leaked echo جاتز kills COMMAND; cmd ignored | **ECHO_IGNORED** t=5.0, no miss; cmd → DISPATCH(كمير) |
| connect sequence (modelled lifecycle + real listening) | — | connect+mic: wake→jahez→dispatch→WAKE; connect no-mic: 0 FGS starts, then grant+panel dispatch; foreground-refused→stopSelf; no dangling FGS (fgs=3 fg=2 stopSelf=true) |

## Shipped quirk found (faithful, not a simulator bug)
One-breath: fixMaybeFlushUtterance detects the wake form, but
handleRecognized re-matches with `match()` (longest-first; كامير beats/ties
يابطر) → non-wake in WAKE → ignored, **jahez never plays, mode never enters
COMMAND**; the remainder path then dispatches anyway. Net effect benign for
dispatch, but no «جاهز» confirmation on one-breath commands. Decide in 1.0.4
whether handleRecognized should be wake-priority in WAKE mode (Simulator3
assumed it was — it is not).

## Wake variants (field-log decodes, text-level matcher evaluation)
Current WAKE_BATAL forms: يابطل / يابطر / يابطن / يابت. **8/8 pre-hit variants
match nothing** (matchAll empty); the hit ءِييَاابَطَلُ → ءيابطل matches يابطل.

| Decoded | Norm | Edit dist to يابطل | Candidate form |
|---|---|---|---|
| تَتَاابَتل | تابتل | 2 | تابتل |
| يَاابَكَ | يابك | 2 | يابك |
| ءِيَاابَكَعبُدُوَ | ءيابكعبدو | 5 | يابك |
| كَاارَبَاا | كاربا | 4 | كاربا |
| يَاابَطَ | يابط | 1 | يابط |
| ءِيَاابَلَطَرَ | ءيابلطر | 2 | يابلطر |
| يَبَطَ | يبط | 2 | يبط |
| ءِذيَاابَدَ | ءذيابد | 3 | يابد |

False-positive evidence (`cases104/wake_candidate_corpus.txt`): corpus =
329 decoded utterances from 22 simulator logs. Candidate substring hits:
يابك 0, يبط 0, يابلطر 0, يابد 0, تابتل 0, كاربا 0; يابط 142 total /
4 in the non-wake proxy (ءيابط truncated-wake decodes, يابريابط).
Constructed everyday collisions: يابك ⊂ يا بكره/يا بكر/يابكي;
يبط ⊂ يبطل/يبطئ; يابط ⊂ يا بطة (يابطت); تابتل is a bare fragment.
**Recommendation: add no form blind from these 8 samples.** يابك catches
2/8 but collides with يا بكرة-class phrases; يابط catches 1/8 at edit
distance 1 with the cleanest corpus profile but fires on يا بطة.
The sound route remains user-voice enrollment (his own forms), which the
field log argues for: 8 misses in his voice vs TTS-derived forms.

## Design decisions for the parent to confirm before building 1.0.4
1. Miss-1 hint is **silent** (overlay only). Playing eid_tani (1.44 s) +
   mute tail would eat any retry starting <1.74 s after the miss flush —
   exactly the split-command second half. If a spoken hint is wanted, it
   must not mute, or must be much shorter.
2. `MAX_MISSES=2` semantics: survive miss 1, give up on miss 2
   («until timeout/two attempts»). Timeout still governs if he goes silent.
3. Mute implementation spec modelled: drop frames in window + reset gate
   pre-roll at mute start. Implementer must ensure the utterance buffer and
   lastSpeechMs are not poisoned by muted frames, and that an utterance in
   progress when eid_tani fires flushes sanely after unmute.
4. Immediate-command tradeoff is real: speech during jahez+300 ms is lost.
   Commands whose only form is at the head could fail; miss-survival is the
   safety net (he repeats, second attempt lands).

## Honest limits
TTS voice, not his voice; echo gain (0.5) and next-frame echo start are
assumptions (baked cross-check + gain sweep bound them); dispatch clip
modelled as tam (CommandRouter varies by command; mode is WAKE either way);
connect lifecycle modelled, not Android; JVM ≠ ART. Phone verdict decisive.

## Reproduce
```
cd ~/workspace/soutak-kefaya/simulator
python3 make_1_0_4_cases.py
export PATH=/home/hatch/jdk17/bin:$PATH LANG=C.utf8 LC_ALL=C.utf8
JAR=~/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-jvm-2.0.4.jar
javac -encoding UTF-8 -cp "$JAR" -d classes-104 \
  src/kotlin/jvm/internal/DefaultConstructorMarker.java \
  src/com/ousha/voiceaccess/engine/EnergyGate.java \
  src/sim/RegistryData.java src/sim/Simulator3.java src/sim/Simulator4.java
java -Dfile.encoding=UTF-8 \
  -Djava.library.path=$HOME/workspace/radarbot-work/v2473/simulator/downloads/sherpa-onnx-v2.0.4-linux-x64-jni/lib \
  -cp "classes-104:$JAR" sim.Simulator4 \
  ~/workspace/soutak-kefaya/tree-1.0.3/assets/ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx \
  ~/workspace/soutak-kefaya/tree-1.0.3/assets/ousha_sherpa/tokens.txt cases104
```
