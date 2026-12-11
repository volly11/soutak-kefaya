# «صوتك كفاية» 1.0.2 — Simulator Re-Verification Round 2 (2026-12-10)

Harness: `src/sim/Simulator2.java` (new; round-1 Simulator.java untouched), logs
`logs/round2_main.log`, `logs/round2_steady.log`, `logs/round2_extra.log`.
Mirror: EnergyGate copied verbatim from fix-src (diff-verified; warmup 20 frames
learn floor regardless of gate state alpha 0.1, then idle-only EMA 0.02,
threshold max(400, floor*1.35)); utterance-buffered verify (FEED frames +
600 ms pre-roll on first FEED, flush on IDLE with now-lastSpeechMs >= 700 ms,
drop < 8000 samples, transcribeOnce 8000-chunk/decode-while-ready/1 s tail,
handleRecognized + one-breath remainder, COMMAND timeout 10 s); dictation
unchanged + diacritic strip (U+064B–U+065F, U+0670, U+0640); registry from
tree-full/assets/registry.json (21 rows, 44 forms; WAKE_BATAL
يابطل/يابطر/يابطن/يابت, OPEN_CAMERA + كامير). High-pass kept. Same audio as
round 1 where possible; new: round2_batal_wake_silence11_wake,
round2_batal_wake_cmd_sep25, round2_noise_only_snr5level_10s (first 10 s of
round-1 file), plus steady-state variants (3 s silence prepended so the 2 s
warmup completes before speech — the phone-normal situation) and timeout/cmd
-speed extras. Assumptions noted: wake form heard while already in COMMAND
re-triggers «جاهز» + resets timeout; no-match leaves mode unchanged;
pre-roll drain includes the current frame, which is then also buffered as a
FEED frame (100 ms duplication, as the described code implies); EOF flush
labelled (none occurred in command cases).

## Headline: utterance-verify logic works, but three flaws remain

1. **FEED-only buffering splices holes.** Whenever the threshold is high
   (ambient-learned floor in noise, or speech-poisoned floor at cold start),
   only loud frames are buffered and quieter speech frames between them are
   dropped, splicing a chopped utterance the model garbles. This — not the
   model — kills يا بطل in noise (SNR+10 and +5) and the first utterance
   after a cold start.
2. **Warmup learns speech.** Clear cases have 1 s lead silence, so speech
   falls inside the 2 s warmup: floor explodes to ~2100–4500, threshold
   ~2800–6100, first utterance destroyed (ءيابرب). On the phone this hits
   anyone who speaks within 2 s of service start; it recovers as the floor
   decays (repeat cycles 2–5 and second wake after 11 s all hit). With
   warmup completed in silence (steady), يا بطل clear is 4/4.
3. **Matcher tie-break kills one-breath.** Steady «يا بطل افتح الكاميرا»
   decodes perfectly «يابطرءفتحلكامير», but كامير and يابطر are both
   5 letters and longest-first+alphabetical returns OPEN_CAMERA first →
   non-wake in WAKE mode ignored, wake and dispatch both lost
   (allMatches=[OPEN_CAMERA(كامير@10), WAKE_BATAL(يابطر@0)]). Wake-priority
   or earliest-position matching would route it. (Tie-break is the round-1
   matcher port; if the app matcher differs, this specific failure may not
   exist on phone — worth checking in app code.)

Plus form gaps: standalone TTS «افتح الكاميرا» steady decodes كميرت
(3/3 speed variants) — كمير not registered, so separate-utterance dispatch
fails on audio (text-level dispatch logic PASS). User «يا رادار في هنا مطب»
decodes ياردرفيتنامطبيارادت — ياردر not registered, wake missed even steady.

## Per-case results (as-specified audio = cold start; steady supplement noted)

