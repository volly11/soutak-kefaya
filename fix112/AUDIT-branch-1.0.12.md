# Branch-polarity + register audit — 1.0.12 touched methods

Every hand-written smali hook audited line-by-line against intent;
Fix112.java compiled (javac+d8+baksmali), not hand-written. Verifier
type-flow over tree-1.0.12: whole dex 32,410 PASS + 1 FAIL (pre-existing
untouched androidx `EditorInfoCompat.trimLongSurroundingText`, identical
in tree-1.0.11 baseline), ousha 2,067/0, Fix112 27/27, ListeningService
96/96, StreamAligner 6/6, TaughtStore 44/44, TeachAppActivity 62/62,
ActionExec 11/11, TaughtFuzzy 52/52.

## Method summary

1. **TaughtFuzzy.choose head** — `referenceMatch(p0,p1,p2)` → v35;
   `if-eqz v35, :fix112_choose_cont` (null = continue to `Fix111.preChoose`);
   non-null returns immediately. Polarity: correct — same shape as the
   Fix111 hook it sits above. v35 is a local (`.locals 36`), params
   untouched. Verified by refmargin 64/64 (matchedForm always a stored
   form verbatim) + field 14/14.
2. **ListeningService.handleRecognized cond_d** — `Fix112.allowInWake(p0,v1)`
   replaces `MediaAudioGuard.allowInWake`; `if-nez v3, :cond_e`
   (FALSE = return-void, TRUE = route). Polarity: correct — same shape
   as the replaced call. Verified by Sim112: PRE close ignored at all
   gaps, POST close dispatches at all gaps.
3. **ListeningService cond_f + one-breath flush path** — after a successful
   route: `lastPolledText = null` + `Fix112.noteRouted(command)` guarded by
   `if-eqz v0, :fix112_noclear` (route FALSE = skip clear). Polarity:
   correct — clear only on route success. The 2000 ms same-text dedupe is
   therefore cleared after every successful route, so close-after-open
   (different text) is never blocked by it, and an identical command can
   re-fire immediately. NOTE: the dedupe-clear is audit-verified only —
   the sim's repeat_open case does not exercise it (first half is a weak
   0.752 ignore, second half dispatches once via one-breath); see §5.
4. **ListeningService flush guard** — `const-wide/16 v2, 0x190` (400 ms,
   was 0x5dc = 1500 ms) at line 1123. Constant only; no branch.
5. **StreamAligner cond_24 / cond_26 — INVERTED IN patch112.py, REPAIRED
   by patch112c.py** (the audit caught it before packaging):
   - *cond_24 (first version, WRONG):* `if-nez p1, :goto_b` after
     `earlyTaughtCloseOk()` flipped the baseline truth table: patched
     proceeded ⟺ E=1 ∧ R=0, baseline proceeds ⟺ E=0. Two of four (E,R)
     cases changed vs the field-proven 1.0.11 baseline.
   - *cond_26 (first version, WRONG):* `referenceEarlyOk() → v4;
     if-nez v4, :gate_fire` fired when ref was FALSE and gated when
     TRUE — exactly backwards. (`Aligner109.gate` returns 1=fire, 0=hold,
     proven from its body: exempt/changed-partial/call+active paths
     `return v4` with v4=1; hold paths `return v1` with v1=0.)
   - *Repaired (patch112c.py, tree lines 843/872):*
     cond_24: `if-eqz p1, :fix112_check_ref; goto :goto_b;
     :fix112_check_ref referenceEarlyOk() → p1; if-eqz p1, :cond_25;
     goto :goto_b` — implements E OR R in the baseline's own v4 terms,
     identical to baseline whenever R is false.
     cond_26: `referenceEarlyOk() → v4; if-eqz v4, :fix112_call_gate;
     goto :gate_fire; :fix112_call_gate gate() → v4; if-nez v4, :gate_fire;
     return null` — bypasses the hold iff R is true, baseline gate call
     byte-for-byte identical whenever R is false.
   - *Absolute-semantics caveat (recorded, not re-litigated):* the
     baseline COMMAND branch reads inverted vs the sim's reconstructed
     polarity ("fire iff kind-specific early threshold met") and vs the
     WAKE branch. The flush path masks streaming behavior in the field,
     so 1.0.11 works either way. The repairs above are safe REGARDLESS
     of absolute semantics because they preserve the baseline exactly
     when referenceEarlyOk is false. The sim implements the intended
     (sensible) Java logic, NOT the tree smali's literal polarity — the
     sim cannot catch tree smali polarity bugs; only this audit does.
     The verifier checks types only, never polarity.
   - *Sim/tree divergence (documented):* the sim's StreamAligner had a
     WAKE-branch `referenceEarlyOk` early-fire with NO tree counterpart
     (cond_24/cond_26 are COMMAND-mode only — the mode dispatch
     `if-nez p2, :cond_16` proves WAKE mode never reaches cond_16).
     Removed from the sim; WAKE-mode reference hits reach
     handleRecognized via the flush path, where allowInWake decides.
     Removing it FIXED the sim's open_nowake (was ignored at 0.752
     partial, now dispatches at 1.000 flush) — the earlier ignore was a
     sim artifact, not tree behavior.
