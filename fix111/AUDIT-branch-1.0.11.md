# Branch-polarity + register audit — 1.0.11 touched methods

Every hand-written smali hook audited line-by-line against intent;
Fix111.java compiled (javac+d8), not hand-written. Verifier type-flow
over final APK: whole dex 32,381/0, ousha 2,037/0.

1. **TaughtFuzzy.choose head** — `preChoose(p0,p1,p2)` → v35;
   `if-eqz v35, :fix111_choose_cont` (null = continue original);
   non-null returns immediately. Polarity: correct. v35 is a local
   (locals 36), first original instruction overwrites v0/v1/v2, v35
   never read again. Params p0/p1/p2 untouched by hook.
2. **TaughtFuzzy.scoreEntry head** — `skipEntry(p0,p1)` → v0;
   `if-eqz v0, :fix111_entry_cont` (false = score normally);
   true → `const/4 v0,0; return-object v0` (null candidate).
   Polarity correct; v0 immediately overwritten by original
   `move-object/from16 v0, p1`.
3. **TaughtFuzzy.scoreDerivedClose cond_6** — label-first-token ==
   «اقفل» branch: original `return-object v3` (null) replaced by
   `nop`, falling into :cond_7 close-label construction with
   trim already stripped of the verb. Both polarities converge on
   the same construction; v7 reassigned as StringBuilder next.
   Verified by close32 taught-close 32/32 (was 22/32).
4. **scoreDerivedClose cond_a** — `addCloseForms(v8,v9,v1)` inserted
   before inputs(): v8=forms list, v9=seen set, v1=entry copy
   (p1 never reassigned in method). No branch; forms only appended.
5. **TaughtFuzzy.taughtBeatsBuiltIn head** — unconditional delegate
   to Fix111 (same signature), return v0. Original body unreachable.
   Fix111 logic = original + own-label-beats, port-gated.
6. **FlexMatch.scoreWake head** — unconditional delegate to
   Fix111.scoreWake(p0,p1), return-object v0. Original body
   unreachable. Fix111 replicates batal gate + radar + learned.
7. **TaughtStore.save head** — `mergeForms(p0,p1,p2,p3)` →
   `move-result-object p3` before null checks; mergeForms is
   null-defensive and returns original list on any failure, so
   checkNotNullParameter semantics preserved. p3 type List unchanged.
8. **TaughtStore.onUpgrade head** — `onUpgradeSafe(p1,p2,p3)` BEFORE
   `const-string p2,"db"` null-check clobber (verifier FAIL caught
   the first placement: p2 String vs Integer; moved, re-verified
   PASS). DROP TABLE + onCreate removed; TaughtCache.invalidate kept.
9. **StreamAligner cond_24/goto_a** — taught/close early block:
   `earlyTaughtCloseOk()` → p1; `if-eqz p1, :cond_25` (false =
   not-early, v3=v4=0 path), fallthrough = early-eligible.
   Same polarity as replaced score/tail cmpl pair. p1/p3 were
   scratch in this block (p2=command, p0=cumulative preserved for
   gate/fire below — untouched). v9 (0.7 const) no longer read here,
   still set earlier, harmless.
10. **SetupWizardActivity** — wakeForms array 3→6 (constructor
    const/4 v0); render loop bound v6 3→6 (same register also used
    for singular/plural text choice: count==6 now takes the
    :cond_3 path; text-only effect). aget-object v10,v10,v0 with
    v0<6 and array length 6: in-bounds. saveWakeWord filterNotNull
    unchanged; mergeForms merges re-enrolled wake forms.
11. **UI text-only changes** (TeachApp/TeachAction/SetupWizard):
    const-string replacements, no branches touched.

Exit paths: preChoose/mergeForms catch-all return null/original —
no new silent-death path; onUpgradeSafe ALTER guarded try/catch;
scoreWake/taughtBeats delegates total functions on null inputs
(scoreWake null→"", taughtBeats null matchResult→true as original).
