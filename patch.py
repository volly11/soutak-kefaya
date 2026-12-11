#!/usr/bin/env python3
"""Soutak Kefaya 1.0.2 comprehensive fix patcher. Every edit asserted."""
import json, re, shutil, sys
from pathlib import Path

ROOT = Path.home() / "workspace/soutak-kefaya"
TREE = ROOT / "tree-full"
SMALI = TREE / "smali/com/ousha/voiceaccess"
FIXSMALI = ROOT / "fix-build/smali/com/ousha/voiceaccess"

def esc(s):
    return "".join(c if 32 <= ord(c) < 127 and c not in '"\\' else "\\u%04x" % ord(c) for c in s)

def patch(path, old, new, count=1):
    t = path.read_text(encoding="utf-8")
    n = t.count(old)
    assert n == count, f"{path.name}: expected {count} of {old[:80]!r}, found {n}"
    path.write_text(t.replace(old, new), encoding="utf-8")
    print(f"patched {path.relative_to(ROOT)}: {old[:60]!r}...")

def replace_method(path, sig, new_body):
    t = path.read_text(encoding="utf-8")
    pat = re.compile(r"\.method [^\n]*" + re.escape(sig) + r"\n.*?\n\.end method\n", re.S)
    m = pat.findall(t)
    assert len(m) == 1, f"{path.name}: method {sig} found {len(m)}"
    path.write_text(pat.sub(new_body.rstrip() + "\n", t, count=1), encoding="utf-8")
    print(f"replaced method {sig} in {path.name}")

LS = SMALI / "service/ListeningService.smali"
COMP = SMALI / "service/ListeningService$Companion.smali"
SS = SMALI / "service/SoutakService.smali"

# ---------- A. compiled classes into tree ----------
shutil.copy(FIXSMALI / "engine/EnergyGate.smali", SMALI / "engine/EnergyGate.smali")
shutil.copy(FIXSMALI / "engine/EnergyGate$GateDecision.smali",
            SMALI / "engine/EnergyGate$GateDecision.smali")
(SMALI / "fix").mkdir(exist_ok=True)
for f in (FIXSMALI / "fix").glob("*.smali"):
    shutil.copy(f, SMALI / "fix" / f.name)
print("copied compiled EnergyGate + fix/* smali")

# ---------- B. ListeningService ----------
t = LS.read_text(encoding="utf-8")
# B1 moonshine -> ArabicDictation descriptor swap (all refs)
n = t.count("Lcom/ousha/voiceaccess/engine/MoonshineDictation;")
assert n >= 8, n
t = t.replace("Lcom/ousha/voiceaccess/engine/MoonshineDictation;",
              "Lcom/ousha/voiceaccess/fix/ArabicDictation;")
LS.write_text(t, encoding="utf-8")
print(f"moonshine descriptor swaps: {n}")

# B2 new field
patch(LS, ".field private wasInCall:Z\n",
      ".field private wasInCall:Z\n\n.field private fixLastResetMs:J\n")

# B3 notification wake word
patch(LS, esc("بسمع… قول «يا بطل»"), esc("بسمع… قول «يا رادار»"))

# B4 startForegroundNotification guarded
replace_method(LS, "startForegroundNotification(Z)V", """
.method private final startForegroundNotification(Z)V
    .locals 3

    :try_start_0
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/ListeningService;->buildNotification(Z)Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x3e9

    const/16 v2, 0x80

    invoke-virtual {p0, v1, v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->startForeground(ILandroid/app/Notification;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "SoutakFix"

    const-string v1, "startForeground OK (microphone FGS)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixOnForegroundFailed(Ljava/lang/Exception;)V

    return-void
.end method
""")

# B5 resumeListening: refusal logs + abort if FGS failed + write flag
patch(LS, """    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v0, :cond_0

    return-void
""", """    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v0, :cond_0

    const-string v1, "SoutakFix"

    const-string v2, "resume refused: already listening"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
""")
patch(LS, """    move-result v0

    if-eqz v0, :cond_1

    return-void
""", """    move-result v0

    if-eqz v0, :cond_1

    const-string v1, "SoutakFix"

    const-string v2, "resume refused: RECORD_AUDIO not granted"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    return-void
""")
patch(LS, """    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->startForegroundNotification(Z)V
""", """    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->startForegroundNotification(Z)V

    iget-boolean v3, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-nez v3, :cond_fix_fgs_ok

    return-void

    :cond_fix_fgs_ok
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixWriteListeningEnabled(Z)V
""")

# B6 pause/stop logging + flag on stop
patch(LS, """.method public final pauseListening()V
    .locals 4
""", """.method public final pauseListening()V
    .locals 4

    const-string v1, "SoutakFix"

    const-string v2, "pauseListening"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
""")
patch(LS, """.method public final stopListening()V
    .locals 1
""", """.method public final stopListening()V
    .locals 2

    const-string v0, "SoutakFix"

    const-string v1, "stopListening (user intent: listening_enabled=false)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixWriteListeningEnabled(Z)V
""")

