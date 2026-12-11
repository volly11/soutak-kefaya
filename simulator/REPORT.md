# «صوتك كفاية» 1.0.2 — Simulator Report (2026-12-10)

Work dir: `~/workspace/soutak-kefaya/simulator/` (src/, cases/, logs/, tts/, make_cases.py, make_batal_cases.py)
Pacing: faster-but-faithful — 100 ms frames (1600 samples) fed in order with virtual time;
gate state, dedup (2 s), COMMAND timeout (10 s), dictation silence flush (>1 s) use virtual ms exactly as phone.
Mirror: fixed EnergyGate copied verbatim; ListeningService loop incl. high-pass (KEY_HIGH_PASS default true),
pre-roll drain on first FEED, delta-only pollText matching, handleRecognized logic; MisbarEngine feed
(single decode/frame) + pollText delta; RegistryMatcher/PhonemeNormalizer ported faithfully
(longest-form-first scan, blanking, learned forms empty); ArabicDictation.transcribe algorithm
(8000-sample chunks, while-decode, 1 s tail silence) on a second recognizer instance.
Registry: kept rows only (WAKE×3, NUM_2..NUM_60, OPEN×4 = 21 rows incl. empty WAKE_BATAL/NUM_2; 39 forms,
43 after يا بطل probe forms added). Model: radar simulator copy, size 72,705,392 = APK asset size (verified).
TTS: piper-tts 1.9.0 installed to simulator/tts/pylibs; ar_JO-kareem-medium (22050→16000 resampled).
TTS active RMS ≈0.18–0.20 vs user clips ≈0.22 — comparable level, different voice.

## Headline findings (app-faithful flow, logs/run2_app_with_batal_forms.log = run1)

1. **Wake/command streaming path is broken as designed — not a model problem.**
   Gate trips correctly, model decodes recognizable text, but (a) matching runs on each pollText
   *delta* only, so forms split across deltas («يارا»+«داريا») never match; (b) gate stops feeding
   at silence, so short utterances never flush through the streaming CTC (single TTS «يا رادار»
   produced NO text at all; single «يا بطل» produced only «ءِ»). Result: wake hits ≈0 in every
   clear/noise/repeat case (one hit in user wake-silence-wake, second utterance, form ردار).
2. **Adaptive noise floor never learns in noise.** Floor updates only on IDLE frames; noise at
   SNR+10/+5 has frame RMS 1100–5400 (HP-filtered) ≫ initial threshold 400, so gate FEEDs from
   frame 0 forever, floor stays 0, threshold stays 400 — identical to old fixed-400 gate
   (feedFrames == oldGateFeedFrames in every noise case). Case 9 FAIL: 120/120 frames FEED, 24 decodes.
   Analytic check (logs/gate_analytic.log): if warmup learned regardless of decision for 2 s,
   floor→~4431, thresh→~6425, noise-only feed drops 120→1; SNR10 wake feed 81→8; SNR5 wake 81→5.
3. **Arabic dictation IS proven end-to-end** (gate-buffered utterance → ArabicDictation.transcribe → Arabic text),
   clear and SNR+10 noise — but output is phonetic/diacritic form, not orthographic Arabic (see case 8).
4. **«يا بطل» decodes cleanly** (يابطل/يابطر/يابطن) — forms added; with utterance-buffered verification
   it hits clear + SNR10 + SNR5 + 5/5 repeat. In the current app streaming flow it does NOT hit
   (same delta/flush flaw as يا رادار). Verdict below.

## Per-case results (app-faithful)

