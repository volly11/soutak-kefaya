#!/usr/bin/env python3
"""1.0.3: listenLoop VerifyError fix (v10 = high half of idleMs long at IDLE
branch; preserve read count in unused v19) + FGS trap fix (foreground-first
or stopSelf on every onStartCommand path; no auto-start before RECORD_AUDIO).
Operates on tree-1.0.3 (copy of tree-full). Every edit asserted."""
import re
from pathlib import Path

ROOT = Path.home() / "workspace/soutak-kefaya"
TREE = ROOT / "tree-1.0.3"
SMALI = TREE / "smali/com/ousha/voiceaccess"
LS = SMALI / "service/ListeningService.smali"
SS = SMALI / "service/SoutakService.smali"
AB = SMALI / "ui/AboutActivity.smali"

def esc(s):
    return "".join(c if 32 <= ord(c) < 127 and c not in '"\\' else "\\u%04x" % ord(c) for c in s)

def patch(path, old, new, count=1):
    t = path.read_text(encoding="utf-8")
    n = t.count(old)
    assert n == count, f"{path.name}: expected {count} of {old[:70]!r}, found {n}"
    path.write_text(t.replace(old, new), encoding="utf-8")
    print(f"patched {path.name}: {old[:50]!r}")

def replace_method(path, sig, new_body):
    t = path.read_text(encoding="utf-8")
    pat = re.compile(r"\.method [^\n]*" + re.escape(sig) + r"\n.*?\n\.end method\n", re.S)
    m = pat.findall(t)
    assert len(m) == 1, f"{path.name}: method {sig} found {len(m)}"
    path.write_text(pat.sub(lambda _: new_body.rstrip() + "\n", t, count=1), encoding="utf-8")
    print(f"replaced method {sig} in {path.name}")

MIC_FEEDBACK = esc("ادّى صلاحية المايكروفون من البرنامج الأول وبعدين شغّل الاستماع")

# ---------- 1. version bump ----------
patch(TREE / "apktool.yml", "  versionCode: 3\n  versionName: 1.0.2\n",
      "  versionCode: 4\n  versionName: 1.0.3\n")
patch(AB, 'const-string p0, "1.0.2"', 'const-string p0, "1.0.3"')

# ---------- 2. listenLoop VerifyError ----------
# At the IDLE branch v10 is the high half of the idleMs long (v9/v10), not the
# AudioRecord.read count. No low register survives from read to IDLE (all
# v0-v15 are live or overwritten; invoke lists are 4-bit so v16+ cannot be
# passed). Store the count in a field immediately after the fresh
# move-result/if-lez where v10 is Integer; the IDLE helper reads the field.
patch(LS, ".field private fixLastResetMs:J\n",
      ".field private fixLastResetMs:J\n\n.field private fixLastReadCount:I\n")
patch(LS, """    move-result v10

    if-lez v10, :cond_5
""", """    move-result v10

    if-lez v10, :cond_5

    iput v10, v1, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastReadCount:I
""")
patch(LS, """    :cond_fix_flush
    invoke-direct {v1, v4, v10}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppendIfStarted([SI)V
""", """    :cond_fix_flush
    invoke-direct {v1, v4}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppendIfStarted([S)V
""")
replace_method(LS, "fixBufferAppendIfStarted([SI)V", """
.method private final fixBufferAppendIfStarted([S)V
    .locals 2

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_fix_bufis_done

    iget v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastReadCount:I

    invoke-direct {p0, p1, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V

    :cond_fix_bufis_done
    return-void
.end method
""")

# ---------- 3. startForegroundNotification delegates to boolean helper ----------
replace_method(LS, "startForegroundNotification(Z)V", """
.method private final startForegroundNotification(Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixStartForeground(Z)Z

    return-void
.end method
""")

# ---------- 4. onStartCommand rewrite: log, STOP->stopSelf, else foreground-first ----------
def dispatch(action, body, next_label):
    return f"""    const-string v1, "com.ousha.voiceaccess.action.{action}"

    invoke-virtual {{v1, v0}}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :{next_label}

{body}
    goto :cond_fix_done

    :{next_label}
"""