# B7 AudioRecord state check after startRecording
patch(LS, """    invoke-virtual {v13}, Landroid/media/AudioRecord;->startRecording()V
""", """    invoke-virtual {v13}, Landroid/media/AudioRecord;->startRecording()V

    invoke-direct {v1, v13}, Lcom/ousha/voiceaccess/service/ListeningService;->fixCheckRecorder(Landroid/media/AudioRecord;)Z

    move-result v14

    if-nez v14, :cond_fix_rec_ok

    new-instance v14, Ljava/lang/IllegalStateException;

    const-string v15, "AudioRecord not recording after startRecording"

    invoke-direct {v14, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v14

    :cond_fix_rec_ok
""")

# B8 periodic stream reset check in loop (before gate process)
patch(LS, """    :cond_9
    iget-object v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;
""", """    :cond_9
    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeResetStream()V

    iget-object v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;
""")

# B9 stream reset on mode->WAKE transitions in handleRecognized (3) + loop timeout (1)
t = LS.read_text(encoding="utf-8")
old = "    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;\n"
# only within handleRecognized: lines with p1/p0 occur 3 times there + wake-hit COMMAND once
assert t.count(old) == 4, t.count(old)
# wake-hit is the one preceded by sget COMMAND; handle by splitting
parts = t.split(old)
out = parts[0]
for i, part in enumerate(parts[1:], 1):
    out += old
    # parts[i] follows i-th occurrence; occurrence 4 is wake->COMMAND (no reset)
    if i <= 3:
        out += "\n    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V\n"
    out += part
LS.write_text(out, encoding="utf-8")
print("handleRecognized stream resets inserted: 3")
patch(LS, """    iput-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;
""", """    iput-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V
""")

# B10 helper methods appended
helpers = '''
.method private final fixFeedback(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    if-eqz v0, :cond_fix_fb_done

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_fix_fb_done
    return-void
.end method

.method private final fixOnForegroundFailed(Ljava/lang/Exception;)V
    .locals 3

    const-string v0, "SoutakFix"

    const-string v1, "startForeground REFUSED"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->updateNotification(Z)V

    sget-object v1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v1

    if-eqz v1, :cond_fix_fg_done

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->setListening(Z)V

    const-string v2, "FB_TEXT"

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_fix_fg_done
    return-void
.end method

.method private final fixWriteListeningEnabled(Z)V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "listening_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "SoutakFix"

    const-string v1, "listening_enabled written"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "SoutakFix"

    const-string v2, "listening_enabled write failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final fixCheckRecorder(Landroid/media/AudioRecord;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v1

    const-string v2, "SoutakFix"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AudioRecord state="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " recordingState="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_fix_rec_bad

    const/4 v2, 0x3

    if-ne v1, v2, :cond_fix_rec_bad

    const/4 v0, 0x1

    return v0

    :cond_fix_rec_bad
    const-string v0, "REC_TEXT"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private final fixResetStream()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stopStream()V

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->startStream()Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastResetMs:J

    const-string v0, "SoutakFix"

    const-string v1, "recognizer stream reset"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "SoutakFix"

    const-string v2, "stream reset failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final fixMaybeResetStream()V
    .locals 6

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-nez v0, :cond_fix_mr_done

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v0, v1, :cond_fix_mr_done

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/EnergyGate;->getWasFeeding()Z

    move-result v0

    if-nez v0, :cond_fix_mr_done

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastResetMs:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_fix_mr_check

    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastResetMs:J

    return-void

    :cond_fix_mr_check
    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_fix_mr_done

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    :cond_fix_mr_done
    return-void
.end method
'''
helpers = helpers.replace("FB_TEXT", esc("الاستماع ما بدأش — افتح البرنامج ودوس «تشغيل الاستماع»"))
helpers = helpers.replace("REC_TEXT", esc("المايكروفون ما اشتغلش — جرّب تشغيل الاستماع من البرنامج"))
t = LS.read_text(encoding="utf-8")
assert "fixResetStream" in t and ".method private final fixResetStream" not in t
LS.write_text(t.rstrip() + "\n" + helpers, encoding="utf-8")
print("helper methods appended")

