#!/usr/bin/env python3
"""Apply Fix112 smali hooks to tree-1.0.12 (copied from tree-1.0.11).
Each edit is asserted present exactly once; any miss aborts (no partial tree).
Run from ~/workspace/soutak-kefaya: python3 fix112/patch112.py
"""
import sys

TREE = "tree-1.0.12"
FIX = "Lcom/ousha/voiceaccess/fix/Fix112;"

def edit(path, old, new, count=1):
    with open(path, encoding="utf-8") as f:
        s = f.read()
    n = s.count(old)
    assert n == count, f"{path}: expected {count}x, found {n}x: {old[:90]!r}"
    s = s.replace(old, new)
    with open(path, "w", encoding="utf-8") as f:
        f.write(s)
    print(f"OK {path}: {old[:60]!r}...")

# 1. TaughtFuzzy.choose head: referenceMatch BEFORE Fix111.preChoose
edit(f"{TREE}/smali/com/ousha/voiceaccess/fix/TaughtFuzzy.smali",
"""    invoke-static/range {p0 .. p2}, Lcom/ousha/voiceaccess/fix/Fix111;->preChoose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v35

    if-eqz v35, :fix111_choose_cont""",
"""    invoke-static/range {p0 .. p2}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceMatch(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v35

    if-eqz v35, :fix112_choose_cont

    return-object v35

    :fix112_choose_cont

    invoke-static/range {p0 .. p2}, Lcom/ousha/voiceaccess/fix/Fix111;->preChoose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v35

    if-eqz v35, :fix111_choose_cont""")

# 2. ListeningService.handleRecognized cond_d: Fix112.allowInWake replaces MediaAudioGuard
edit(f"{TREE}/smali/com/ousha/voiceaccess/service/ListeningService.smali",
"""    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->allowInWake(Landroid/content/Context;Ljava/lang/String;)Z""",
"""    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/Fix112;->allowInWake(Landroid/content/Context;Ljava/lang/String;)Z""")

LS = f"{TREE}/smali/com/ousha/voiceaccess/service/ListeningService.smali"
# 3a. cond_f: clear lastPolledText after a successful route
edit(LS,
"""    invoke-virtual {p3, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V""",
"""    invoke-virtual {p3, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fix112_noclear

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    :fix112_noclear

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V""")
# 3b. one-breath flush path: same clear after route
edit(LS,
"""    invoke-virtual {v3, v2, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V""",
"""    invoke-virtual {v3, v2, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fix112_noclear2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    :fix112_noclear2

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V""")
# 4. flush guard 1500 ms -> 400 ms (fixMaybeFlushUtterance only: 0x5dc const)
with open(LS, encoding="utf-8") as f:
    ls = f.read()
start = ls.index(".method private final fixMaybeFlushUtterance(J)V")
end = ls.index(".end method", start)
seg = ls[start:end]
assert seg.count("const-wide/16 v2, 0x5dc") == 1, "flush guard 0x5dc not found once"
seg2 = seg.replace("const-wide/16 v2, 0x5dc", "const-wide/16 v2, 0x190")
ls = ls[:start] + seg2 + ls[end:]
with open(LS, "w", encoding="utf-8") as f:
    f.write(ls)
print("OK ListeningService: flush guard 0x5dc -> 0x190 (400ms)")

# 5. TaughtStore.save head: closeLabel + expandForms chained after mergeForms
edit(f"{TREE}/smali/com/ousha/voiceaccess/data/TaughtStore.smali",
"""    invoke-static/range {p0 .. p3}, Lcom/ousha/voiceaccess/fix/Fix111;->mergeForms(Lcom/ousha/voiceaccess/data/TaughtStore;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p3
""",
"""    invoke-static/range {p0 .. p3}, Lcom/ousha/voiceaccess/fix/Fix111;->mergeForms(Lcom/ousha/voiceaccess/data/TaughtStore;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/Fix112;->closeLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3}, Lcom/ousha/voiceaccess/fix/Fix112;->expandForms(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p3
""")

