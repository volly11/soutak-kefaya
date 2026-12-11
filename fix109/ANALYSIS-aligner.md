# ANALYSIS — «صوتك كفاية» 1.0.9 patch design (StreamAligner / ListeningService / MisbarEngine)

Date: 2026-12-11. Analysis only — no build/upload/user contact.
Base: `tree-1.0.8/` smali (963-line `fix/StreamAligner.smali`,
`service/ListeningService.smali`, `engine/MisbarEngine.smali`),
`DIAGNOSIS-1.0.8-resume.md`, `resume108/AUDIT-code.md`.
Partial-sequence scores below were run on the faithful replica
`resume108/matcher_test.py` (1 taught entry «افتح على اكسبريس»).

## 0. Current-state map (facts the patches rely on)

- **Thread:** everything is inline on one plain `Thread("soutak-listen")`
  (created in `resumeListening`, no `setThreadPriority` anywhere):
  `AudioRecord.read` 1600 samples/100 ms → high-pass → `EnergyGate` →
  `fixBufferAppend` (box samples into `utterance`, then
  `StreamAligner.onAudio` = `engine.feed` + `pollText` + full
  `matcher.match` + early-fire gate) → on fire, `handleRecognized`
  (re-match + `CommandRouter.route` + action) — all before the next read.
  Idle chunks: `fixBufferAppendIfStarted` (only if `utterance` non-empty)
  + `fixMaybeFlushUtterance` (700 ms silence, ≥8000 samples,
  `transcribeOnce` re-decode, engine lock held). `mainHandler` is UI only.
  Sherpa decode itself uses 2 internal threads (`NUM_THREADS=2`).
- **`MisbarEngine.pollText()Ljava/lang/String;`** (`.locals 5`, synchronized):
  returns **delta** `text.substring(lastPolledText.length())` if
  `text.startsWith(lastPolledText)`, else the **whole** text (CTC revision);
  `lastPolledText` always updated. Only caller in the whole dex is
  `StreamAligner.onAudio` (2 sites: latched path, normal path).
  `startStream`/`stopStream` reset `lastPolledText=""`.
- **`StreamAligner.onAudio(MisbarEngine,RegistryMatcher,I[SI)Ljava/lang/String;`**
  (`.locals 11`, params p0=engine p1=matcher p2=mode p3=samples p4=len;
  modes 0=WAKE 1=COMMAND 2=DICTATION). Returns null / `"\u0000LATCH"` /
  fired cumulative text. Register facts used below:
  - `v10` is **never used** in `onAudio` (grep-verified) — free stash slot.
  - `p1` (MatchResult) is clobbered in every gate branch (boolean /
    matchedForm / score), `p3` (command) is clobbered by wide score in
    taught/phrase branches. Anything needed at fire time must be stashed
    or re-read from the MatchResult.
  - `v5/v6` = `now` (currentTimeMillis) from `:cond_10` on; `v7/v8`=0.8,
    `v9/v10`=0.7 constants loaded at `:cond_11`; `v3`=1, `v4`=0 booleans.
  - Cumulative append happens twice: latched path (.line 99–100) and
    normal path (.line 116–118, incl. 120-char tail cap), both
    `cumulativeNorm += FlexMatch.normalize(delta)`.
  - Match only when cumulative changed and length ≥3 (`:cond_d`);
    unchanged cumulative returns null at `:goto_d`.
  - Fire sites (3): `const-string p1, "call-early"` (wake mode, kind=call,
    score ≥0.70), `"wake-early"` (WAKE_ command, len ≥4, score ≥0.80),
    `"command-early:"` at `:goto_c` after gate boolean `v4`.
  - `fire(String,String,J,String)String` (private, `.locals 2`) sets
    `lastFireNorm/lastFireAtMs`, clears `lastPartialNorm/cumulativeNorm`,
    sets `latched=true, latchQuietChunks=0`, logs `"stream fire "`.
  - Latch release: `now-lastFireAtMs > 0x9c4` (2500 ms, unique anchor
    `const-wide/16 v7, 0x9c4`) or 8 quiet chunks RMS<300
    (`const/16 v0, 0x8`, unique in file). Latched chunks still
    feed/poll/append cumulative; return `LATCH` only if chunk quiet,
    else null.
  - Mode transition WAKE→COMMAND (.line 72–76) clears
    latch + cumulative + lastPartial. `reset()` clears
    lastPartial/cumulative/latch/quiet (not `lastMode`, not `lastFire*`).
- **`ListeningService.fixBufferAppend([SI)V`** (`.locals 6`): appends
  samples to `utterance` **before** `onAudio`; on `LATCH` clears
  `utterance`; on fired text clears `utterance` then
  `handleRecognized(text, elapsedRealtime)`. So utterance *is* already
  cleared on the fire chunk — the re-execution vector is post-fire tail
  chunks appended afterwards (see §5).