# ---------- C. Companion: guarded start paths with logging ----------
def companion_method(name, action, foreground):
    if foreground:
        call = ("    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;"
                "->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V\n")
    else:
        call = ("    invoke-virtual {p1, v1}, Landroid/content/Context;"
                "->startService(Landroid/content/Intent;)Landroid/content/ComponentName;\n")
    return f'''
.method public final {name}(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {{p1, v0}}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    const-string v0, "{action}"

    invoke-direct {{p0, p1, v0}}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->intent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

{call}    const-string v0, "SoutakFix"

    const-string v1, "{name} dispatched"

    invoke-static {{v0, v1}}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {{:try_start_0 .. :try_end_0}} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "SoutakFix"

    const-string v2, "{name} REFUSED"

    invoke-static {{v1, v2, v0}}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
'''
replace_method(COMP, "resume(Landroid/content/Context;)V", '''
.method public final resume(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.ousha.voiceaccess.action.RESUME"

    :try_start_0
    invoke-direct {p0, p1, v0}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->intent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    const-string v1, "SoutakFix"

    const-string v2, "resume dispatched (FGS)"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    const-string v2, "SoutakFix"

    const-string v1, "resume FGS refused, trying startService"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->intent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const-string v1, "SoutakFix"

    const-string v2, "resume dispatched (startService fallback)"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v0

    const-string v1, "SoutakFix"

    const-string v2, "resume REFUSED (both paths)"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
''')
for name, action, fg in [
    ("pause", "com.ousha.voiceaccess.action.PAUSE", False),
    ("start", "com.ousha.voiceaccess.action.START", True),
    ("startDictation", "com.ousha.voiceaccess.action.START_DICTATION", False),
    ("stop", "com.ousha.voiceaccess.action.STOP", False),
    ("stopDictation", "com.ousha.voiceaccess.action.STOP_DICTATION", False),
    ("toggle", "com.ousha.voiceaccess.action.TOGGLE", False),
]:
    replace_method(COMP, f"{name}(Landroid/content/Context;)V",
                   companion_method(name, action, fg))

# dismissKeyguard / unlockScreen catch logging
t = COMP.read_text(encoding="utf-8")
old = """    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final getInstance()"""
new = """    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string p0, "SoutakFix"

    const-string p1, "dismissKeyguard refused"

    invoke-static {p0, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final getInstance()"""
assert t.count(old) == 1
COMP.write_text(t.replace(old, new), encoding="utf-8")
print("dismissKeyguard catch logged")

# ---------- D. SoutakService logging ----------
patch(SS, """    if-eqz v2, :cond_0

    .line 175
    const-string v2, "never"
""", """    const-string v3, "SoutakFix"

    const-string v4, "accessibility connected"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_0

    .line 175
    const-string v2, "never"
""")
patch(SS, """    .line 178
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->registerAccessibilityButtonCallback()V
""", """    goto :cond_fix_started

    .line 178
    :cond_0
    const-string v0, "SoutakFix"

    const-string v1, "auto-start skipped: listening_enabled=false or listen mode=never"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_fix_started
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->registerAccessibilityButtonCallback()V
""")

# ---------- E. UI panel attach ----------
SET = SMALI / "ui/SettingsActivity.smali"
patch(SET, """.method protected onResume()V
    .locals 0

    .line 38
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 39
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->render()V

    return-void
.end method
""", """.method protected onResume()V
    .locals 0

    .line 38
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 39
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->render()V

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V

    return-void
.end method
""")
WIZ = SMALI / "ui/SetupWizardActivity.smali"
patch(WIZ, """    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->render()V

    return-void
.end method

.method protected onDestroy()V
""", """    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->render()V

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
""")

# wizard final-ready text: default wake word
t = WIZ.read_text(encoding="utf-8")
old = esc("قول «يا بطل» وهيرد «جاهز»")
assert t.count(old) == 1, t.count(old)
WIZ.write_text(t.replace(old, esc("قول «يا رادار» وهيرد «جاهز»")), encoding="utf-8")
print("wizard ready text wake word swapped")

# ---------- F. Manifest + version ----------
MAN = TREE / "AndroidManifest.xml"
patch(MAN, '    <uses-permission android:name="android.permission.RECORD_AUDIO"/>\n',
      '    <uses-permission android:name="android.permission.RECORD_AUDIO"/>\n'
      '    <uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>\n'
      '    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MICROPHONE"/>\n')
patch(MAN, "    </application>",
      '''        <receiver android:name="com.ousha.voiceaccess.fix.BootReceiver" android:enabled="true" android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.BOOT_COMPLETED"/>
            </intent-filter>
        </receiver>
    </application>''')
YML = TREE / "apktool.yml"
patch(YML, "  versionCode: 2\n  versionName: 1.0.1\n",
      "  versionCode: 3\n  versionName: 1.0.2\n")

# ---------- G. Registry cleanup ----------
reg_path = TREE / "assets/registry.json"
reg = json.loads(reg_path.read_text(encoding="utf-8"))
keep_prefixes = ("WAKE_", "NUM_", "OPEN_")
kept, removed = [], []
for row in reg["proven"]:
    (kept if row["command"].startswith(keep_prefixes) else removed).append(row)
reg["proven"] = kept
reg_path.write_text(json.dumps(reg, ensure_ascii=False), encoding="utf-8")
print(f"registry kept={len(kept)} removed={len(removed)}: "
      + ",".join(r["command"] for r in removed))

# ---------- H. Trim non-arm64 ABIs (small build per user order) ----------
for abi in ("x86", "x86_64", "armeabi-v7a"):
    d = TREE / "lib" / abi
    if d.exists():
        shutil.rmtree(d)
        print(f"trimmed lib/{abi}")
print("PATCH OK")
