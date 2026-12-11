# ANALYSIS-matcher — «صوتك كفاية» 1.0.9 matcher patch design

Date: 2026-12-11. Analysis only — no build/upload/user contact.
Inputs read: `DIAGNOSIS-1.0.8-resume.md`, `resume108/AUDIT-code.md`,
`resume108/TEST-matcher.md`. Code examined in `tree-1.0.8/smali/com/ousha/voiceaccess/`:
`fix/TaughtFuzzy.smali` (8,976 lines), `data/TaughtStore.smali` (1,030),
`engine/RegistryMatcher.smali` (1,516), plus callers. Quantification re-run on the
faithful replica `resume108/matcher_test.py` (instrumented copies in /tmp only).
Line numbers below are smali file lines in tree-1.0.8; `.line N` = original Kotlin line.
All anchors are grep-able strings.

Scope: (a) taught-entry cache, (b) «اقفلتا» hangup trap, (c) short built-in guards,
(d) latency cuts. Out of scope here (other 1.0.9 items): cumulative-text revision,
off-audio-thread matching, early-fire margin, latch.

## 0. Headline decisions

1. **Cache must be `static`**, not per-instance: `TaughtStore` is constructed at
   8 sites (ListeningService:3320, SoutakService:2502, MyTaughtAppsActivity:581,
   SetupWizardActivity:2024/2257, TeachActionActivity:2288/2373,
   TeachAppActivity$renderTeach$4:189). An instance cache in the service would
   never see UI writes. Single process (no `android:process` in manifest), so a
   static volatile holder is coherent.
2. **Delete the «اقفلتا» prefix trap entirely** (both copies) instead of gating it
   on call context. `choose()` has no Context/mode parameter; the only call-state
   helper, `MediaAudioGuard.isRinging` (fix/MediaAudioGuard.smali:420), checks
   `getCallState()==1` (RINGING only, not OFFHOOK=2), so gating on it would break
   in-call hangup. The legitimate command survives via the phrase table:
   PHRASES row «اقفلها»→`ACTION:CALL_HANGUP` (TaughtFuzzy.smali:1431-1435, clinit)
   normalizes to «اقفلتا» and scores 0.96–1.00 as kind `call` (replica-verified,
   §2). Wake-mode call commands remain gated downstream by
   `MediaAudioGuard.allowInWake` (ListeningService.smali:2052).
3. **Short-form guards go in `RegistryMatcher.scanInternal` registry loop**, the
   only place that knows match index + form + command + full text. `choose()`
   receives only `MatchResult(command, matchedForm, length)` (firstOrNull,
   RegistryMatcher.smali:1364 `match`) — no index, so embedding guards cannot be
   implemented there without changing the result type. Rejected matches must
   **not blank** and must advance `i+1`, copying the existing NEAREST guard shape
   (.line 222-223).
4. **Do not raise the 0.45 variant-scan trigger.** Field back «ءرجعلخمف» base
   scores are 0.494–0.500 (tail-cap 0.5); the 128-variant scan is what rescues it
   to 0.95. Trigger ≥0.51 kills «ارجع للخلف» outright. Cut instead by
   **per-code dedupe**: 5 of the triggered rows are synonyms of `ACTION:BACK`.
   Estimated «ءرجعلخمف»: ~1,274 → **~682 scoreForm calls (−46%)** with dedupe +
   exact-variant early exit (§4). `inputs()` hoist: ~264 → 1 rebuild per
   derived-close entry.

---

## 1. (a) Taught-entry cache with invalidation

### 1.1 Current read paths (all uncached)

| Path | Anchor | Cost |
|---|---|---|
| `TaughtStore.allRows()` | data/TaughtStore.smali:343, `.locals 22`; query `alias` ORDER BY `useCount DESC, label ASC`, `jsonToForms` per row | SQLite + JSON parse, every call |
| `allLearned()` | :264, calls `allRows()` :276, maps rows→`LearnedEntry` | full query + remap |
| `learnedForms()` | :756, delegates `allLearned()` :768 | interface `RegistryMatcher$LearnedProvider` |
| `findLearned(String)` | :609, calls `allRows()` :624, linear scan, `PhonemeNormalizer.normalize` per form | full query per fired command |
| `findById(long)` | :558, calls `allRows()` :562 | full query (UI) |

