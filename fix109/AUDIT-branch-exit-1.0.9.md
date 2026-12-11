# 1.0.9 branch-polarity + exit-path audit (diff tree-1.0.8 → tree-1.0.9)

Changed smali files (6): TaughtStore, MisbarEngine, RegistryMatcher,
StreamAligner, TaughtFuzzy, ListeningService. New helper classes (9):
Aligner109, MatchWorker(+$1), PhraseScanDedupe(+$1,$State,-IA),
ScanGuard, TaughtCache. Assets/lib/manifest unchanged; apktool.yml
vc9→10, vn1.0.8→1.0.9 only.

## Branch polarity, each new/changed branch vs intent
- StreamAligner latch time: cmp-long vs 0x384 (900ms); release path
  unchanged direction (was 2500ms). Quiet chunks const 8→4, if-lt
  unchanged. Both release sites: onLatchRelease + clear cumulative/
  lastPartial, then original goto. No new exit.
- applyFullText both cumulative sites: append block replaced by
  single call, result in same register (p0), flow unchanged.
- Unchanged-chunk: equals→if-eqz :cond_e (changed → match path,
  original); unchanged → pollOrSubmit; if-eqz result →
  :pending_release; pollPending null → if-eqz :goto_d (original
  no-fire exit); non-null → fire(pendingNorm) + return. Polarity:
  fire only on non-null held result. Correct.
- cond_e match: RegistryMatcher.match → MatchWorker.pollOrSubmit,
  same signature/result register; null = no fire this chunk
  (same as 1.0.8 null match). clearPending added on the
  no-match return (v1 null) — state only.
- Call-early: added sget callActive; if-eqz :cond_12 skips fire
  when no call. adoptLastResult before fire sets pendingResult.
  Correct polarity (fire requires callActive true).
- Wake-early: adoptLastResult only, branch unchanged.
- Command gate at :cond_26: gate() result v4; if-nez :gate_fire;
  zero → return null (hold); nonzero → original fire block.
  Correct.
- reset(): resetState() prepended, original body unchanged.
- RegistryMatcher scan loop: ScanGuard.reject true → advance index
  (indexOf from v1+1) goto :goto_3; false → if-eqz :guard_ok
  original candidate handling. Correct; loop still terminates
  (index strictly increases on reject).
- TaughtFuzzy: hangup-prefix blocks deleted both copies; fallthrough
  labels :cond_7/:cond_8 preserved. scoreDerivedClose inputs hoist:
  computed once at :cond_a into static field, both loops sget.
  scorePhrases: begin() at entry; shouldScan false → if-eqz
  :cond_5 skips variant scan only; record() at :cond_5 unconditional
  (helper no-ops when nothing pending). Row outcome code unchanged.
- ListeningService: callActive set before onAudio (no branch).
  pendingResult consumed+cleared before handleRecognized; flush
  sites pass null. WAKE flush guard: mode!=WAKE → :flush_ok;
  elapsed>=1500 (if-gez) → :flush_ok; else clear utterance +
  return-void (suppress re-execute). Correct polarity.
  handleRecognized: p4 non-null → use as match, skip re-match,
  goto :cond_a; null → original matcher path. Correct.
- TaughtStore: allRows renamed queryRows; new allRows wrapper via
  TaughtCache; invalidate() before returns on delete/incrementUse/
  onUpgrade/save/update. No branch changes.

## Exit paths
- No new throw/return-null on previously-firing paths except gate
  hold (by design, released via pollPending or changed-partial
  confirmation) and call-early without call (by design).
- MatchWorker: worker thread daemon, latest-wins, stale results
  dropped; matcher exception caught in worker (null result).
- Aligner109.isCallActive exception → false (fail-closed for
  call-early only; flush route untouched).
- TaughtCache: synchronized fill, copy-on-return; invalidate on
  every write path found in diff.

## Verifier / closure (final APK)
- dexverify ousha: 2022 PASS / 0 FAIL (1.0.8 baseline 1984; +38
  helper methods).
- dexverify whole dex: 32366 PASS / 0 FAIL (baseline 32328).
- audit.py ×2 identical: defined 4799 (baseline 4790, +9 helpers),
  referenced 5761 (baseline 5751), unresolved 3 xmlpull (same),
  duplicates 0, defpackage 0. Moonshine references 0.
- Packaging: single classes.dex, 449 entries, 0 data descriptors
  (seekable repack), zipalign -p 4 OK, cert f7b3f6ba…, vc10/vn1.0.9,
  arm64-v8a only, model asset in APK (72,705,392 B).