- **`handleRecognized(String;J)V`** (`.locals 5`, p1=text p2/p3=now):
  echo-only guard (COMMAND), identical-text dedupe <2000 ms
  (`const-wide/16 v2, 0x7d0`), `p2 = PhonemeNormalizer.normalize(p1)`,
  `setHeard(p1)`, then **re-match** `matcher.match(p2)` at `:cond_3`,
  miss path (`ma_fahemtesh`), WAKE_ path (`onWake`, clip `jahez`,
  mode=COMMAND, **no stream reset**), command path
  (`findLearned(matchedForm)`, `allowInWake` gate if not COMMAND,
  `router.route(result, p2)`, mode=WAKE, `fixResetStream()`).
  Call sites: exactly 3 — `fixBufferAppend` (fire), `fixMaybeFlushUtterance`
  ×2 (wake-remainder branch, plain flush branch).
  Note the re-match input differs from the stream match input:
  stream matched `cumulativeNorm` (FlexMatch-normalized); re-match runs
  `scan(PhonemeNormalizer.normalize(cumulativeNorm))` + `choose` — scan
  substring results can diverge. Passing the stream result through (§2)
  removes that divergence as a side benefit.
- **`fixResetStream()`** = `StreamAligner.reset()` + engine
  stop/start stream. Called after every routed command and every miss.
- **TaughtFuzzy side-channel:** `public static volatile lastKind/lastScore/
  lastTail/lastWindowEnd/lastUnderstood(+AtMs)`, written only via
  `setLast(String;DDI)V` (15 call sites in `choose`) + `setUnderstood`.
  **No runner-up is exported.** Inside `choose`, best/second taught
  `Candidate`s exist (loop before `scoreWake`), and after
  `scorePhrases` (smali line 2207, `.line 441`) registers hold
  v10=best Candidate, v4=wake `Scored`, v6=number `NumberHit`,
  v7=phrase `PhraseHit`, v2=stripped input — but `scorePhrases` returns
  only the single best phrase, so a true cross-family runner-up
  (e.g. BACK vs MEDIA_REW phrase scores) is **not computed anywhere**.
  `choose` callers: only `RegistryMatcher.match`. `match` callers:
  StreamAligner, `handleRecognized`, flush wake-remainder;
  `fixWakeMatch` uses `matchAll`+`TaughtFuzzy.wakeMatch`. All loop thread.

### Replica evidence for §3 (partial sequences, early-fire = current rules)

```
ارجع      -> ACTION:BACK  phrase 1.000 early      ارجعل    -> BACK 0.881 early
ارجتش     -> none         (REW path: BACK dies)   ارجتشويت -> MEDIA_REW 0.836 early
ارجعلورا  -> SWIPE_BACK 0.950 early               ارجعللخلف-> BACK 0.950 early (form ارجعلخلف)
اقفلتا / اقفلتاعلي / اقفلتاعليكبرس -> CALL_HANGUP call 0.950 early (hangup-prefix)
قفلعليكبرس-> CLOSE:pkg close 0.711 tail 0.707 early (margin over 0.70 = 0.011)
شغل / شغلال / اظهر / اظهرال / مرر / وقف / اطفي -> none (no bare phrase, no prefix fire)
يابط      -> WAKE_BATAL built-in 1.000 (wake fires before final ل — intended)
افتحعلياكسبريس -> taught 1.000 early
```

