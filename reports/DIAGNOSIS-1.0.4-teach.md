# «صوتك كفاية» 1.0.4 — taught command «افتح على اكسبريس» opens camera / «على اكسبريس» never matches

Date: 2026-12-11. Field reports 06:13: taught in settings, wrote «افتح على اكسبريس»,
recorded by voice → saying it opens the CAMERA; repeating «على اكسبريس» alone many
times → «مش فاهم» every time. Diagnosis only; no build/upload. Code read from shipped
1.0.4 tree (`tree-1.0.4/smali`, MD5 `16e91e03…`) + jadx of 1.0.1 for teach/matcher/router
(unchanged by 1.0.2–1.0.4 patches) + simulator decode probe (Piper TTS → actual model).

## How teach + match actually work (proven in code)

- **Teach** (`TeachAppActivity`): pick app from launcher list → record name by voice →
  type label → `TaughtStore.save(label, packageName, forms)`. **Forms are ONLY the
  normalized transcriptions of the recordings** (`VoiceTranscriber`:
  `normalize(transcribeOnce(samples))`). **The typed label is never added as a form.**
  Design intent in UI text: say the NAME alone («قول الاسم دلوقتي وهيتفتح»), not «افتح X».
- **Matcher** (`RegistryMatcher.scanInternal`): learned entries scanned FIRST (longest
  form first), then built-in registry; matching is **exact normalized substring**
  (no fuzzy/edit-distance anywhere). Learned `Entry.command = label`; `match()` returns
  first found. `ListeningService` wires `TaughtStore` as `LearnedProvider` — matcher
  does consult the store on every utterance.
- **Dispatch** (`CommandRouter.route`): `learnedLookup(matchedForm)` → package (unless
  WAKE_BATAL/NUMBER:) → `OpenApp(package)`, feedback «فتحت …». Taught dispatch is sound
  *if* the matcher returns the taught entry. `openAppFlow` (phrase «افتح» + remainder)
  also consults `learnedLookup(remainder)` first, then exact-name switch
  (اعدادات/كاميرا/متجر/نوت…), then `launchAppByLabel`.
- **«مش فاهم» vs «ما فهمتش»:** only «ما فهمتش» exists in code (clip `ma_fahemtesh`,
  `ListeningService` miss path + `CommandRouter.notUnderstood`). «مش فاهم» is his
  paraphrase of the same no-match path — no separate path indicated.

## Root cause (ranked)

### #1 — Taught form can practically never match: exact-substring vs one garbled transcription (proven mechanism)
The taught entry's only form(s) are the exact normalized transcription(s) of his
recording(s) of a long foreign phrase. Live decodes of the same phrase vary every time
(field wake decodes varied across 8 attempts; probe below). Exact substring of a long
garbled string inside a differently-garbled live decode ≈ never. The typed text
«افتح على اكسبريس» — the one stable string — is stored as label only and never matched.
Hence «على اكسبريس» alone: no taught hit, no built-in hit → «ما فهمتش» every time.
The entry is almost certainly saved (save path is straightforward SQLite insert;
toast «اتحفظ»); it is the FORM that is unmatchable, not the store/target.

### #2 — With «افتح» prefix, a built-in wins the vacuum → camera (mechanism proven, exact form pending his log)
Once taught misses, built-in scan runs on the garbled decode. OPEN_CAMERA/CAMERA forms
are short substrings: `افتحلكمر، افتحكمر، كمر، كبر`. «اكسبريس» garbles toward
كسبريس/كبريس-class strings; a decode containing `كبر` or `كمر` (س dropped / merged)
fires OPEN_CAMERA. TTS probe decodes did NOT contain كبر/كمر (only NUM_9 `كس` hit) —
his voice renders differently (proven all night), so the exact winning form needs his
log's `utterance decoded:` line. Secondary candidate: `route()` fallback
`routeByArabicPhrase` → «افتح» handler → `openAppFlow(remainder)` →
`launchAppByLabel` fuzzy rank — but that yields askWhich/None, not a clean camera open,
and its ranking is inverted (contains=2 worse than unrelated=1; every unrelated app
ranks 1) — a latent bug worth fixing, unlikely today's trigger.

### #3 — Wrong app selected at teach time (possible, unlikely)
Label is free text; package comes from the tapped list row. If he tapped Camera while
writing «افتح على اكسبريس», a taught hit would open camera — but then «على اكسبريس»
alone would still miss (form = full-phrase transcription), so symptoms fit too.
Distinguished by log: taught hit shows feedback «فتحت افتح على اكسبريس»-class text +
no ما فهمتش; built-in hit shows «فتحت الكاميرا». His MyTaughtApps list would also show
the stored label/package. Ranked last: he wrote the AliExpress name deliberately.

## Simulator probe (Piper ar_JO-kareem-medium → actual zipformer model, transcribeOnce path)

| Utterance | Decode | Normalized | Built-in hits |
|---|---|---|---|
| افتح على اكسبريس | ءِفتَحعَلَاكسِبرِيس | ءفتحعلاكسبريس | NUM_9 `كس` only |
| افتح علي اكسبريس | ءِفتَحعَلَييَءَسرِس | ءفتحعليءسرس | none |
| على اكسبريس | عَلَااءَفسِبرِيس | علاءفسبريس | none |
| اكسبريس | سبِرِيس | سبريس | none |
| افتح على اكسبريس (fast/slow) | ءفتحعلاكسبريس | same | NUM_9 `كس` only |

Key observation: even TTS-vs-TTS, the taught form (one decode) does not substring-match
another decode of the same phrase (على/علي variants, كسبريس/فسبريس/سرس). Exact-substring
taught matching is broken by design for anything beyond short stable names. Simulator
matcher port also has learned forms EMPTY (`Simulator*.java`: "learned forms empty") —
teach path was never simulated in any round.

## Predicted log signature (his capture)

`SoutakFix: utterance decoded: <garble>` per attempt. Confirmation of #1+#2: decode of
«افتح على اكسبريس» contains `كبر` or `كمر` (camera form) and does NOT contain the taught
form; «على اكسبريس» decodes contain neither. If instead feedback was «فتحت افتح على
اكسبريس» → #3 (wrong package stored). No routed-action log line exists in 1.0.4 —
decode text + feedback wording are the evidence. **Fix should add route logging**
(command + matched form + package) — its absence forced inference tonight.

## Fix plan (1.0.5, on his «ابنى»)

1. **Typed label becomes a form** (normalized) alongside recorded forms — the stable
   string he wrote must match. Also strip a leading «افتح» from label/forms so both
   «على اكسبريس» and «افتح على اكسبريس» hit the same entry.
2. **Fuzzy taught matching:** edit-distance / token-overlap scoring for learned entries
   (longest/highest score wins, taught beats built-in on tie), threshold tuned in
   simulator with his-log decodings + TTS variants; built-in short forms (كبر/كمر/كس)
   must not win over a taught entry with a decent score.
3. **Teach UX:** show the transcribed form(s) after recording («سمعتها كده: …») so a
   garbled form is visible before save; suggest recording the name alone.
4. **launchAppByLabel ranking fix** (contains better than unrelated; unrelated = no hit).
5. **Route logging:** `SoutakFix: routed cmd=… form=… pkg=…` on every dispatch + miss.
6. **Simulator gate:** teach path simulated for the first time — taught entry present,
   inject «افتح على اكسبريس» / «على اكسبريس» / variants clear+noise → AliExpress
   dispatch; «افتح الكاميرا» still camera; non-taught speech no false taught hit.
   Verifier + closure gates unchanged.
