# «صوتك كفاية» 1.0.3 — Build Note (2026-12-10, LOCAL candidate, not uploaded)

## Deliverable
- File: `soutak-kefaya-1.0.3-release.apk` (local only)
- Size: **102,130,756 B**, MD5 `bbfd91823f0c16e6530075100f08ce00`
- Package `com.ousha.voiceaccess`, vc4 / vn1.0.3, minSdk 29, targetSdk 35, arm64-v8a only
- Cert SHA-256 `f7b3f6ba3be4481bb9f449d89f457bbf641527e9434ebbf4c42d5c48f48d8f58`
  (same keystore `signing/soutak-kefaya.keystore`, alias `soutak`)
- Signed with apksigner `--v1 false --v2 true --v3 true --v4 false`;
  `apksigner verify --verbose` reports **v3 true, v2 false** — apksigner emits
  no v2 block when v3 is enabled at minSdk 29 (confirmed build-tools 34+36,
  with and without `--min-sdk-version 24`). Identical scheme to shipped 1.0.2.
- 450 entries, 0 data descriptors (repacked seekable), zipalign -p 4 OK,
  single `classes.dex` (contiguous), 4 arm64 libs only.
- Source: `tree-1.0.3/` (copy of `tree-full/`, original preserved) + `patch5.py`
  (asserted, reproducible: re-copy tree-full, run patch5.py). Only 4 files
  differ from tree-full: apktool.yml, ListeningService.smali,
  SoutakService.smali, AboutActivity.smali (version fallback string).

## Fix 1 — VerifyError listenLoop [0x12A] (field crash on accessibility connect)
1.0.2 patch4 inserted at the IDLE branch:
`fixBufferAppendIfStarted({v1, v4, v10})` expecting v10=Integer read count.
But the IDLE branch first does `iget-wide v9, idleMs:J` + add/iput-wide, so
**v10 is the high half of the idleMs long** at that point — ART verifier
rejected the whole class at load. (FEED branch call with v10 was fine: v10
still the read count there.)
Fix: new field `fixLastReadCount:I`; `iput v10, v1, fixLastReadCount`
immediately after `move-result v10 / if-lez` (fresh Integer, the only safe
point — no v0–v15 register survives read→IDLE and invoke lists are 4-bit, so
v16+ cannot be passed; first attempt with v19 failed smali assembly for
exactly that reason). IDLE helper is now `fixBufferAppendIfStarted([S)V`
reading the field. Built-dex evidence (dexdump): `00b4: iput v10, v1,
fixLastReadCount:I`, `012c: invoke-direct {v1, v4},
fixBufferAppendIfStarted:([S)V`.

## Fix 2 — FGS trap (ForegroundServiceDidNotStartInTimeException)
- `onStartCommand` rewritten (own locals): logs
  `SoutakFix: onStartCommand action=…` first (null-safe).
- New helper `fixStartForeground(Z)Z`: RECORD_AUDIO pre-check (refusal =
  log + Arabic feedback + `stopSelf()`, return false), else
  `startForeground(1001, notif, 0x80)` in try/catch (failure =
  `fixOnForegroundFailed` → now also `stopSelf()`, return false).
  `startForegroundNotification(Z)V` delegates to it (existing call sites
  unchanged).
- `resumeListening` refusals: already-listening re-calls
  `startForegroundNotification(true)`; RECORD_AUDIO refusal now
  feedback + `stopSelf()`.
- `SoutakService.onServiceConnected`: RECORD_AUDIO check before auto-start;
  if missing, log `auto-start skipped: RECORD_AUDIO not granted` + feedback
  only, no `startForegroundService`.

### onStartCommand exit-path table
| Action | Path |
|---|---|
| STOP | `stopListening()` → stopForeground + stopSelf, return 2 |
| any other, RECORD_AUDIO missing | fixStartForeground refusal → stopSelf, return 2 |
| any other, startForeground throws | fixOnForegroundFailed → stopSelf, return 2 |
| START_DICTATION | foreground first → startDictation, return 1 |
| STOP_DICTATION | foreground first → stopDictation, return 1 |
| PAUSE | foreground first → pauseListening, return 1 |
| TOGGLE (listening) | foreground first → pauseListening, return 1 |
| TOGGLE (not listening) | foreground first → resumeListening, return 1 |
| START / RESUME / null / unknown | foreground first → resumeListening, return 1 |