# 6a. TeachAppActivity.renderTeach: «سجّل القفل» button below the record button
edit(f"{TREE}/smali/com/ousha/voiceaccess/ui/TeachAppActivity.smali",
"""    iput-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->recordButton:Landroid/widget/Button;

    .line 210
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->updateRecordButton()V""",
"""    iput-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->recordButton:Landroid/widget/Button;

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v5, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$5;

    invoke-direct {v5, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$5;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v6, "\\u0633\\u062c\\u0651\\u0644 \\u0627\\u0644\\u0642\\u0641\\u0644"

    invoke-virtual {v4, v2, v3, v6, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addButton(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v4

    .line 210
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->updateRecordButton()V""")
# 6b. instruction text: + 9 written phrasings
edit(f"{TREE}/smali/com/ousha/voiceaccess/ui/TeachAppActivity.smali",
"""\\u0643\\u0644 \\u062a\\u0633\\u062c\\u064a\\u0644\\u0629 \\u0647\\u062a\\u0638\\u0647\\u0631\\u0644\\u0643 \\u0633\\u0645\\u0639\\u0647\\u0627 \\u0625\\u0632\\u0627\\u064a.\"""",
"""\\u0643\\u0644 \\u062a\\u0633\\u062c\\u064a\\u0644\\u0629 \\u0647\\u062a\\u0638\\u0647\\u0631\\u0644\\u0643 \\u0633\\u0645\\u0639\\u0647\\u0627 \\u0625\\u0632\\u0627\\u064a. \\u0648\\u0627\\u0644\\u0628\\u0631\\u0646\\u0627\\u0645\\u062c \\u0628\\u064a\\u0636\\u064a\\u0641 9 \\u0635\\u064a\\u063a \\u0645\\u0643\\u062a\\u0648\\u0628\\u0629 \\u0644\\u0648\\u062d\\u062f\\u0647 \\u0644\\u0643\\u0644 \\u0623\\u0645\\u0631.\"""")

# 7a. StreamAligner cond_24: reference hit is early-eligible too.
# CORRECTED (audit 2026-12-12): the first version wrote `if-nez p1, :goto_b`,
# which inverted the baseline (E=0 fired, E=1 needed ref). The OR must
# preserve the baseline exactly when ref is false: E=1 -> goto_b (v4=1);
# E=0 -> check ref; R=0 -> cond_25 (v4=0); R=1 -> goto_b (v4=1).
edit(f"{TREE}/smali/com/ousha/voiceaccess/fix/StreamAligner.smali",
"""    :cond_24
    :goto_a
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix111;->earlyTaughtCloseOk()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_b""",
"""    :cond_24
    :goto_a
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix111;->earlyTaughtCloseOk()Z

    move-result p1

    if-eqz p1, :fix112_check_ref

    goto :goto_b

:fix112_check_ref
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_b""")
# 7b. StreamAligner cond_26: reference hit bypasses Aligner109.gate hold.
# CORRECTED (audit 2026-12-12): the first version wrote
# `referenceEarlyOk -> v4; if-nez v4, :gate_fire`, which fired when ref was
# FALSE and gated when TRUE. The bypass must preserve the baseline exactly
# when ref is false: R=1 -> fire directly; R=0 -> baseline gate call.
edit(f"{TREE}/smali/com/ousha/voiceaccess/fix/StreamAligner.smali",
"""    :cond_26
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/Aligner109;->gate(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :gate_fire""",
"""    :cond_26
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result v4

    if-eqz v4, :fix112_call_gate

    goto :gate_fire

:fix112_call_gate
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/Aligner109;->gate(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :gate_fire""")

# 8. ActionExec.execute head: WRITE_SETTINGS gate for BRIGHT_*
edit(f"{TREE}/smali/com/ousha/voiceaccess/fix/ActionExec.smali",
""".method public static execute(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 50
    const-string p2, "ACTION:\"""",
""".method public static execute(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/Fix112;->brightGate(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fix112_bright_cont

    const/4 v0, 0x0

    return v0

    :fix112_bright_cont

    .line 50
    const-string p2, "ACTION:\"""")

# 9. apktool.yml version bump
edit(f"{TREE}/apktool.yml", "  versionCode: 12\n  versionName: 1.0.11",
     "  versionCode: 13\n  versionName: 1.0.12")

print("patch112: all edits applied")