6. **TaughtStore.save** — straight-line chain after `mergeForms`:
   `closeLabel(p1) → p1; expandForms(p1,p2,p3) → p3`, then the original
   null checks run on the rewritten p1/p3. No branch. closeLabel returns
   the label unchanged unless closePass; expandForms returns the merged
   list + 9 generated forms (or the original list when not applicable).
   Verified by expand open n=45 / close n=42 / camera n=9.
7. **TeachAppActivity.renderTeach** — «سجّل القفل» button added
   immediately after the record button (same `UiKit.addButton` pattern,
   new lambda `renderTeach$5` → `Fix112.onCloseRecordTap`). Straight-line,
   no branch. Instruction text appended after the button.
8. **ActionExec.execute head** — `brightGate(p0,p1) → v0;
   if-eqz v0, :fix112_bright_cont; const/4 v0, 0x0; return v0`.
   brightGate returns TRUE = blocked (WRITE_SETTINGS opened, do not
   proceed), FALSE = proceed. So v0==0 (proceed) → continue, v0!=0
   (blocked) → return false. Polarity: correct. (The name reads
   backwards — brightGate answers "blocked?", not "allowed?".)
9. **Fix112.java itself** — 27 methods, compiled not hand-written;
   verifier 27/27 PASS (1725 insns). Logic gates: Python nowake 6/6
   (verb check), neg 44/44 (name check), refmargin 64/64, field 14/14,
   open32/close32 32/32 ×3, prefix 12/12, expand, ctc, wake — see
   BUILD-NOTE-1.0.12.md. Two logic fixes found by gates and baked into
   the compiled class:
   - *Name check* (NEG regression): the decode must contain a
     recognizable fragment of the entry's NAME (form-coverage ≥ 0.50
     of a base name after verb-stripping). Blocks «افتح على البيت»
     (0.772) and «فتحت شباك» (0.714); false max 0.40, true min 0.60.
   - *Verb check* (Sim112 close_prog regression): a no-wake OPEN must
     be verb-led (`OPEN_VERB_ONLY` prefix, or «فتح»/«شغل» within the
     first 3 chars). The tail of «اقفل برنامج على اكسبريس» after the
     early close-fire («برنامج على اكسبريس», reference 1.000) re-opened
     the app in the sim; now ignored. Closes/builtins unaffected.
     `lastSeenRaw` is set at the head of referenceMatch on EVERY choose,
     so allowInWake always judges the flush decode, never a stale partial.
     Stale-value safety: if the builtin check returns before the write,
     the command is a builtin code (WAKE_/NUM_/OPEN_) which the verb
     check excludes anyway.

## Sim112 verdict table (22 cases × PRE/POST, log fix112/sim112.log)

PRE (1.0.11) reproduces the stall: seq open→close at gaps 0.3/0.8/1.5 s
→ open dispatches, close ignored at all 3 gaps; close_nowake and
open_nowake ignored. POST dispatches open + close (no-wake) at all 3
gaps; close_nowake and open_nowake dispatch; camera dispatches
OPEN_CAMERA (no hijack); his cmd3/cmd4 dispatch open; Piper
open_son/prog, close_full/short/prog/pitchup/pitchdown, ali dispatch
once; session_wake_cmd4 dispatches once (same-command 3000 ms guard
kills the tail re-fire); close_prog dispatches CLOSE once (tail re-open
ignored by the verb check); repeat_open dispatches once via one-breath
(first half weak 0.752, correctly ignored). open_bare dispatches in
neither mode (bare «اكسبريس» decodes as «س» — model limit, pre-existing).

KNOWN PRE-EXISTING LIMITS (both modes, not Fix112 regressions):
- One-breath wake+close («يا رادار اقفل…» in one breath) dispatches OPEN
  twice, never CLOSE: the jahez clip mute (~1020 ms) swallows «اقفل»
  after the wake early-fire, and the verb-less tail matches open.
- Dedupe-clear after a successful route is audit-verified only (see §3).