No path returns with a dangling FGS obligation. BootReceiver/panel FGS starts
land in the same table.

## Audit of every 1.0.2 hand-edited method (patch.py…patch4.py)
Register-type/check-cast + branch-polarity re-audit of all hand-inserted
instructions and appended helpers. **Only one defect found: the listenLoop
IDLE v10 above.** All other insertions use registers whose type at the
insertion point matches (details in parent report). Touched methods:

ListeningService: buildNotification (string), startForegroundNotification
(replaced), resumeListening, pauseListening, stopListening, listenLoop,
handleRecognized, flushUtterance + startDictation$lambda$5 +
stopDictation$lambda$6 + stopDictation (Moonshine→ArabicDictation descriptor
swap; all 4 call signatures exist on ArabicDictation), helpers fixFeedback,
fixOnForegroundFailed, fixWriteListeningEnabled, fixCheckRecorder,
fixResetStream, fixMaybeResetStream, fixBufferAppend,
fixMaybeFlushUtterance, fixBufferAppendIfStarted, fixWakeMatch.
ListeningService$Companion: resume, pause, start, startDictation, stop,
stopDictation, toggle (replaced), dismissKeyguard (catch log).
SoutakService: onServiceConnected.
MisbarEngine: transcribeOnce (decode loop; v5 int throughout, redefined each
chunk).
SettingsActivity: onResume. SetupWizardActivity: onCreate (attach) +
stepReady string. AboutActivity: readLicense (replaced), appVersion
(fallback string), onCreate (license strings).
Compiled (javac+d8, not hand smali): EnergyGate(+GateDecision),
fix/ArabicDictation, fix/BootReceiver, fix/SoutakFixUi(+$1..$3).

1.0.3 additionally touches: ListeningService.onStartCommand (rewritten),
startForegroundNotification (delegate), resumeListening, fixOnForegroundFailed,
fixBufferAppendIfStarted (signature), new fixStartForeground, listenLoop
(iput + call), SoutakService.onServiceConnected, AboutActivity.appVersion.

## Gates
- Closure audit (`audit.py`, log `audit-1.0.3.txt`): defined 4758,
  referenced 5711, unresolved 3 (xmlpull only), duplicates 0, defpackage 0 —
  identical to 1.0.2 baseline (`audit-r3-pass1.txt`, diff empty).
- Moonshine sweep: 0 entries, 0 dex hits.
- aapt badging: vc4/vn1.0.3. zipalign -c -p 4 OK. 0 data descriptors.
- NOT field-tested; verifier/Appetize gate is a separate piece. No upload.

## Final ship gates (coordinator run, 2026-12-10)
- **Verifier simulation** (`verifier/dexverify.py`, type-flow dataflow; first
  validated by catching the exact 1.0.2 defect: listenLoop [0x012a] v10 Long
  High Half vs Integer, sole FAIL in 1.0.2 whole dex 32,119 PASS/1 FAIL;
  1.0.1 whole dex 33,745/33,745 PASS, zero false positives):
  1.0.3 candidate com.ousha.* **1777/1777 PASS** (`verifier-1.0.3-ousha.txt`),
  whole dex **32,121/32,121 PASS** (`verifier-1.0.3-wholedex.txt`), exit 0.
  listenLoop/onStartCommand/fixStartForeground/onServiceConnected all PASS.
- Closure audit pass 2 (`audit-1.0.3-pass2.txt`) identical to pass 1:
  defined 4758, referenced 5711, unresolved 3 xmlpull (= baseline), dup 0.
- Connect-path exit audit: table above — every onStartCommand branch ends
  foreground-or-stopSelf; no dangling FGS.
- Simulator connect sequence (`simulator/REPORT-1.0.3-connect.md`): 7/8 PASS
  main run; SNR+5 seed-75 wake garble (يا→ذا) is marginal model limit,
  3/4 seeds pass wake+dispatch. Lifecycle transitions modelled, listening
  phases real logic+model. Honest limit: JVM ≠ ART; phone verdict decisive.
- Packaging re-verified: apksigner v3 true, cert f7b3f6ba… (same key as
  1.0.2 → update install), zipalign -c -p 4 OK, 450 entries, 0 data
  descriptors, single classes.dex, arm64-v8a only, moonshine 0 entries.
  Size 102,130,756 B, MD5 bbfd91823f0c16e6530075100f08ce00.