Conclusions: the prefix trap is essentially **BACK-only** among phrases
(bare «ارجع» exists; شغل/اطفي/اظهر/مرر/وقف/افتح have no bare form and
don't fire on prefix; CLOSE_FOREGROUND/REPEAT_LAST already excluded).
Margin would not help BACK: at «ارجع» the runner-up taught score is
0.131 and the MEDIA_REW phrase score isn't even computed — margin is
huge while the answer is still wrong. **Prefix-hold + stability is the
fix; margin export is not worth its risk in 1.0.9** (see §3.4).

---

## 1. Cumulative-text duplication — replace, don't append

### Design
Make `pollText` return the **full** current text always, and make
StreamAligner derive cumulative as `normalize(full)` minus a consumed
**base prefix**. Base = full text already consumed by a wake fire /
mode transition, so wake+command in one breath still yields only the
command part (engine stream is not reset on wake).

### Patch 1a — `MisbarEngine.pollText`
Anchor: `const-string v2, "substring(...)"` block (.line 199–206).
Replace the whole delta computation between `:cond_2` and `:goto_0`:

```smali
    :cond_2
    :try_start_4
    move-object v1, v0          # v1 = full text (was: delta-or-whole)
    :goto_0
    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;
```
(deleted: `startsWith$default`, `substring`, `checkNotNullExpressionValue`,
`:cond_3 move-object v1, v0`.) Try/catch structure unchanged;
`lastPolledText` still maintained (start/stop reset it; now informational).
Safe because StreamAligner is the only caller. Dictation does not use
this engine path (`handleDictationChunk` only buffers; `ArabicDictation`
has its own recognizer).

### Patch 1b — `StreamAligner` base-prefix replace
New fields + clinit init (`v0=""` already loaded there):
```smali
.field private static baseNorm:Ljava/lang/String;
.field private static lastFullNorm:Ljava/lang/String;
```
New helper (replaces both append blocks):
```smali
.method private static applyFullText(Ljava/lang/String;)V
    .locals 4
    if-eqz p0, :apply_done
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFullNorm:Ljava/lang/String;
    sget-object v1, Lcom/ousha/voiceaccess/fix/StreamAligner;->baseNorm:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :apply_whole
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v1
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :apply_whole
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 0x78
    if-le v1, v2, :apply_store
    sub-int/2addr v1, v2
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    :apply_store
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;
    :apply_done
    return-void
.end method
```
(`baseNorm=""` → startsWith true → substring(0), no special case.
Branch polarity: `if-eqz v2` = not-prefix → whole; `if-le` = within cap → store.)

Replace latched append block (.line 99–100, first
`sget-object p2, ...cumulativeNorm` + StringBuilder) with:
```smali
    :cond_9-pre  (keep existing :cond_9 label placement)
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/StreamAligner;->applyFullText(Ljava/lang/String;)V
```
i.e. keep `if-eqz p0, :cond_9` guard, delete StringBuilder append.
Replace normal append+cap block (.line 116–118) the same way, keeping
`:cond_d` (sget cumulative → p0) as the next instruction.

Set base at the three consumption points:
1. **`fire()`** — after cumulative clear, before latch set:
   ```smali
   sget-object p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFullNorm:Ljava/lang/String;
   sput-object p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->baseNorm:Ljava/lang/String;
   ```
   (p2 is free there: long param already stored, then reused as "".)
   Post-fire tail then accumulates as cumulative-minus-fired-text,
   same semantics as today's append-after-clear.
2. **WAKE→COMMAND transition** (.line 73–76 block): insert
   ```smali
   sget-object v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFullNorm:Ljava/lang/String;
   sput-object v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->baseNorm:Ljava/lang/String;
   ```
   (v2 = old lastMode, dead at that point.) Wake text consumed even
   though stream keeps running.
3. **`reset()`** — clear both (insert before `const/4 v0, 0x0`, v0=""):
   ```smali
   sput-object v0, ...StreamAligner;->baseNorm:Ljava/lang/String;
   sput-object v0, ...StreamAligner;->lastFullNorm:Ljava/lang/String;
   ```
   Stream restart ⇒ full text starts fresh ⇒ base must be empty.

### Why this is correct / risks
- Revision «ارجعللخلف ← ءرجعللخمف»: cumulative replaced wholesale,
  BACK stays 0.950 instead of duplicated garbage. Normalization now
  applies to full text (cross-boundary repeat-dedupe correct; before,
  per-delta normalize left «لل» seams that only `choose` re-normalized).
- Long wake-mode shop talk: `normalize(full)` per chunk is O(len);
  full resets every 60 s idle (`fixMaybeResetStream`) and cumulative
  stays tail-capped at 120. Trivial vs matcher cost.
- Revision *before* the base boundary (wake text itself revised after
  wake fire): `startsWith(base)` fails → cumulative = whole capped
  text, may contain wake+command. `choose` strips wake/echo prefixes;
  residual risk is StreamAligner command-branch rejecting a `WAKE_`
  result for that partial — next partial usually recovers, flush is
  backstop. Gate-test wake+command one-breath with a revision.
- Rejected alternative: heuristic revision detection in StreamAligner
  without changing pollText — delta vs whole is indistinguishable there.
  Rejected: new `pollFullText()` method — leaves dead pollText, more code.

---

## 2. Single match pass — pass MatchResult from fire to handleRecognized

### Options assessed
- **A. Static holder + `handleRecognized` signature change (recommended).**
  `onAudio` signature/return unchanged (LATCH sentinel + fired text still
  needed for dedupe/setHeard/route-text). Result rides a static holder
  set at the fire sites, consumed+cleared by `fixBufferAppend`, passed
  explicitly into `handleRecognized(String;JMatchResult)V` (private,
  3 call sites). Flush sites pass null ⇒ old re-match path untouched.
- **B. Static holder only, no signature change** (handleRecognized reads
  + clears holder at entry). Works same-thread, but stale-result risk if
  any early return happens before consumption, and hidden coupling.
  Acceptable fallback; A is barely more code and explicit.
- **C. Change `onAudio` return type** to a holder object. Rejected: new
  class file, LATCH sentinel redesign, text still needed separately.

### Patch 2a — StreamAligner holder + stash
```smali
.field public static volatile pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
```
Stash result in free `v10` right after match, anchor `:cond_f`
(match non-null, before `getCommand`):
```smali
    :cond_f
    move-object v10, p1
    invoke-virtual {p1}, ...RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;
```
At each of the 3 fire sites, one instruction before the `fire(...)`
invoke (anchors `"call-early"`, `"wake-early"`, `"command-early:"`):
```smali
    sput-object v10, Lcom/ousha/voiceaccess/fix/StreamAligner;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
```
(Not a new `fire` parameter: `invoke-static {p0,p0,v5,v6,p1,v10}` is
6 registers — exceeds 35c format's 5; range form can't express the
duplicate p0. Sput-before-fire avoids register reshuffling at 3 sites.)
Also clear in `reset()` for hygiene (consumption happens before
handleRecognized, so this only mops up exception paths).

### Patch 2b — `fixBufferAppend` consume + pass
Anchor: `:cond_3` block (utterance clear → elapsedRealtime → handle).
```smali
    :cond_3
    iget-object v1, p0, ...ListeningService;->utterance:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    sget-object v3, Lcom/ousha/voiceaccess/fix/StreamAligner;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    const/4 v4, 0x0
    sput-object v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v1
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V
```
(5 registers exactly — legal 35c. v3/v4 free in `.locals 6` here:
v3 was mode-compare, v4 mode int, both dead after onAudio returns.)
Optional hygiene: clear pendingResult in LATCH branch and null branch
(`:cond_4`) too — fire is the only setter and always returns text, so
this only covers a throw inside fire's logging.

### Patch 2c — `handleRecognized` signature + skip re-match
Change declaration to
`.method private final handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V`
(new param p4; `.locals 5` unchanged). Insert at `:cond_2`
(after `setHeard`, before matcher load; anchor
`iget-object p1, p0, ...ListeningService;->matcher`):
```smali
    :cond_2
    if-eqz p4, :cond_2b
    move-object p1, p4
    const-string v0, "ma_fahemtesh"
    const/4 p3, 0x0
    goto :cond_a
    :cond_2b
    iget-object p1, p0, ...ListeningService;->matcher:...
```
Why each line: `:cond_a` expects `p1`=result, `v0`="ma_fahemtesh"
(used if SoutakService null), `p3`=null (arg to `startsWith$default`
and `findLearned` holder) — all three are set on the skipped path
(`const-string v0` at .line 587, `const/4 p3, 0x0` after matcher load).
`p2` (PhonemeNormalizer text) is computed before `:cond_2` and still
passed to `router.route(p1, p2)` — identical to today.
Branch polarity: `if-eqz p4` = no precomputed result → old path.

Flush call sites pass null:
- Wake-remainder site (anchor first `handleRecognized` invoke in
  `fixMaybeFlushUtterance`, currently `{p0, v0, p1, p2}`): insert
  `const/4 v3, 0x0` before, invoke `{p0, v0, p1, p2, v3}` (v3 dead:
  was WAKE_ boolean, reloaded after).
- Plain flush site (`:cond_1`): same with v3 (dead there).

### Effect / risks
- Fired command: matcher runs **once** (stream) instead of twice;
  also `learnedForms()` DB+JSON drops from 2× to 1× per fire on this
  path (`findLearned` remains). Result executed is exactly the result
  that passed the early-fire gate — no scan-divergence surprises.
- Wake fire: same single-pass; WAKE_ branch unchanged.
- Risk: none semantic beyond above; `MatchResult` is immutable
  (command/matchedForm/length finals). Verify no other
  `handleRecognized` callers via grep after patch (must be exactly 3).

---

## 3. Early-fire stability + prefix-hold (command mode only)

Wake early-fire untouched (works first-try; يابط firing is intended).
Call kind gated separately (§3.3). Everything else in command mode
goes through a **pending** state: first passing partial is held;
fire on (a) next *changed* partial confirming same command, or
(b) N unchanged chunks (speech ended / paused). This also fixes the
final-form problem: close «قفلعليكبرس» 0.711 may first pass on the
last partial — unchanged-release fires it ~200 ms later instead of
falling to 700 ms flush + re-decode.

### 3.1 State
```smali
.field private static pendingMatch:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
.field private static pendingCmd:Ljava/lang/String;
.field private static pendingNorm:Ljava/lang/String;
.field private static pendingHold:I      # unchanged chunks required
.field private static pendingStable:I    # unchanged chunks seen
.field public static volatile callActive:Z   # §3.3, set by ListeningService
.method private static clearPending()V
    .locals 1
    const/4 v0, 0x0
    sput-object v0, ...StreamAligner;->pendingMatch:...
    sput-object v0, ...StreamAligner;->pendingCmd:Ljava/lang/String;
    sput-object v0, ...StreamAligner;->pendingNorm:Ljava/lang/String;
    sput v0, ...StreamAligner;->pendingHold:I
    sput v0, ...StreamAligner;->pendingStable:I
    return-void
.end method
```
Clear pending in: `reset()`, WAKE→COMMAND transition, `fire()`
(any fire supersedes), match-null / command-null returns
(.line 126/128), gate-fail at `:goto_c` (v4==0 — partial changed and
no longer passes; stale pending must not fire later).

### 3.2 Gate insertion at `:goto_c`
Current: `if-nez v4, :cond_26` → build "command-early:"+kind → fire;
else return null. Replace with (p0=cumulative, p2=kind, v10=result,
v5/v6=now; command/matchedForm re-read from v10 since p3/p1 clobbered):
```smali
    :goto_c
    if-nez v4, :cond_26
    invoke-static {}, ...StreamAligner;->clearPending()V
    return-object v1
    :cond_26
    invoke-virtual {v10}, ...MatchResult;->getCommand()Ljava/lang/String;
    move-result-object p3
    # --- call kind: never early-fire without a call (§3.3) ---
    const-string v2, "call"
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :gate_not_call
    sget-boolean v2, ...StreamAligner;->callActive:Z
    if-nez v2, :gate_fire_now        # in call: hangup/answer immediate
    invoke-static {}, ...StreamAligner;->clearPending()V
    return-object v1                  # flush + allowInWake decide later
    :gate_not_call
    # --- prefix-hold: BACK from bare «ارجع» form ---
    const/4 v2, 0x2                   # default hold = 2 unchanged chunks
    const-string v7, "ACTION:BACK"
    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :gate_hold_set
    invoke-virtual {v10}, ...MatchResult;->getMatchedForm()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v7
    const/4 v8, 0x5
    if-gt v7, v8, :gate_hold_set      # form longer than ارجع/ءرجع: no hold
    invoke-virtual {p0}, Ljava/lang/String;->length()I
    move-result v7
    const/4 v8, 0x6
    if-gt v7, v8, :gate_hold_set      # already grew past ارجعل: no hold
    const/4 v2, 0x4                   # prefix-hold: 4 unchanged, no changed-confirm
    :gate_hold_set
    # --- exempt: exact taught/built-in, long form, high score ---
    sget-wide v7, ...TaughtFuzzy;->lastScore:D
    const-wide v9, 0x3fee666666666666L    # 0.92
    cmpl-double v7, v7, v9
    if-ltz v7, :gate_pending
    invoke-virtual {v10}, ...MatchResult;->getMatchedForm()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v7
    const/4 v8, 0x6
    if-lt v7, v8, :gate_pending
    const-string v7, "taught"
    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :gate_fire_now
    const-string v7, "taught-exact"
    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :gate_fire_now
    const-string v7, "built-in"
    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :gate_pending
    :gate_fire_now
    sput-object v10, ...StreamAligner;->pendingResult:...
    invoke-static {}, ...StreamAligner;->clearPending()V
    # fall into existing :cond_26 fire block (command-early:+p2)
    ... existing StringBuilder + fire(p0,p0,v5,v6,why) ...
    :gate_pending
    # changed-partial confirmation (not for prefix-hold v2==4)
    const/4 v7, 0x4
    if-eq v2, v7, :gate_store
    sget-object v7, ...StreamAligner;->pendingCmd:Ljava/lang/String;
    if-eqz v7, :gate_store
    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :gate_fire_now         # same command, new partial: confirmed
    :gate_store
    sput-object v10, ...StreamAligner;->pendingMatch:...
    sput-object p3, ...StreamAligner;->pendingCmd:Ljava/lang/String;
    sput-object p0, ...StreamAligner;->pendingNorm:Ljava/lang/String;
    sput v2, ...StreamAligner;->pendingHold:I
    const/4 v7, 0x0
    sput v7, ...StreamAligner;->pendingStable:I
    return-object v1
```
Register audit at `:goto_c`: v2 was "WAKE_"/kind-string scratch (dead),
v7/v8/v9 were 0.8/0.7 constants (dead after gate), v10=result stash,
p3 free (was score wide), p0=cumulative, p2=kind, v1=null, v5/v6=now.
All types: v2/v7/v8 ints or Strings per branch — never mixed live
across a join (v7 String→int→String sequential, verifier-safe as each
assignment precedes use on every path; at `:gate_hold_set` v2:int on
all paths). **This block is the highest VerifyError risk in 1.0.9 —
run the bytecode verifier gate on StreamAligner and audit polarity
line-by-line** (house rules: branch-polarity + register-type audit).

Behaviour check vs replica:
- «ارجع للخلف»: ارجع→pending(hold4); ارجعل→still prefix-hold, re-store;
  ارجعللخل (len7, form ارجعلخلق len8)→no hold, pendingCmd==BACK but
  hold was 4 on *stored* pending… confirmation check uses current
  v2=2, so fires here. Good — before word ends.
- Bare «ارجع»: pending, 4 unchanged chunks (400 ms) → fire BACK.
- «ارجع شويه لورا»: ارجع→pending; ارجتش→match none → clearPending;
  ارجتشويت→MEDIA_REW pending(2); unchanged×2 or next partial → fire.
  BACK never executes. 
- «ارجع لورا»: ارجع/ارجعل pending-hold; ارجعلورا→SWIPE_BACK pending
  (cmd changed, re-store); release on unchanged×2. BACK never executes.
- Close 0.711 final partial: pending(2) → +200 ms fire. Taught open
  exact 1.0 form len14: exempt, immediate (no regression on the
  command that works). Phrase 0.95 «ارجعللخمف» form len8: pending(2),
  confirmed by next partial or +200 ms.
- Cost: +100–200 ms typical, +400 ms bare-ارجع. Still ≪ flush path.

### 3.3 Pending release on unchanged chunks
Anchor: `:cond_d` length/equals check — currently
`if-eqz p3, :cond_e` (changed) else `goto/16 :goto_d` (return null).
Replace the unchanged return with release check (p0=cumulative,
p2=mode; v1=null, v3=1, v4=0):
```smali
    # unchanged cumulative:
    sget-object p3, ...StreamAligner;->pendingMatch:...
    if-eqz p3, :goto_d
    const/4 p4, 0x1
    if-ne p2, p4, :goto_d             # command mode only
    sget p3, ...StreamAligner;->pendingStable:I
    add-int/lit8 p3, p3, 0x1
    sput p3, ...StreamAligner;->pendingStable:I
    sget p4, ...StreamAligner;->pendingHold:I
    if-lt p3, p4, :goto_d
    # release: dedupe vs last fire (same rule as :cond_10)
    sget-object p3, ...StreamAligner;->pendingNorm:Ljava/lang/String;
    sget-object p4, ...StreamAligner;->lastFireNorm:Ljava/lang/String;
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p4
    if-eqz p4, :pending_fire
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v5
    sget-wide v7, ...StreamAligner;->lastFireAtMs:J
    sub-long/2addr v5, v7
    const-wide/16 v7, 0xbb8
    cmp-long p4, v5, v7
    if-gez p4, :pending_fire
    invoke-static {}, ...StreamAligner;->clearPending()V
    return-object v1
    :pending_fire
    sget-object p4, ...StreamAligner;->pendingMatch:...
    sput-object p4, ...StreamAligner;->pendingResult:...
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v5
    const-string p4, "pending-stable"
    invoke-static {p3, p3, v5, v6, p4}, ...StreamAligner;->fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static {}, ...StreamAligner;->clearPending()V
    return-object p0
```
Note `fire()` also clearPending (add there) — then the explicit clear
after is redundant but harmless; keep only one (in fire) to reduce
sites. Unchanged chunks reach here only when `fixBufferAppend` runs:
FEED chunks, or idle chunks while `utterance` non-empty
(`fixBufferAppendIfStarted`) — true throughout a command utterance,
so release happens 200/400 ms after speech stops, before 700 ms flush.
Echo-mute chunks skip `fixBufferAppend` entirely: pending stalls
during clip mute, releases after unmute; flush stalls the same way.
Acceptable.

### 3.4 Call trap («اقفلتا») + margin verdict
- Wake-mode call-early (anchor `"call-early"`): add callActive check —
  in the `:cond_11` wake branch, after kind==call && score≥0.70,
  `sget-boolean v2, callActive; if-eqz v2, :cond_12` (fall through to
  wake check; flush + `allowInWake` still route a real ringing answer).
  Today a not-ringing اقفلتا fire clears utterance in fixBufferAppend
  and latches 2.5 s even though handleRecognized rejects it — pure loss.
- `callActive` source: add `MediaAudioGuard.isCallActive(Context)Z`
  (copy `isRinging`, change `const/4 v1,0x1 / if-ne` to `if-eqz p0`
  on callState — ringing OR offhook), set it in `fixBufferAppend`
  before onAudio (v3 dead there):
  ```smali
  invoke-static {p0}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->isCallActive(Landroid/content/Context;)Z
  move-result v3
  sput-boolean v3, Lcom/ousha/voiceaccess/fix/StreamAligner;->callActive:Z
  ```
  (p0 = ListeningService is a Context. One TelephonyManager call per
  100 ms chunk; if that worries, set it in listenLoop every chunk the
  same way — same cost. Do not cache across chunks: call state is the
  point.)
- Flush-path trap remains: command-mode flush decode «اقفلتاعليكبرس»
  (len≤18) still returns CALL_HANGUP from `choose` before close
  scoring. Optional choose-level guard (separate decision): hangup-
  prefix only if `stripEcho.length() <= 8` or no «علي» after prefix.
  Replica: اقفلتا len6 stays hangup; اقفلتاعليكبرس len12 → close
  scoring (قفلعليكبرس = CLOSE 0.711; with تا infix expect similar).
  Anchor in choose: hangup-prefix block before `setLast("call",0.95…)`
  — register audit needed there; recommend as its own gated change,
  not bundled silently.
- **Margin: skip in 1.0.9.** Runner-up not exported; phrase runner-up
  not computed; BACK trap has huge margin; taught-vs-taught ambiguity
  already guarded in choose (<0.03). Exporting `lastSecondScore` would
  need a top-2 computation inserted in `choose` (.locals 36) after
  `.line 441` plus defined semantics vs built-in 1.0 returns — high
  risk, no proven case it fixes that stability+hold doesn't.

---

## 5. Post-fire latch + flush re-execution

### What the code actually does (corrects AUDIT §5 in part)
The 2.5 s / 8-quiet latch is **mostly dead code in the main flows**:
- Command fire → route/miss → `fixResetStream()` → `reset()` sets
  `latched=false`. Next chunk is WAKE mode, unlatched.
- Wake fire → next chunk WAKE→COMMAND transition clears latch+cumulative.
- Latch only survives when `handleRecognized` early-returns:
  identical-text dedupe, echo-only in COMMAND, `allowInWake` reject
  (اقفلتا trap), or WAKE_ fired inside COMMAND mode (onWake, no reset).
  In those paths it does eat speech for up to 2.5 s in shop noise
  (RMS<300 ×8 may never happen), and latched non-quiet chunks return
  null so `utterance` keeps accumulating → flush can re-transcribe
  and execute tail audio (dedupe only blocks identical string <2 s).
- Utterance **is** cleared on the fire chunk and on LATCH returns
  (`fixBufferAppend`); it is not cleared on non-quiet latch chunks,
  and post-fire tail chunks (mode now WAKE) accumulate into a fresh
  utterance whose flush is gated by wake-match — mostly safe, except
  tail containing a wake-like form + command, or the early-return
  latch paths above where mode is still COMMAND.

So: shorten the latch (it guards real edge paths), discard latch tail
on release, and suppress WAKE-mode flush right after a fire. Do **not**
"make the latch work" after routed commands — stream reset already
provides that protection, and a live 900 ms latch after every command
would eat fast wake+command sequences.

### Patch 5a — shorten latch
- `const-wide/16 v7, 0x9c4` → `const-wide/16 v7, 0x384` (2500→900 ms).
- `const/16 v0, 0x8` (latch quiet block) → `const/16 v0, 0x4`
  (8→4 quiet chunks = 400 ms). RMS<300 unchanged.

### Patch 5b — discard tail on latch release
Timeout release block (.line 85–86, after `latched=false`):
```smali
    sget-object v0, ...StreamAligner;->lastFullNorm:Ljava/lang/String;
    sput-object v0, ...StreamAligner;->baseNorm:Ljava/lang/String;
    const-string v0, ""
    sput-object v0, ...StreamAligner;->cumulativeNorm:Ljava/lang/String;
    sput-object v0, ...StreamAligner;->lastPartialNorm:Ljava/lang/String;
    invoke-static {}, ...StreamAligner;->clearPending()V
```
(v0 dead: was cmp result. Then existing `goto :goto_2` matches the
current chunk fresh.) Quiet release block (.line 91–92): same
base/cumulative/pending discard (v0 dead: was 8). With §1 base
semantics this makes latch-period speech unmatchable after release —
intended: it was either fired-command tail or speech during a
rejected/echo fire; user repeats. Trade-off: WAKE_-in-COMMAND then
immediate command within 900 ms is discarded — same as today
(lathed = never matched), just shorter.

### Patch 5c — flush must not re-execute fired audio
Make `lastFireAtMs` public (`.field private static lastFireAtMs:J` →
`public`), and at head of `fixMaybeFlushUtterance(J)V` (after
utterance-empty check, before `CollectionsKt.toShortArray` anchor)
drop WAKE-mode flush within 1500 ms of a fire:
```smali
    iget-object v0, p0, ...ListeningService;->mode:...$Mode;
    sget-object v1, ...ListeningService$Mode;->WAKE:...$Mode;
    if-ne v0, v1, :flush_ok
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sget-wide v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 0x5dc          # 1500
    cmp-long v0, v0, v2
    if-gez v0, :flush_ok
    iget-object v0, p0, ...ListeningService;->utterance:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    return-void
    :flush_ok
    ... existing toShortArray path ...
```
Clock note: `lastFireAtMs` is currentTimeMillis; flush param p1/p2 is
elapsedRealtime — do not mix; snippet reads currentTimeMillis itself.
Registers v0–v3 free at that point (`.locals 8`). COMMAND-mode flush
(wake-fire rescue path) untouched. Genuine re-wake within 1.5 s uses
early-fire, not flush, so clearing the tail utterance is safe.

---

## 6. Moving matching off the audio thread — assessment

**What breaks if `matcher.match` runs async naively:**
1. **TaughtFuzzy side-channel** (`lastKind/lastScore/lastTail/
   lastWindowEnd/lastUnderstood`, near-miss): volatile statics written
   by `choose`, read by StreamAligner gate + banner + `hintText`.
   Coherent only if exactly one thread calls `choose`/`wakeMatch` and
   reads immediately after. Flush path (`handleRecognized` match,
   `fixWakeMatch` matchAll+wakeMatch) also calls into it — async
   stream matching + sync flush matching = interleaved side-channel,
   gate reads another utterance's kind/score. Silent wrong fires.
2. **StreamAligner statics** (cumulative/base/pending/latch/lastFire):
   plain fields, single-thread assumption. Fire decision must be
   serialized with feed/poll/mode transitions.
3. **ListeningService state**: `mode`, `utterance` ArrayList,
   `lastSpeechMs/lastHeardMs`, dedupe fields — plain, loop-owned.
   `handleRecognized`→route→accessibility actions, ClipPlayer
   (MediaPlayer), EchoGuard (synchronized, ok), CommandRouter
   pendingOptions — none designed for concurrent entry.
4. **MisbarEngine**: synchronized feed/poll/transcribeOnce/start/stop.
   Matching doesn't touch engine, so no lock held during match — but
   `transcribeOnce` on loop thread blocks feed for its whole decode;
   async match doesn't fix flush latency.
5. **TaughtStore SQLite**: `learnedForms/allRows/findLearned` query+JSON
   per call; SQLiteDatabase is internally thread-safe, UI teach
   activities write concurrently already. Async match multiplies
   concurrent queries unless cached first.
6. `VARIANT_CACHE` is a ConcurrentHashMap — the one piece already safe.

**Minimal safe design (if/when done — recommend 1.0.10, not 1.0.9):**
- Loop thread keeps: read, gate, feed, poll, applyFullText, pending/
  latch/mode state, fire decision, handleRecognized/route.
- One worker thread (`soutak-match`, single-thread executor or
  hand-rolled mailbox class `fix/MatchWorker.smali`) runs **only**
  `matcher.match(snapshot)` and captures `{seq, norm, mode, result,
  lastKind, lastScore, lastTail}` into an immutable holder
  (side-channel read on worker immediately after choose returns).
- Latest-wins mailbox: loop submits snapshot with monotonically
  increasing seq when cumulative changes and no match in flight
  (or overwrites pending snapshot); each chunk, loop polls completed
  holder non-blocking, discards if seq/norm stale vs current
  cumulative (or mode changed), else runs §3 gate on loop thread.
- Flush path must go through the same worker (submit + wait with
  timeout on loop, or accept flush match on worker and deliver) —
  otherwise side-channel incoherence returns. Simplest: flush match
  also submitted; loop blocks on it only during flush (already
  blocking on transcribeOnce there).
- Cost: +0–100 ms quantization (result applied next chunk), new class
  + thread lifecycle (start/stop with listening, no leak on
  pause/resume), seq/stale logic. Hand-written smali concurrency =
  highest-risk change in the app; needs its own gate cycle.

**Cheaper first (1.0.9 scope, in diagnosis plan §2):** single match
pass (§2 above, halves fire cost), cache learned entries in
TaughtStore (volatile list + invalidate on save/update/delete;
`learnedForms`/`findLearned` read cache — kills 2 DB+JSON per partial,
5 per fire), and only then re-measure per-partial ms on device log
before deciding async is needed. Variant-scan gating (top-1/2 base
candidates) is the other big lever but touches `scorePhrases`/
`scoreEntry` internals — separate gated change.

---

## 7. Patch order, anchors, gates, risks

Order (each independently revertible, one build):
1. §1 pollText full-text + applyFullText/base (fixes BACK death).
2. §2 pendingResult + handleRecognized signature (single match).
3. §5a/5b latch shorten + tail discard; §5c flush suppress.
4. §3 pending stability/prefix-hold/callActive (largest smali block).
5. TaughtStore cache (diagnosis §2; not detailed here).
Optional separate: choose hangup-prefix length guard (§3.4).

Grep-able anchors: `"substring(...)"` (pollText), `"stream fire "`,
`"call-early"`, `"wake-early"`, `"command-early:"`,
`const-wide/16 v7, 0x9c4`, `const/16 v0, 0x8` (StreamAligner latch),
`"\u0000LATCH"` (fixBufferAppend), `"ma_fahemtesh"` +
`iget-object p1, p0, ...->matcher` (handleRecognized),
`CollectionsKt;->toShortArray` (flush), `:cond_f` getCommand
(StreamAligner match), `:goto_c` (gate), `:cond_d` (unchanged check).

Gates before ship (per diagnosis + house rules):
- Bytecode verifier pass on every touched class (StreamAligner §3
  block especially: register types + branch polarity line-by-line).
- Replica/sim: revision sequence [ارجعللخلف ← ءرجعللخمف] fires BACK;
  ارجع/ارجع شويه لورا/ارجع لورا/bare ارجع sequences per §3.2;
  اقفلتا not-ringing no fire/no latch; close 0.711 fires via pending;
  taught open immediate; wake first-try; wake+command one breath.
- 14 field decodes, 44 negatives zero false fire, per-partial match
  ms within budget, Appetize/emulator operational pass, then his
  field verdict. No claim of success before that.

Top risks: §3 gate block register/polarity error (mitigate: verifier
+ sim sequences); pending release starvation if idle chunks stop
reaching onAudio (utterance empty — check gate FEED/idle paths in
sim); base-prefix revision edge (§1); callActive TelephonyManager
permission/state on HONOR (isRinging already uses it in production
path allowInWake, so permission posture unchanged).