Callers per partial: `RegistryMatcher.scanInternal` → `learnedForms()`
(engine/RegistryMatcher.smali:927) and `TaughtFuzzy.learned(provider)` →
`learnedForms()` (fix/TaughtFuzzy.smali:5378, invoke :5403), called from
`choose` .line 371 (invoke ~:1740) — **before** the hangup/echo shortcuts, so
even a trapped command pays it. Per fired command: ×2 again in re-match +
`findLearned` (service/ListeningService.smali:2019; also
SoutakService$onServiceConnected$1.smali:80). UI readers: MyTaughtAppsActivity:213
`allRows`, TeachActionActivity:2377 `allRows`.

### 1.2 All write paths (complete grep of tree)

| Write | Anchor | Callers |
|---|---|---|
| `save(label,pkg,forms):J` | :809; internal `delete(label=? AND packageName=?)` then `insertOrThrow` :924, `return-wide p0` :928 | SetupWizardActivity:2133,2267; TeachActionActivity:2302; TeachAppActivity$renderTeach$4:213 |
| `update(id,label,forms):I` | :959, `return p0` :1029 | MyTaughtAppsActivity:474 |
| `delete(id):I` | :527, `return p0` :555 | MyTaughtAppsActivity:525 |
| `incrementUse(id):V` | :727, `execSQL UPDATE … useCount+1` :751, `return-void` :753 | **no caller in tree** — patch anyway: `useCount` drives `allRows` ORDER BY, so a future caller would silently stale the ordering |
| `onUpgrade` | :791, `DROP TABLE IF EXISTS alias` :801 | framework |

`save` throws `IllegalArgumentException` on empty label/forms before any write —
invalidate only after `insertOrThrow` succeeds, never at method head.

### 1.3 Patch design (TaughtStore.smali only)

Add fields after :89 (`TABLE_ALIAS`):

```smali
.field private static volatile cacheHolder:[Ljava/lang/Object;
# holder[0] = List<TaughtRow> (rows), holder[1] = List<LearnedEntry> (learned)
```

One holder array swapped atomically — avoids torn rows/learned pairs when a UI
write lands between the two reads of one partial.

Add two private static helpers (new methods; no existing register pressure):

```smali
.method private static invalidateCache()V
    .locals 1
    const/4 v0, 0x0
    sput-object v0, Lcom/ousha/voiceaccess/data/TaughtStore;->cacheHolder:[Ljava/lang/Object;
    return-void
.end method
```

Load path — rename current `allRows()` body to `private final queryRows()` (keep
`.locals 22` body untouched), then:

- `allRows()`: `h = cacheHolder`; if `h != null` return `new ArrayList((List)h[0])`
  (shallow copy — see mutation note); else `synchronized (TaughtStore.class)`
  double-check, `rows = queryRows()`, build `learned` by the exact mapping now in
  `allLearned()` :264-340, store `holder = {rows, learned}` in one `sput-object`,
  return copy of rows.
- `allLearned()`: same holder; return `new ArrayList((List)h[1])`. Implement via a
  shared `private final holder()` that does the double-checked load; `allRows`/
  `allLearned` become 6-line wrappers. `learnedForms()` :756 unchanged.
- `findLearned`/`findById` unchanged — they inherit the cache via `allRows()`.
  (Optional micro: `findLearned` still re-normalizes every form per call; with
  cache this is the only remaining per-fire cost there — leave for 1.0.9 minimal.)

Invalidation inserts — `invoke-static {}, …->invalidateCache()V` takes no
registers and clobbers none, so it is safe immediately before each return with
the result already in `p0`:

- `delete` before `return p0` :555
- `incrementUse` before `return-void` :753
- `save` between `move-result-wide p0` (:925) and `return-wide p0` :928
- `update` before `return p0` :1029
- `onUpgrade` after `onCreate` call, before `return-void` :806

### 1.4 Risks / notes