| Case | Result | Evidence |
|---|---|---|
| 1 silence 10 s | **PASS** | feed=0, engineFeeds=0, decodes=0, floor=0 thresh=400, dormant |
| 2 user «يا رادار يا رادار» clear | **FAIL** (gate PASS) | FEED t=1.0 rms=1500 floor=0 thresh=400; deltas «يَاارَاا»→يارا, «دَاارِيَاا»→داريا, both match=null; final «يَاارَاادَاارِيَاا» norm ياراداريا (contains يارادار — split-delta flaw) |
| 2b TTS «يا رادار» clear | **FAIL** | FEED t=1.2 rms=637; feed=9 decodes=2 final text EMPTY (no tail flush) |
| 3 TTS «يا رادار افتح الكاميرا» | **FAIL** | final «يَاارَدَرءِفتَحلحَل», wake=0 dispatch=[] |
| 3b TTS wake +1.5 s gap + command | **FAIL** | final «ذَرَدَءَففتَلَحَلكَاا» (TTS يا→ذ), wake=0 dispatch=[] |
| 3c user wakecmd clear | **FAIL** | final «ءِيَاارَدَرفِۦۦهُنَاامُطِبِيَاا», wake=0 (command مطب removed from registry as designed) |
| 4 TTS non-wake «الجو حلو النهاردة وانا مبسوط اوي» | **PASS** (no false wake) | final «لجَوحَلوَننَهَاارِدَتِوَاانَاامَبسُۥۥطسُ», wake=0, back to dormancy (IDLE after speech) |
| 4b user non-wake | **PASS** | final «لجَووحَلوَليَومِوَلمَحَ», wake=0 |
| 5 user wake→6 s silence→wake | **PARTIAL** | 1/2 hits: second utterance delta «رَدَاارِ»→ردار WAKE_RADAR t=9.7 → جاهز/COMMAND; first missed (split delta) |
| 5b TTS wake→11 s silence→wake | **FAIL** | wake=0, final «ذَرَدَ» (COMMAND-timeout path never entered) |
| 6 TTS repeat5 wake+gap+cmd | **FAIL** | 0/5 wake, 0 dispatch; final text shows all 5 utterances decoded (…لكاميرت ×5) |
| 6b user repeat5 wakecmd | **FAIL** | 0/5 wake |
| 7 TTS wake SNR+10 / +5 | **FAIL** | gate FEED 82/82 frames from t=0 (floor=0 thresh=400 whole case); final «ذَرَ» / «فَرَ» |
| 7 TTS wakecmd-gap SNR+10 / +5 | **FAIL** | feed 115/115; final «ذَرَءَفتَحُلكَاامِۦۦرَت» / «زَرَتءَفتَحُحَنكَاامِۦۦرَت» — command part recognizable (افتحلكاميرت) but no wake/dispatch; OPEN_CAMERA forms (افتحلكمر/كمر/كبر) don't match كاميرت |
| 7b user wake SNR+10 / +5 | **FAIL** | feed 86/86; final «يَاارَدَرِيَاارَدَ» both — model hears user in noise, delta matching misses |
| 7b user wakecmd SNR+10 / +5 | **FAIL** | feed 98/98; final «يَاارَدَرفِۦۦهُنَاامُطِبيَاارَاادَت» / «…امَطِبِيَاارَااتِ» |
| 8 TTS dictation «انا رايح السوق بكره الصبح» clear | **PASS** | gate FEED t=1.2 rms=1164; utterance 2.50 s buffered; flush t=4.7 text=«ءَنَاارَيِحَلسسُۥۥقُبَكرَهُلسسُبح» norm=انارايحلسوقبكرهلصبح |
| 8 TTS dictation SNR+10 | **PASS** (with caveat) | gate never idles in noise → utterance = whole 8.88 s, flush only at EOF; text=«ءَنَرَيحَسسُۥۥقُبَكرَهُلصصُبح» — sentence recovered from noise |
| 8b user-audio dictation (wakecmd clip) | **PASS** | utterance 2.70 s → «يَاارَدَرفِۦۦهُنَاامَطِبيَاارَاادَت» (يا رادار في هنا مطب يا رادار) |
| 9 noise-only SNR+5 level, 12 s | **FAIL** | feed=120/120, idle=0, decodes=24, floor=0 thresh=400 throughout; old gate identical (120). Adaptive floor proof FAILED as coded |

Unit checks: match(افتحلكمر)=OPEN_CAMERA ✓; match(يارادار)=WAKE_RADAR ✓;
match(«افتح الكاميرا» dictionary spelling)=null (forms are phoneme forms, by design).

## «يا بطل» probe loop (user order 21:17–21:18)

Step by step: gate trips on TTS «يا بطل» (FEED t=1.2 rms=1026 floor=0 thresh=400) → streaming decode
stalls at «ءِ» (no flush) → no wake hit in app flow. Direct transcribe (dictation algorithm) decodes cleanly:

