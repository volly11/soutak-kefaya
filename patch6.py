#!/usr/bin/env python3
"""1.0.4: echo mute + COMMAND window survives first miss + wizard panel
removed/auto-save + feedback banner timer + wake form يابط.
Operates on tree-1.0.4 (copy of shipped tree-1.0.3). Every edit asserted.
Compiled helpers (EchoGuard, FeedbackTimer) come from fix-build-104/smali,
built by javac+d8+baksmali from fix-src — not hand-written smali."""
import shutil
from pathlib import Path

ROOT = Path.home() / "workspace/soutak-kefaya"
TREE = ROOT / "tree-1.0.4"
SMALI = TREE / "smali/com/ousha/voiceaccess"
LS = SMALI / "service/ListeningService.smali"
CP = SMALI / "service/ClipPlayer.smali"
OM = SMALI / "service/OverlayManager.smali"
SS = SMALI / "service/SoutakService.smali"
WZ = SMALI / "ui/SetupWizardActivity.smali"
ENR = SMALI / "ui/SetupWizardActivity$enrollment$3.smali"
AB = SMALI / "ui/AboutActivity.smali"
EG = "Lcom/ousha/voiceaccess/fix/EchoGuard;"
FT = "Lcom/ousha/voiceaccess/fix/FeedbackTimer;"

def esc(s):
    return "".join(c if 32 <= ord(c) < 127 and c not in '"\\' else "\\u%04x" % ord(c) for c in s)

def patch(path, old, new, count=1):
    t = path.read_text(encoding="utf-8")
    n = t.count(old)
    assert n == count, f"{path.name}: expected {count} of {old[:70]!r}, found {n}"
    path.write_text(t.replace(old, new), encoding="utf-8")
    print(f"patched {path.name}: {old[:50]!r}")

# ---------- 1. version + wake form يابط (field truncation, FP-checked) ----------
patch(TREE / "apktool.yml", "  versionCode: 4\n  versionName: 1.0.3\n",
      "  versionCode: 5\n  versionName: 1.0.4\n")
patch(AB, 'const-string p0, "1.0.3"', 'const-string p0, "1.0.4"')
patch(TREE / "assets/registry.json",
      '"forms": ["يابطل", "يابطر", "يابطن", "يابت"]',
      '"forms": ["يابطل", "يابطر", "يابطن", "يابت", "يابط"]')

# ---------- 2. compiled helpers into tree ----------
src_dir = ROOT / "fix-build-104/smali/com/ousha/voiceaccess/fix"
dst_dir = SMALI / "fix"
for name in ["EchoGuard.smali", "FeedbackTimer.smali", "FeedbackTimer$1.smali"]:
    src, dst = src_dir / name, dst_dir / name
    assert src.exists(), f"missing compiled helper {src}"
    assert not dst.exists(), f"helper already in tree: {dst}"
    shutil.copyfile(src, dst)
    print(f"helper copied {name}")

# ---------- 3. ClipPlayer: report clip lifecycle to EchoGuard ----------
patch(CP, """.method public final play(Ljava/lang/String;)V
    .locals 2
""", f""".method public final play(Ljava/lang/String;)V
    .locals 2

    invoke-static {{}}, {EG}->clipRequested()V
""")
patch(CP, """    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 74
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
""", f"""    invoke-virtual {{p1}}, Landroid/media/MediaPlayer;->prepare()V

    invoke-virtual {{p1}}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    invoke-static {{v0}}, {EG}->clipStarted(I)V

    .line 74
    invoke-virtual {{p1}}, Landroid/media/MediaPlayer;->start()V
""")
patch(CP, """.method private static final play$lambda$2$lambda$0(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 71
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V
""", f""".method private static final play$lambda$2$lambda$0(Landroid/media/MediaPlayer;)V
    .locals 0

    invoke-static {{}}, {EG}->clipFinished()V

    .line 71
    invoke-virtual {{p0}}, Landroid/media/MediaPlayer;->release()V
""")
patch(CP, """.method private static final play$lambda$2$lambda$1(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 72
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V
""", f""".method private static final play$lambda$2$lambda$1(Landroid/media/MediaPlayer;II)Z
    .locals 0

    invoke-static {{}}, {EG}->clipFinished()V

    .line 72
    invoke-virtual {{p0}}, Landroid/media/MediaPlayer;->release()V
""")

# ---------- 4. ListeningService.handleRecognized: echo + miss survival ----------
# Preserve normalized text in v1 before p2 is overwritten by Mode.COMMAND.
patch(LS, """    .line 588
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object p2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne p1, p2, :cond_5

    .line 589
""", f"""    .line 588
    move-object v1, p2

    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object p2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne p1, p2, :cond_5

    invoke-static {{v1}}, {EG}->isEchoOnly(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {{}}, {EG}->onCommandMiss()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_fix_miss_giveup

    sget-object p1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {{p1}}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    if-eqz p1, :cond_fix_miss_hint

    const-string p2, "{esc('عيد تاني؟')}"

    invoke-virtual {{p1, p2}}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_fix_miss_hint
    sget-object p1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {{p1}}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    if-eqz p1, :cond_fix_miss_done

    const-string p2, "{esc('جرّب تقول «اضغط 7» أو «افتح الكاميرا»')}"

    invoke-virtual {{p1, p2}}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    :cond_fix_miss_done
    invoke-direct {{p0}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void

    :cond_fix_miss_giveup
    invoke-static {{}}, {EG}->resetCommand()V

    .line 589
""")

