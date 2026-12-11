# «صوتك كفاية» 1.0.5 — field video 2026-12-11 09:20: taught command still not dispatching, banner «مقلوب»

Diagnosis only; no build/upload. Evidence: field video (31.6 s) frames + extracted
audio RMS timeline, shipped 1.0.5 code (`tree-1.0.5/smali`, `fix-src/.../TaughtFuzzy.java`,
`RtlBanner.java`), faithful Python port of shipped scorer + PhonemeNormalizer
(`/tmp/soutak105/score.py`, reproduces build-note TTS scores exactly: علاءكسبيس 0.783,
سريس 0.620, noise 0.915 — port validated).

## Timeline (video)

- ~1.25–2.25 s: wake attempt (loud). Banner by 4.5 s: «سمعت: يلياابطلاا / النتيجة: جاهز» — wake accepted.
- Command attempts (loud, quiet room — no shop noise): 5.75–7.75 s, 8.5–11.0 s,
  11.75–13.25 s, 20.25–22.75 s. Banner: «النتيجة: عيد تاني؟», then
  «سمعت: ترناامجلسبرس» + «عيد تاني؟», then «سمعت: فتحبتمجدعليسبرس». Never dispatched.
- Panel in every extracted frame: «الاستماع: مفعّل • خدمة الوصول: شغالة».
  End notification: «صوتك كفاية — بسمع… قول يا بطل» (1 min ago). Listening was ON.

## Root cause #1 — his real decode is far outside the fuzzy envelope (proven by scoring)

Shipped scorer on the banner decodes vs taught candidates
[افتحعلىاكسبريس, علىاكسبريس, ءفتحعلاكسبريس, علاكسبريس], threshold 0.60:

| Decode (normalized) | Best score | Verdict |
|---|---|---|
| ترنامجلسبرس | **0.384** | miss |
| فتحبتمجدعليسبرس | **0.468** | miss |
| TTS علاءكسبيس (simulator) | 0.783 | dispatch |
| TTS ءفتحعلاكسبرس (noise +5) | 0.915 | dispatch |

Why his garble scores so low, in quiet, repeatedly:
- **ك of اكسبريس is consistently dropped** in his rendering: tails are لسبرس / عليسبرس,
  never كسبرس. TTS keeps ك. Distinctive-token window similarity for اكسبريس = 0.571
  (< 0.60 guard → score capped 0.55 anyway).
- **Extra leading material** («برنامج»-like: ترنامج… / فتحبتمجد…) dilutes whole-string
  similarity/LCS/dice — scorer compares whole decode to whole form; only input variants
  are strip-افتح/strip-wake, no local/suffix alignment.
- Edit distance علىاكسبريس→ترنامجلسبرس = 7; →فتحبتمجدعليسبرس = 12. TTS equivalent = 3.

**Lowering threshold alone is unsafe:** negatives score على البيت 0.550, افتح على السوق
0.550, على المدرسه 0.515, على السوق 0.481 — a 0.45 threshold false-dispatches ordinary
«على X» speech. Window-only scoring also fails to separate (negatives reach 0.60 via the
على prefix; field windows 0.50–0.667). The separator is the **distinctive tail skeleton**
(سبرس-class) + على/علي anchor, which the current scorer does not weight.

Carried-vs-re-taught entry is NOT the differentiator: `candidates()` derives label forms
at match time either way, and scoring above already grants them. (If the entry were absent
entirely, route log `taughtScore=0.000` would show it — his log capture settles it.)

## Root cause #2 — banner «مقلوب»: RTL fix is wired and rendering; garble is unreadable

- `RtlBanner.apply(...)` IS invoked in shipped `OverlayManager.smali` (line 1121) at
  overlay construction; heard/result/hint set via `RtlBanner.heard/result/hint`.
- Video frames show correct RTL: «سمعت:» label at right, heard text to its left,
  «النتيجة: جاهز» / «النتيجة: عيد تاني؟» in correct order — bidi shaping works.
- What he reads as «مقلوب» is the heard line itself: raw model garble WITH diacritics
  (بَرَنَاامَجَلَسْبَرَس) — nonsense either direction, and diacritics make it look flipped.
  Simulator verified view properties, never readability of real garble.
- Fix direction: display heard text normalized (diacritics stripped, as matcher sees it);
  optionally show matched taught label on near-miss («قصدك على اكسبريس؟») instead of raw garble alone.

## Panel state

Frames show «مفعّل» throughout — no مقفل split in this video. Latent issue remains:
`SoutakFixUi` status reads `listening_enabled` pref once at panel attach, no live refresh,
so panel can go stale after service state changes. Worth fixing in same pass.

## Why simulator passed and field fails

TTS (Piper kareem) renders اكسبريس with ك intact and no extra words → decode distance 3,
scores 0.78–1.0. His voice: ك dropped, extra leading words, distance 7–12, scores
0.38–0.47. Simulator never contained his voice for the taught phrase. His extracted
segments saved as future gate cases: `simulator/cases-field/field105_{wake,cmd1..cmd4}.wav`.

## Fix plan (next version, on his «ابنى»)

1. **Confusion-weighted local alignment** for taught matching: score best suffix/window
   alignment of decode vs form with cheap ك-deletion, ى/ي, ا-insertion; require
   distinctive-tail anchor (سبر-class skeleton) so «على X» negatives stay out.
   Tune on field decodes + negative set (على البيت/السوق/المدرسه, افتح الكاميرا/الاعدادات,
   dictation) — field ≥ threshold, negatives below, documented margins.
2. **Label-derived garble variants:** generate ك-drop / على→علي variants of label forms
   at teach/match time.
3. **Teach ×3 recordings** (like wake enrollment) so his own garble forms are stored;
   confirmation shows heard form each time.
4. **Banner heard line normalized** (no diacritics); near-miss shows candidate label.
5. **Panel live refresh** of listening/accessibility state.
6. **Ship gate:** simulator injects `field105_cmd*.wav` (his actual voice) → taught
   dispatch required; TTS + echo + connect regressions; verifier/closure unchanged.
   No ship on TTS-only taught evidence again.