- **Mutation:** no caller sorts/mutates the provider list today (scanInternal
  sorts its own `Entry` list, RegistryMatcher.smali:1047 `sortWith` on v1=v2;
  choose/wakeMatch only iterate). Shallow copy-on-read makes this robust anyway
  for ~zero cost vs 682+ scoreForm calls. Inner `forms` lists and `TaughtRow`/
  `LearnedEntry` objects are shared — no caller mutates them (grep: no
  `getForms` + `add`); if that ever changes, copy forms at load time.
- **Threading:** writes on UI thread, reads on audio loop thread. `volatile`
  holder + synchronized load; invalidation is a single volatile store. A partial
  racing a save may read the pre-save snapshot once — same semantics as today's
  query timing, no worse.
- **Stale-after-crash:** process death clears statics; first read re-queries. DB
  is source of truth. Clear-data while process alive is not a supported flow
  (Android kills the process).
- Expected saving: 2 SQLite queries + JSON parses per partial → 0; 5 per fired
  command → 0 (findLearned included).

---

## 2. (b) «اقفلتا» → CALL_HANGUP trap: remove both copies

### 2.1 The two traps

1. `choose()` .line 393-401 (smali ~1868-1963): after
   `hasCloseVerb` (.line 390, invoke :1865, result v3), prefixes
   `\u0627\u0642\u0641\u0644\u062a\u0627` / `\u0621\u0642\u0641\u0644\u062a\u0627` /
   `\u0642\u0641\u0644\u062a\u0627` (اقفلتا/ءقفلتا/قفلتا), `length<=0x12` (18) →
   `setLast("call",0.95,0.95)`, `setUnderstood("اقفلها")`,
   `MatchResult("ACTION:CALL_HANGUP", "اقفلتا", 6)`, log anchor
   `" action=ACTION:CALL_HANGUP reason=hangup-prefix"` :1948, immediate return.
   Fires before taught/close/phrase arbitration; kind `call` early-fires at
   ≥0.70 in StreamAligner (fix/StreamAligner.smali:563-588, `"call"`/`"call-early"`),
   including wake mode (ringing gate only later, in handleRecognized).
2. `scoreDerivedClose()` .line 827-828 (smali :6191-6223, `:cond_7`): same three
   prefixes → `return null` (`:cond_1c`/:goto_b). **This is the copy that keeps
   close dead even if trap 1 is removed** — derived-close never scores.

### 2.2 Why removal (not call-context gating) is safe — replica-verified

Removing both checks in the replica (`matcher_test.py` lines 388/491 equivalents):

| Input | 1.0.8 | After removal |
|---|---|---|
| اقفلها / اقفلتا | CALL_HANGUP 0.95 (trap) | CALL_HANGUP **1.000** phrase |
| ءقفلتا / قفلتا | CALL_HANGUP 0.95 (trap) | CALL_HANGUP **0.960** phrase |
| اقفلتاعليكسبريس (mis-decoded «اقفل على اكسبريس») | CALL_HANGUP 0.95 ✗ | **CLOSE:aliexpress 0.883** ✓ |
| ءقفلتاعليكسبريس | CALL_HANGUP ✗ | CLOSE 0.866 ✓ |
| قفلتاعليكبرس | CALL_HANGUP ✗ | CLOSE 0.633 (passes 0.62 final; below 0.70 early → flush path, correct but slow) |

Phrase path: «اقفلها» row exists in PHRASES (clinit :1431), `isKeyPhrase`
(:5021) includes `ACTION:CALL_` prefix, kind `call` assigned in scorePhrases
(:7893 `const-string "ACTION:CALL_"`), pass threshold action/call ≥0.76, early
≥0.80 — 0.96/1.00 clears both. Length guard in scorePhrases
(`inputLen <= formLen+6`, .line 928) naturally stops اقفلتا+long-tail from
matching the hangup phrase. `CALL_ANSWER` («رد علي المكالمه» :1417) untouched.

### 2.3 Exact patch