| Variant | Decoded verbatim | Normalized |
|---|---|---|
| kareem-medium 1.0 | يَاابَطَل | يابطل |
| medium slow 1.25 | يَاابَطَل | يابطل |
| medium fast 0.8 | يَاابَطَل | يابطل |
| kareem-low | يَاابَطَن | يابطن |
| repeat «يا بطل يا بطل» | يَاابَطَلَيَاابَطَل | يابطليابطل |
| «يا بطل افتح الكاميرا» | يَاابَطَرَءَفتَحَلكَاامِۦۦرَت | يابطرءفتحلكاميرت |
| streaming noise SNR+10/+5 final | ءِيَاابَطَر | ءيابطر |
| streaming repeat5, 4th cycle delta | يَاابَت | يابت |

Forms added to simulator WAKE_BATAL: **يابطل، يابطر، يابطن، يابت** (src/sim/RegistryData.java).
Re-injection, app-faithful flow (logs/batal_withforms.log): single clear (all 4 variants) wake=0
(decode never flushes past «ءِ»/«ءيا»); repeat-clear 0; wake+gap+cmd wake=1 (delta «يَاابَطَل» whole,
t=3.7 → جاهز/COMMAND, dispatch still [] — كاميرت form gap); noise SNR10/+5 wake=0 (deltas split
«ءيا»+«بطر»); repeat5 wake=2/5 (delayed emergence across cycles).
Diagnostic utterance-buffered verification (gate buffer → >1 s silence → transcribe → match;
logs/diag_batalutt.log): **clear 4/4 variants wake=1, repeat wake=1, wake+cmd wake=1,
noise SNR+10 wake=1, SNR+5 wake=1, repeat-noise both wake=1, repeat5 5/5.**
Caveat: in noise the gate never idles, so utterance flush happened only at EOF (whole 8.04 s);
on phone it would wait for noise to stop or the 480 000-sample (30 s) cap.

**«يا بطل» verdict: YES as a wake word** — model decodes it more cleanly/stable than TTS «يا رادار»
(يا→ذ in TTS voice; user-voice يا رادار decodes يارادار fine). **But NO in the current app streaming
flow** — same delta/flush flaw kills both wake words. Making يا بطل default is safe *with* the
utterance-verify fix + added forms; without that fix neither wake word works. Forms are TTS-voice-derived;
user's own voice may produce variants (enrollment/record-check still advised, keeping يا رادار forms).

## Diagnostics (NOT app flow; logs/diag_*.log)
- nohp: identical results — high-pass filter is not the cause.
- tail (1 s silence feed on IDLE): text completes more (TTS wake «ذَرَ») but delta matching still misses.
- cumtail (cumulative-text match + tail): user wake clear HIT; TTS wake still miss (ذرد); noise still miss.
- utt (utterance-buffered transcribe+match): user wake HIT (يارادار), يا بطل all HIT (above);
  TTS يا رادار miss (ذاراد — TTS voice), OPEN_CAMERA miss everywhere (كاميرت/كميرت vs كمر forms —
  suggest adding model-produced form كامير and/or افتحلكامير; user-voice form افتحلكمر already registered).
- Gate analytic: warmup-learn-regardless fixes noise feeding (numbers in finding 2) — but then
  speech frames at SNR+5 (rms ~6300 vs thresh ~6400) barely trip; threshold factor 1.45 may need tuning.

## Dictation verdict
**Arabic dictation proven end-to-end: YES.** Injected Arabic sentence → gate-buffered utterance →
transcribe → Arabic text, clear and SNR+10, plus user-voice clip. (Moonshine removal now unconditional
per user order; this verdict no longer gates it.) Honest caveat: inserted text will be phonetic with
diacritics («ءَنَاارَيِحَلسسُۥۥقُبَكرَهُلسسُبح»), no spaces/punctuation — recognizable Arabic, not clean
orthography. A normalize/strip-diacritics post-process before InsertText is advisable; true orthographic
dictation is NOT proven by this engine.

## Limits
TTS voice (Jordanian kareem) ≠ user's voice — يا رادار TTS failures (ذ) do not indict user-voice forms;
generated traffic noise (40–900 Hz bandpass + swells), not real street/shop recordings;
JVM sherpa 2.0.4 vs phone mic/AGC/echo; fresh gate+stream per case (cold floor each time);
virtual-time pacing (decode synchronous per frame as on phone, but no real-time jitter);
dictation noise flush at EOF is a simulator boundary — phone behavior = wait/cap as noted.
No APK built/uploaded; user not contacted.
