# «صوتك كفاية» 1.0.2 — closes after accessibility grant: diagnosis (2026-12-10)

Field verdict: «برنامج صوتك كفايه بعد اعطائه صلاحيه اكسيسابيلتى بيقفل».
Clean install confirmed (1.0.1 uninstalled first) — signature/update path ruled out.
Shipped APK verified: MD5 `0b2ccb49496c7e24ce9356ab3ddaf48f`, decompiled from the
delivered file; all claims below are from that bytecode.

## Root cause (ranked #1, proven in code)

**Every refusal path after `startForegroundService` returns without calling
`startForeground()` and without `stopSelf()` — so Android kills the process
~5 s later with `ForegroundServiceDidNotStartInTimeException`. The app
«بيقفل» shortly after accessibility is granted.**

Chain, exactly as shipped:

1. `SoutakService.onServiceConnected` auto-starts listening by default:
   `listening_enabled` defaults **true**, `listening_on_screen_wake` defaults
   `"last_state"` (≠ `"never"`) → `ListeningService$Companion.start()` →
   `ContextCompat.startForegroundService(...)` (guarded, logs
   `SoutakFix: start dispatched`).
2. `onStartCommand(START)` → `resumeListening()`. Two exits never go foreground:
   - **RECORD_AUDIO not granted** → logs `resume refused: RECORD_AUDIO not
     granted`, shows feedback, **returns**. On a clean install this is the
     expected state at accessibility-grant time: the mic runtime permission is
     requested only inside the setup wizard (`stepMic`) / panel flow, and the
     delivered checklist itself ordered accessibility (step 2) before panel
     start (step 3). This path fires deterministically.
   - **`startForeground(1001, notif, 0x80)` throws** (e.g. microphone-type
     while-in-use restriction when started from background) →
     `fixOnForegroundFailed` logs `startForeground REFUSED`, sets
     `listening=false`, updates notification, shows feedback — **no
     `stopSelf()`, no retry foreground call**.
3. A service started with `startForegroundService` that never calls
   `startForeground()` within the system window (~5 s) is killed by the
   system; the whole process dies with it, accessibility service included.
   From his seat: grant accessibility → app closes seconds later. This is the
   same death shape as 1.0.1 (crash on connect) with a different trigger —
   1.0.2 fixed the missing declarations but left the timeout trap armed on
   every refusal.

## What is NOT the cause (checked in shipped bytecode)

- Manifest: `FOREGROUND_SERVICE` + `FOREGROUND_SERVICE_MICROPHONE` declared;
  `ListeningService` `foregroundServiceType=0x80` (microphone) matches the
  `startForeground(id, notif, 0x80)` call; notification channel
  `soutak_listening` created in `onCreate`; small icon set; PendingIntents
  via `servicePendingIntent`. Launcher activity MAIN/LAUNCHER exported —
  present (1.0.1 `am start` failure was crash-loop package state).
- `onCreate`: registry from assets, channel, SCREEN_ON/OFF receiver (system
  broadcasts, no exported-flag requirement), phone listener guarded.
- `listenLoop`: engine load, stream start, AudioRecord creation all inside
  try/catch with cleanup; recorder state checked. No uncaught main-thread
  path found on connect; `setListening`/`showFeedback` null-guarded.
- Moonshine removal leftovers: closure audit was clean; no manifest entry
  points at a removed class (BootReceiver, services, activities all resolve).

## Secondary candidates (ranked)

2. **While-in-use mic-FGS refusal** (above, path 2b): if he *had* granted
   RECORD_AUDIO in the wizard before accessibility, `startForeground` with
   microphone type from a background start can still be refused on
   Android 14+; same timeout death via `fixOnForegroundFailed`. The log
   distinguishes: `startForeground REFUSED` + SecurityException/
   ForegroundServiceStartNotAllowedException vs the RECORD_AUDIO line.
3. **HONOR background restrictions** killing the process after FGS start —
   would show `startForeground OK` then process death without FATAL; less
   likely given the deterministic code path above.

## Predicted phone-log signature (his stream capture)

```
SoutakFix: accessibility connected
SoutakFix: start dispatched
SoutakFix: resume refused: RECORD_AUDIO not granted      ← candidate 1
   … ~5 s …
FATAL EXCEPTION: main
android.app.RemoteServiceException$ForegroundServiceDidNotStartInTimeException:
  Context.startForegroundService() did not then call Service.startForeground()
```
Candidate 2 replaces the refusal line with
`SoutakFix: startForeground REFUSED` + the SecurityException stack, then the
same FGS-timeout FATAL. If instead `startForeground OK (microphone FGS)`
appears and the app still closes, candidate 3 / native crash — look for
`Fatal signal` / tombstone lines.

## Fix plan (1.0.3, on his «ابنى»)

1. **Never leave an FGS start dangling:** every `onStartCommand` path either
   calls `startForeground()` first (before any refusal check) or `stopSelf()`
   immediately. Concretely: call `startForegroundNotification` at the top of
   `onStartCommand` for START/RESUME/TOGGLE-on, then run permission checks;
   on refusal keep the foreground notification with «الاستماع واقف» state or
   `stopForeground(STOP_FOREGROUND_REMOVE)` + `stopSelf()`.
2. **Don't auto-start listening on accessibility connect before RECORD_AUDIO
   is granted:** check permission in `onServiceConnected`; if missing, log +
   feedback only, no `startForegroundService`. Default `listening_enabled`
   handling: only auto-start after first successful panel/wizard start.
3. `fixOnForegroundFailed`: add `stopSelf()` (after feedback) so a refused
   foreground call can never arm the timeout.
4. Keep all SoutakFix logging; add `SoutakFix: onStartCommand action=…` line.
5. Gates: closure audit ×2; simulator unchanged (logic), plus a connect-path
   trace audit of every onStartCommand exit (foreground-or-stopSelf);
   field checklist reordered: install → open app → grant mic in wizard →
   panel start → then accessibility.