| Case | Result | Evidence |
|---|---|---|
| 1 silence 10 s | **PASS** | feed=0, transcribe=0, decodes=0, floor=0 thresh=400, dormant WAKE |
| 2 «يا بطل» TTS clear ×4 variants | **FAIL cold / PASS steady 4/4** | Cold (speech in warmup): med ءيابرب, slow ءياب, fast ءيابط, low ءيابرد, wake=0. Steady: med/slow/fast ءيابطل, low ءيابطن → WAKE_BATAL → جاهز |
| 3 «يا بطل» noise SNR+10 | **FAIL** | Warmup learns noise: floor 1863→2381, thresh→3215; FEED t=2.3 rms=4944, only 5 feed frames, holes spliced; decoded ءيابلب, wake=0 |
| 3 «يا بطل» noise SNR+5 | **FAIL** | floor 3452→4276, thresh→5773; FEED t=2.3 rms=6003, 4 feed frames; decoded ءذاب, wake=0 |
| 3x repeat noise SNR+10/+5 | **PARTIAL** | SNR+10 ءيابطريابر → يابطر wake HIT; SNR+5 يابريابط wake=0 |
| 4 «يا رادار» user clear | **PASS** | ياراداريا → WAKE_RADAR(يارادار) → جاهز (survives warmup: longer/louder) |
| 4 user noise SNR+10 | **PASS** | floor→2895 thresh 3909, feed=14, يارادارياردا → wake HIT |
| 4 user noise SNR+5 | **FAIL** | floor→5048 thresh 6815, ءلاراداريارت, wake=0 |
| 4x user wakecmd clear/noise | **FAIL** | cold ءيارديتنامجارت; steady ياردرفيتنامطبيارادت (ياردر unregistered); noise ءلاردرتنامبيارت |
| 5 one-breath «يا بطل افتح الكاميرا» | **FAIL** | Cold: يابرءحياء no match. Steady: decode perfect يابطرءفتحلكامير but matcher returns OPEN_CAMERA first (tie) → ignored, wake=0 dispatch=[] |
| 5 gap variant (1.5 s) | **FAIL** | Cold wake ءيابرب miss, command ءرفتحلكامير matched كامير but ignored in WAKE. Steady wake HIT, command ءرتحلكميرت no match (كمير gap) |
| 6 non-wake speech | **PASS** | TTS لجولوناردلوانانتوض, user لجولوليومحلم, wake=0, no dispatch, back to dormancy |
| 7 wake-silence-wake | **PARTIAL** | User يا رادار 2/2 HIT (2.7 s, 10.7 s, second re-triggers جاهز in COMMAND). يا بطل 11 s gap: first cold miss ءيابرب, second ءيابطل HIT = 1/2. TTS يا رادار 0/2 (ذرت/ذرد, TTS voice) |
| 8 repeat ×5 | **PARTIAL** | يا بطل 4/5 (first cold miss, cycles 2–5 ءيابطل HIT each). User wakecmd repeat 0/5 (ياردر form gap) |
| 9 noise-only SNR+5 level 10 s | **PASS** | feed=0 total (warmup=0, afterWarmup=0), transcribe=0, decodes=0; floor 4210→3588, thresh ~4844–6429. 12 s version identical feed=0. Round-1 flaw (120/120 feed) fully fixed |
| 10 dictation clear | **FAIL cold / PASS steady** | Cold: floor poisoned to 4040/thresh 5454, utterance chopped to 1.20 s, «ءنااراايربر» stripped. Steady: 2.50 s, «ءَنَاارَاايِحَلسسُۥۥقُبَكرَهُلسسُبح» → stripped «ءنااراايحلسسۥۥقبكرهلسسبح» (recognizable; ۥ U+06E5 and doubled letters remain) |
| 10 dictation SNR+10 | **PARTIAL** | Gate flushes mid-case now (t=5.5, not EOF — improvement), but spliced: «ءنااريسۥۥربككره» stripped, sentence only partly recovered |
| 11 wake, silence, «افتح الكاميرا» separate | **FAIL audio / PASS logic** | Steady wake HIT → جاهز/COMMAND; command ءرتحلكميرت (slow ءرفتحلكميرت, fast ءفتحلكميرت) no match, dispatch=[]. Text-level sequence (ءيابطل → ءرفتحلكامير) dispatches OPEN_CAMERA correctly |
| Extra: COMMAND timeout | **PASS** | Steady wake t=4.6 جاهز, timeout t=14.6 → WAKE |

Unit checks: matchNorm(يابطل)=WAKE_BATAL; matchNorm(يابطرءفتحلكاميرت)=
OPEN_CAMERA(كامير@10) with WAKE_BATAL(يابطر@0) second — tie flaw isolated.

## «يا بطل» reaction step by step (steady med, logs/round2_steady.log)

Gate dormant floor=0 thresh=400 → FEED-START t=4.2 rms=1025 → pre-roll
9600 samples buffered + 8 FEED frames → IDLE t=5.0 buffered=22400 →
flush t=5.6 (700 ms) → decoded «ءِيَاابَطَل» norm «ءيابطل» →
match WAKE_BATAL(يابطل@1) → «جاهز», mode=COMMAND listening →
remainder «ء» no rematch → waits for command, timeout 10 s.
Cold same clip: warmup learns speech, floor 2090/thresh 2822 by t=1.7,
only 6 feed frames spliced → ءيابرب → no match → stays WAKE, no جاهز.

## Ship verdict

- **Wake path reliable: NO.** Steady-clear يا بطل is solid (4/4 variants,
  repeat cycles 2–5, second wake after silence) and user يا رادار works
  clear + SNR+10, but first-utterance-after-start, يا بطل in noise
  (SNR+10/+5), one-breath wake+command, and separate command dispatch all
  fail as coded.
- **Dictation: NO as reliable; YES steady-clear only.** Recognizable Arabic
  with diacritics stripped when warmup completed in quiet; garbled cold,
  degraded in SNR+10 noise. Still phonetic, no spaces/punctuation.
- **Gate in noise: YES dormant, NO speech capture.** Noise-only: zero feed,
  zero decode — round-1 flaw fixed. But threshold 1.35×ambient + FEED-only
  buffering chops real speech in noise into spliced holes.

## Recommended fixes (for parent decision, not implemented)

1. Buffer contiguous audio from first FEED (incl. pre-roll) through flush,
   including IDLE frames between FEEDs; gate decides start/end only. This
   alone likely rescues noise and cold-start decodes.
2. Warmup: cap learned floor or use low-percentile/min statistics so speech
   in the first 2 s cannot poison the floor to thousands.
3. Matcher: wake-priority (or earliest position) so one-breath routes.
4. Candidate forms from model decodes: كمير (OPEN_CAMERA), ياردر
   (WAKE_RADAR) — verify against false-fire rules before registering.

## Limits
TTS voice ≠ user voice (يا رادار TTS ذ failures don't indict user forms;
يا بطل forms still TTS-derived, enrollment advised); generated traffic
noise, not real shop recordings; cold-start-per-case is harsher than a
long-running service except the real first-2-seconds window; matcher
tie-break and wake-in-COMMAND/no-match behaviors are port assumptions
flagged above; JVM sherpa vs phone mic/AGC. No APK built/uploaded; user
not contacted.