- `choose`: delete .line 393-401 block (from `const-string v8, "\u0627\u0642\u0641\u0644\u062a\u0627"`
  after `move-result v3` through the `return-object v0` before `:cond_7` :1964),
  leaving `:cond_5` hasCloseVerb → fall through to `:cond_7` (bare-للخمس check,
  .line 407). Keep v3 (hasCloseVerb) — later arbitration reads close state.
  Register audit: deleted block writes v0,v1,v2,v8,v10,v12-v17,v19,v21; cond_7
  path re-initializes what it uses (v8, v12, v14/v1 log strings are reloaded in
  the للخمف branch) — verify with verifier + branch audit, do not assume.
- `scoreDerivedClose`: delete .line 827-828 prefix checks (`:cond_7` … `goto/16 :goto_b`),
  fall through to `:cond_8` (.line 829, builds «اقفل <label-tail>»). The preceding
  .line 826 check (`split[0]=="اقفل"` → return null, :6186) stays.

### 2.4 Risks

- A genuine «اقفلها» spoken with a long tail (>12 chars normalized) no longer
  hangs up — previously trap caught ≤18. Acceptable: that shape is exactly the
  mis-decoded close-app command.
- Early-fire: partial «اقفلتا» now scores phrase 1.0 and early-fires as call
  before a following «على اكسبريس» tail arrives — same prefix risk family as
  «ارجع» (diagnosis #3); the margin/stability item (out of scope here) is the
  real fix. Note it does not regress vs 1.0.8, where the trap fired even earlier
  at the same prefix with no arbitration at all.

---

## 3. (c) Short built-in guards in scanInternal

### 3.1 Current state

`scanInternal` (engine/RegistryMatcher.smali:898, `.locals 10`): learned forms
first (.line 197-213, sorted length-desc, substring + `blank`), then registry
forms (.line 218-228, `:cond_7` :1146 / `:goto_3` :1180 loop). Only existing guard
is NEAREST+place (.line 222-223): on reject, `indexOf(work, form, i+1)` and
continue **without blanking** — copy this shape exactly.

Registry forms (assets/registry.json, 47 forms, normalized at load in
constructor ~:460 `PhonemeNormalizer.normalize` — dedupe collapses ستت→ست):
short forms are كس=NUM_9 (2), ست=NUM_6 (2, from ستت), مست=NUM_5 (3),
كبر/كمر=OPEN_CAMERA (3), نوت=OPEN_NOTES (3). Proven solo decodings, so a blanket
minimum-length ban would kill real commands (تسعة→كس alone, ستة→ستت).
Guard must be **embedding-aware**, using index i and input length — available
only here. Learned forms exempt (his own enrollment; early-fire already requires
matched form ≥4 in StreamAligner).

### 3.2 Rules (registry loop only, evaluated per candidate match before Found/blank)

Let `formLen`, `i` = match index in phoneme-normalized text `p1`,
`tail = p1.length - (i + formLen)`. Reject = advance `i+1`, no blank:

1. **Close verb blocks OPEN_\***: `command.startsWith("OPEN_") && hasCloseVerb(p1)`
   → reject. Kills «اقفل الكاميرا»→OPEN_CAMERA (كامير len 5 — length rules alone
   cannot). Covers OPEN_CAMERA/STORE/NOTES/HOME_MENU.
2. **2-char forms** (كس/ست): accept only if `i<=1 && tail<=1`.
3. **3-char forms** (مست/كبر/كمر/نوت): accept only if `(i<=1 && tail<=2)` or
   (`OPEN_* && i<=6 && tail<=2`) — the OPEN allowance preserves «افتح النوت»
   (نوت at i=5, tail 0; the long form افتحنوت does not substring-match
   افتحلنوت). Rule 1 still blocks it under a close verb.
4. **Number forms**: `command.startsWith("NUM_") && p1.length > formLen+3` →
   reject. Kills شرين=NUM_20 inside «خمسهوعشرين» (len 10 > 4+3) while solo
   «عشرين» (5 ≤ 7, شرين at i=1) and «خمسة» (خمست 4 ≤ 6, مست at i=1) pass.

Implementation anchors:
- Insert guard block in `:goto_3` loop after `if-ltz v1, :cond_7` (:1181,
  .line 219) and before NEAREST check (.line 222), or merged with it: any reject
  branches to the existing advance code (.line 223, :1217: `add-int/lit8 v1, v1, 0x1` +
  `indexOf` + `goto :goto_3`). At that point v9=Entry, v1=i, v7=blanked
  StringBuilder, p1=original text, v0=found list, v8=iterator.
- `.locals 10` → 12: v10 = closeFlag tri-state (-1 unknown / 0 / 1, computed
  lazily once per scanInternal, only if an OPEN_* candidate appears),
  v11 = scratch (formLen/tail). All v0-v9 are live in the loop; do not reuse.
- `hasCloseVerb` is `private static` (fix/TaughtFuzzy.smali:4552) — change to
  `public static` (one word). RegistryMatcher already depends on TaughtFuzzy
  (`match()` :1386 calls `choose`). Input is phoneme-normalized text;
  `closeVerbIndex` (:4005) prefix checks (اقفل/قفل/اغلق/غلق/تغلق/اكفل/فلعلي
  within first 8 chars) survive phoneme normalization; its fuzzy-head fallback
  costs ≤2 scoreForm, once per scan, only when an OPEN_* form substring-matches.
- WAKE_* forms (len ≥4) untouched — `fixWakeMatch`→`matchAll`
  (service/ListeningService.smali:1468) unaffected.

### 3.3 Replica verification (guarded scan vs 1.0.8 scan)

Fixed: اقفل الكاميرا OPEN_CAMERA→none; قفلعليكبرس كبر→none;
ءفتحعليكسبس/اكسبريس كس=NUM_9→none (taught flex still opens);
هاتخمسهكيلوسكر/عاوزخمسهجنيه مست→none; روحعليالمدرسه ست→none;
خمسهوعشرين شرين→none; ستين NUM_6(ست)→none (pre-existing wrong dispatch;
flex number scoring may still catch ستين~سكين — verify in gate).
Preserved: افتح الكاميرا/كاميرا→OPEN_CAMERA; افتح النوت/نوت→OPEN_NOTES;
خمسة→NUM_5, عشرين→NUM_20, كس→NUM_9, مست→NUM_5, ستت/ستة→NUM_6, خمسين→NUM_50,
ستين→(none, above), عشرة→NUM_10, اربعة→NUM_4, سبعة→NUM_7, تمانية→NUM_8,
تلاتين/اربعين, يا بطل→WAKE_BATAL, taught exact افتح على اكسبريس.

### 3.4 Risks

- Chained «اقفل على اكسبريس وافتح الكاميرا» in one breath: OPEN_CAMERA blocked,
  close wins. Acceptable; chaining already broken by latch (diagnosis #5).
- Number spoken inside a longer command («حط خمسة» in grid/label mode): NUM_
  substring path blocked when text long; flex `scoreNumbers` channel in choose
  (threshold 0.85 + margin) remains the route. Gate must include a grid-number
  case to confirm no regression there.
- Guard runs on every registry candidate match (≤47 forms, substring search) —
  negligible vs scoreForm counts; hasCloseVerb lazy-cached per scan.

---

## 4. (d) Latency cuts

### 4.1 Where the calls are — «ءرجعلخمف» (~1,274 audit / 1,283 replica)

`scorePhrases` (fix/TaughtFuzzy.smali:7600, `.locals 24`): 89 rows, base
scoreForm each (length-filtered .line 928), then variant scan trigger
(.line 931): `isKeyPhrase(code) && inputLen>=5 && 0.45<=base<0.95`
(constants `0x3fdccccccccccccd`=0.45, `0x3fee666666666666`=0.95, cap
`const/16 v10, 0x80`=128 via `expectedFor` :4221). Triggered rows for
«ءرجعلخمف»: **5, all ACTION:BACK** (ارجع للخلف/للخمس/للخمف/رجع خمس base 0.500,
ارجع خمس 0.494) × 128 = **640 scoreForm** + 640 variantPenalty Levenshtein
(:8688). PHRASES order (clinit :381-445): ارجع للخلف first, then ارجع,
ارجع للخمس, ارجع للخمف, رجع خمس, ارجع خمس. First row's variant scan alone
reaches exact form ءرجعلخمف at variant idx 47 → whole 1.0 → final 0.95.
The other 4 scans (512 calls) cannot change the outcome.
«ارجعل» (~1,467): 7 triggered rows, 833 variant calls (BACK×6 incl. ارجع
base 0.881/65 variants + MEDIA_REW ارجع شويه لورا 0.634/128).

`scoreDerivedClose` (:6011, `.locals 22`): `inputs(p0)` (:4689) rebuilt inside
loops at :6389 (per candidate form, .line 847) and :6621 (per expected variant,
.line 867) — ~264 rebuilds/entry, each re-normalizing 25 echo prefixes +
stripWake (clone/sort/normalize WAKE_PREFIXES) + stripOpen. `scoreEntry`
(:6875) already hoists `inputs()` once (:7113, .line 748) — copy that pattern.

### 4.2 Patch D1 — per-code variant-scan dedupe in scorePhrases

Single-pass, no restructure: track codes already variant-scanned this call with
their resulting score. Skip a row's variant scan iff same code was scanned and
that scan's resulting score ≥0.80 (already early-fireable; a synonym scan could
only raise an already-firing score) **or** scanned base ≥ this base + 0.10.
Otherwise scan (and record/update). Fail-open: tracking array full → scan.

- Registers: `.locals 24` → 28. New: v24=`String[16]` scanned codes,
  v25=`double[16]` resulting scores, v26=count, v27=scratch/index.
  (v20/v23 currently unused but do not rely on that across the whole method —
  bump locals; p0 shifts symbolically, all p0 refs are symbolic/`invoke-range {p0..p0}`.)
- Insert check at trigger site .line 931, after base score v8 and isKeyPhrase,
  before `expectedFor` call; on skip branch to `:cond_5` (.line 943 whole-0.05
  cap + best-hit update) so the row's base score still competes.
- Record after variant loop exits (`:cond_5` entry from `:goto_1` exhaustion):
  store code (`aget-object v6, 1`) + v8.score. Note v6/v7/v8 live ranges:
  v6=row, v7=normalized phrase, v8=best Scored for row, v18=tokens,
  v19=0.05, v21=variant iterator. The dedupe arrays must not be touched by the
  variant loop body (:goto_1) — it writes v9-v17.
- Effect «ءرجعلخمف»: scan ارجع للخلف only (result 0.95 ≥0.80 → skip other 4
  BACK rows): 640→128, **−512**. «ارجعل»: للخلف scanned (0.699 <0.80, base
  0.699), ارجع base 0.881 > 0.699−0.10 → scanned (65), remaining BACK rows
  base ≤0.684, scanned-best base 0.881 ≥ base+0.10 → skipped; MEDIA_REW
  different code → scanned (128). 833→321, **−512**. Result unchanged
  (BACK 0.881; MEDIA_REW rival scan preserved).

### 4.3 Patch D2 — exact-variant early exit + penalty skip (variant loop :goto_1)

- After scoring a variant (v10=Scored, .line 934-938): if `v10.whole >= 0.999`
  the row cannot improve beyond the whole−0.05 cap (0.95); break to `:cond_5`
  after applying the .line 936-938 adjustments to v8. «ءرجعلخمف» first row:
  exact variant at idx 47 → scans 48 not 128, **−80 more**.
  (Check Scored fields: fix/FlexMatch$Scored.smali — score/whole/tail/coverage/
  form/windowEnd, all public.)
- Skip `variantPenalty` (:8688) when `v10.score <= v8.score` before penalty —
  penalty is ≥0, so it cannot make the variant win. Saves roughly half the
  ~1,150 Levenshtein calls in the back case; zero scoreForm change, zero
  behaviour change. Branch-polarity audit mandatory (AGENTS.md lesson).

### 4.4 Patch D3 — hoist inputs() in scoreDerivedClose

- Compute once before candidate-form loop: at `:cond_a` (.line 844, after verb
  forms built, before `invoke-interface {v8}, List->iterator` .line 846):
  `inputs(p0)` → new register. `.locals 22` → 23, use v22 for the list
  (v0-v21 all used somewhere in method; p0/p1 symbolic). Wait: with .locals 23,
  v22 is the new local and p0=v23 — every existing `p0`/`p1` reference is
  symbolic, and there is no hard-coded v22/v23 reference in the method today
  (max v21) — verify by grep before building.
- Replace both in-loop calls (:6389 .line 847, :6621 .line 867) with
  `move-object v13, v22` then iterator as today. `inputs()` is pure
  (reads only p0 + static prefix tables; returns fresh list, callers only
  iterate) — hoisting is behaviour-identical. 264 → 1 rebuild per entry;
  with N taught app entries, saves ~263×N rebuilds per partial.
- Same optional early exit as D2 in derived-close expected loop (:goto_7,
  .line 864-876): break when best score ≥0.92 (the loop is only entered when
  best <0.92, .line 862). Do **not** cap derived-close variants below 256:
  field close margin is 0.711 vs 0.70 early line; the winning variant position
  for his forms is unknown.

### 4.5 Estimated scoreForm reduction, «ءرجعلخمف» (1 taught entry)

| | scoreForm/choose | Δ |
|---|---|---|
| 1.0.8 (audit replica) | ~1,274 | — |
| + D1 per-code dedupe | ~762 | −512 (−40%) |
| + D2 exact-variant exit | **~682** | −592 (−46%) |
| + D3 inputs hoist | ~682 (scoreForm unchanged; ~263 inputs() rebuilds + ~640→~48 variantPenalty in phrase loop removed) | alloc/CPU only |
| + (a) cache | DB/JSON 2×/partial → 0 | I/O |

«ارجعل»: ~1,467 → ~955 (−35%, D1 only; no exact variant to exit on).
Remaining floor after D1-D3 is taught entry + derived-close expected scans
(~524/entry when score <0.92) + 89 phrase bases + wake/numbers (~21) — i.e.
cost now scales with taught entries, not key-phrase synonyms. At 10 taught
entries the matcher is still heavy on the audio thread; that is the
off-thread/single-match item in the diagnosis plan, not solvable by gating
without risking the 0.711 close margin.

### 4.6 Risks

- D1 order dependence: PHRASES order decides which synonym scans first. If a
  future table edit puts a weak synonym first with result ≥0.80 but a later
  synonym would reach 0.95, we ship the 0.80 — still fires, margin vs taught
  rival shrinks. Gate: field 14 + negatives 44 must be re-run on replica with
  D1/D2 simulated before building; any dispatch change = stop.
- D1 skip condition uses resulting score ≥0.80 — for kind `call`/`phrase`
  early-fire line is 0.80, pass line 0.76/0.78; a 0.80 result is safe. Do not
  lower to 0.78 without re-checking phrase-vs-taught +0.05 arbitration.
- Register-type audit on every touched method (choose, scoreDerivedClose,
  scorePhrases, scanInternal, TaughtStore wrappers) + ART verifier pass —
  per AGENTS.md VerifyError/branch-polarity lessons. `.locals` bumps shift p-reg
  numbering; confirm no hard-coded register equals old p0 index in each method.

---

## 5. Suggested gate additions for 1.0.9 (matcher-specific)

1. Replica with (b)+(c)+(d) simulated: field 14/14, negatives 44 → zero false
   dispatch (اقفل الكاميرا, NUM_5/6/20 shop cases now none), hangup اقفلها/
   ءقفلتا still CALL_HANGUP, اقفلتاعليكسبريس → CLOSE.
2. Call-count budget: «ءرجعلخمف» ≤700 scoreForm, «ارجعل» ≤1,000, inputs()
   rebuilds ≤2/choose (1 entry + 1 derived-close), DB queries 0/partial after
   warm cache; save/delete/edit via UI then immediate voice command reflects it.
3. Grid-number case (NUM_ inside longer utterance) and «افتح النوت» /
   «افتح الكاميرا» / solo numbers خمسة/عشرين/كس/ستت regression.
4. Bytecode verifier on all touched classes; branch-polarity audit of new
   guard/dedupe branches against this design, line by line.