# Echo-only decode in COMMAND: ignore silently BEFORE dedupe/lastHeard
# update, so leaked feedback echo neither counts as a miss nor re-arms
# the timeout clock (simulator echo_leak case).
patch(LS, """.method private final handleRecognized(Ljava/lang/String;J)V
    .locals 5

    .line 579
""", f""".method private final handleRecognized(Ljava/lang/String;J)V
    .locals 5

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v0, v1, :cond_fix_echo_check_done

    invoke-static {{p1}}, {EG}->isEchoOnly(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fix_echo_check_done

    return-void

    :cond_fix_echo_check_done
    .line 579
""")

# Wake match: fresh COMMAND window.
patch(LS, """    .line 603
    :cond_c
    :goto_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;
""", f"""    .line 603
    :cond_c
    :goto_0
    invoke-static {{}}, {EG}->onWake()V

    invoke-direct {{p0}}, Lcom/ousha/voiceaccess/service/ListeningService;->getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;
""")

# Command routed (handleRecognized): reset attempts before returning to WAKE.
patch(LS, """    invoke-virtual {p3, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    .line 621
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;
""", f"""    invoke-virtual {{p3, p1, p2}}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    invoke-static {{}}, {EG}->resetCommand()V

    .line 621
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;
""")

# One-breath remainder routed (fixMaybeFlushUtterance): reset attempts.
patch(LS, """    invoke-virtual {v3, v2, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;
""", f"""    invoke-virtual {{v3, v2, v1}}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    invoke-static {{}}, {EG}->resetCommand()V

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;
""")

# ---------- 5. listenLoop: drop mic frames while feedback clip plays ----------
patch(LS, """    .line 473
    :cond_9
    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeResetStream()V
""", f"""    .line 473
    :cond_9
    invoke-static {{}}, {EG}->isMuted()Z

    move-result v14

    if-eqz v14, :cond_fix_not_muted

    invoke-static {{}}, {EG}->noteMutedFrame()Z

    move-result v14

    if-eqz v14, :cond_fix_muted_skip

    invoke-direct {{v1}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixClearEchoState()V

    :cond_fix_muted_skip
    move v9, v5

    goto :cond_10

    :cond_fix_not_muted
    invoke-static {{}}, {EG}->consumeUnmute()Z

    move-result v14

    if-eqz v14, :cond_fix_unmuted_done

    invoke-direct {{v1}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixClearEchoState()V

    move v9, v5

    :cond_fix_unmuted_done
    invoke-direct {{v1}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeResetStream()V
""")

# COMMAND timeout: reset attempts.
patch(LS, """    .line 507
    sget-object v2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V
""", f"""    .line 507
    sget-object v2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-static {{}}, {EG}->resetCommand()V

    invoke-direct {{v1}}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V
""")

# fixClearEchoState helper appended.
helper = """
.method private final fixClearEchoState()V
    .locals 1

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/EnergyGate;->reset()V

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void
.end method
"""
t = LS.read_text(encoding="utf-8")
assert "fixClearEchoState" in t  # call sites above
assert ".method private final fixClearEchoState" not in t
LS.write_text(t.rstrip() + "\n" + helper, encoding="utf-8")
print("fixClearEchoState helper appended")

# ---------- 6. OverlayManager: banner hide timer + hide on stop ----------
for sig in ["setHeard(Ljava/lang/String;)V", "setResult(Ljava/lang/String;)V",
            "setHint(Ljava/lang/String;)V", "setProgress(Z)V"]:
    patch(OM, f".method public final {sig}\n    .locals 2\n",
          f".method public final {sig}\n    .locals 2\n\n    invoke-static {{p0}}, {FT}->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V\n")
patch(OM, """.method public final setListening(Z)V
    .locals 2
""", f""".method public final setListening(Z)V
    .locals 2

    if-eqz p1, :cond_fix_listening_off

    invoke-static {{p0}}, {FT}->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    goto :cond_fix_listening_done

    :cond_fix_listening_off
    invoke-static {{p0}}, {FT}->hideNow(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    :cond_fix_listening_done
""")

# SoutakService.setListening(false): wire hideFeedbackBar directly too.
patch(SS, """    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListening(Z)V

    :cond_0
    return-void
.end method

.method public final showFeedback(Ljava/lang/String;)V
""", """    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListening(Z)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFeedbackBar()V

    :cond_0
    return-void
.end method

.method public final showFeedback(Ljava/lang/String;)V
""")

# ---------- 7. Wizard: no bottom panel; enrollment auto-save at 3/3 ----------
patch(WZ, """    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->render()V

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V

    return-void
.end method
""", """    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->render()V

    return-void
.end method
""")

autosave = """
.method private final fixMaybeAutoSaveWake()V
    .locals 5

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->wakeForms:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_fix_autosave
    if-ge v2, v1, :cond_fix_autosave_check

    aget-object v4, v0, v2

    if-eqz v4, :cond_fix_autosave_next

    add-int/lit8 v3, v3, 0x1

    :cond_fix_autosave_next
    add-int/lit8 v2, v2, 0x1

    goto :goto_fix_autosave

    :cond_fix_autosave_check
    const/4 v0, 0x3

    if-ne v3, v0, :cond_fix_autosave_done

    const-string v0, "SoutakFix"

    const-string v1, "wake enrollment 3/3: auto-save"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->saveWakeWord()V

    :cond_fix_autosave_done
    return-void
.end method

.method public static final synthetic access$fixMaybeAutoSaveWake(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->fixMaybeAutoSaveWake()V

    return-void
.end method
"""
t = WZ.read_text(encoding="utf-8")
assert "fixMaybeAutoSaveWake" not in t
WZ.write_text(t.rstrip() + "\n" + autosave, encoding="utf-8")
print("fixMaybeAutoSaveWake appended")

patch(ENR, """    aput-object p2, v0, p1

    goto :goto_0
""", """    aput-object p2, v0, p1

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v2}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$fixMaybeAutoSaveWake(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V

    goto :goto_0
""")

print("PATCH6 OK")