on_start = """
.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    if-eqz p1, :cond_fix_null_intent

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    goto :cond_fix_have_action

    :cond_fix_null_intent
    const/4 v0, 0x0

    :cond_fix_have_action
    const-string v1, "SoutakFix"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onStartCommand action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "com.ousha.voiceaccess.action.STOP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fix_not_stop

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopListening()V

    const/4 v0, 0x2

    return v0

    :cond_fix_not_stop
    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixStartForeground(Z)Z

    move-result v1

    if-nez v1, :cond_fix_fg_ok

    const/4 v0, 0x2

    return v0

    :cond_fix_fg_ok
"""
on_start += dispatch("START_DICTATION",
    "    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->startDictation()V\n",
    "cond_fix_not_start_dictation")
on_start += dispatch("STOP_DICTATION",
    "    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopDictation()V\n",
    "cond_fix_not_stop_dictation")
on_start += dispatch("PAUSE",
    """    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V
""", "cond_fix_not_pause")
on_start += dispatch("TOGGLE",
    """    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v1, :cond_fix_toggle_on

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V

    goto :cond_fix_done

    :cond_fix_toggle_on
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V
""", "cond_fix_not_toggle")
# START / RESUME / null / unknown: original default was resumeListening
on_start += """    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V

    :cond_fix_done
    const/4 v0, 0x1

    return v0
.end method
"""
replace_method(LS, "onStartCommand(Landroid/content/Intent;II)I", on_start)

# ---------- 5. resumeListening refusal paths ----------
patch(LS, """    const-string v2, "resume refused: already listening"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
""", """    const-string v2, "resume refused: already listening"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->startForegroundNotification(Z)V

    return-void
""")
patch(LS, """    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    return-void
""", f"""    const-string v2, "{MIC_FEEDBACK}"

    invoke-direct {{p0, v2}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-virtual {{p0}}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void
""")

# ---------- 6. fixOnForegroundFailed: stopSelf ----------
patch(LS, """    :cond_fix_fg_done
    return-void
.end method
""", """    :cond_fix_fg_done
    const-string v1, "SoutakFix"

    const-string v2, "stopSelf after foreground failure"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void
.end method
""")

# ---------- 7. new helper fixStartForeground(Z)Z appended ----------
helper = f'''
.method private final fixStartForeground(Z)Z
    .locals 3

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {{v0, v1}}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_fix_fg_granted

    const-string v1, "SoutakFix"

    const-string v2, "foreground refused: RECORD_AUDIO not granted"

    invoke-static {{v1, v2}}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "{MIC_FEEDBACK}"

    invoke-direct {{p0, v2}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-virtual {{p0}}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    const/4 v0, 0x0

    return v0

    :cond_fix_fg_granted
    :try_start_0
    invoke-direct {{p0, p1}}, Lcom/ousha/voiceaccess/service/ListeningService;->buildNotification(Z)Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x3e9

    const/16 v2, 0x80

    invoke-virtual {{p0, v1, v0, v2}}, Lcom/ousha/voiceaccess/service/ListeningService;->startForeground(ILandroid/app/Notification;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {{:try_start_0 .. :try_end_0}} :catch_0

    const-string v0, "SoutakFix"

    const-string v1, "startForeground OK (microphone FGS)"

    invoke-static {{v0, v1}}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    invoke-direct {{p0, v0}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixOnForegroundFailed(Ljava/lang/Exception;)V

    const/4 v0, 0x0

    return v0
.end method
'''
t = LS.read_text(encoding="utf-8")
assert ".method private final fixStartForeground" not in t
LS.write_text(t.rstrip() + "\n" + helper, encoding="utf-8")
print("fixStartForeground helper appended")

# ---------- 8. SoutakService: no auto-start before RECORD_AUDIO ----------
patch(SS, """    .line 176
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;
""", f"""    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-static {{v1, v2}}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_fix_mic_ok

    const-string v2, "SoutakFix"

    const-string v3, "auto-start skipped: RECORD_AUDIO not granted"

    invoke-static {{v2, v3}}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "{MIC_FEEDBACK}"

    invoke-virtual {{p0, v3}}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    goto :cond_fix_started

    :cond_fix_mic_ok
    .line 176
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;
""")
print("PATCH5 OK")
