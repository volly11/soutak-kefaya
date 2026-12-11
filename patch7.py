#!/usr/bin/env python3
"""1.0.5 asserted smali patches. Every replacement must match exactly once."""
import pathlib, sys
ROOT = pathlib.Path.home() / "workspace/soutak-kefaya/tree-1.0.5"
count = 0
def patch(rel, old, new):
    global count
    p = ROOT / rel
    s = p.read_text(encoding="utf-8")
    n = s.count(old)
    if n != 1:
        print(f"FAIL {rel}: anchor count={n}\n---\n{old[:300]}")
        sys.exit(1)
    p.write_text(s.replace(old, new), encoding="utf-8")
    count += 1
    print(f"ok {count}: {rel}")

S = "smali/com/ousha/voiceaccess/"
# 1 version
patch("apktool.yml", "  versionCode: 5\n  versionName: 1.0.4",
      "  versionCode: 6\n  versionName: 1.0.5")
patch(S+"ui/AboutActivity.smali", 'const-string p0, "1.0.4"', 'const-string p0, "1.0.5"')
# 2 manifest explicit stopWithTask=false
patch("AndroidManifest.xml",
 '<service android:exported="false" android:foregroundServiceType="microphone" android:name="com.ousha.voiceaccess.service.ListeningService"/>',
 '<service android:exported="false" android:foregroundServiceType="microphone" android:name="com.ousha.voiceaccess.service.ListeningService" android:stopWithTask="false"/>')
# 3 RegistryMatcher.match -> exact scan + TaughtFuzzy.choose
patch(S+"engine/RegistryMatcher.smali", """.method public final match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 1

    const-string v0, "rawText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->scan(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    return-object p0
.end method""",
""".method public final match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 3

    const-string v0, "rawText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->scan(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->learnedProvider:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

    invoke-static {p1, v2, v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->choose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p0

    return-object p0
.end method""")
# 4 CommandRouter route log at head (v1=match, v2=rawNormalized)
patch(S+"service/CommandRouter.smali", """    const-string v3, "rawNormalized"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
""",
"""    const-string v3, "rawNormalized"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)V
""")
# 5 Teach save: typed label becomes stored forms (v0=label, v4=forms)
patch(S+"ui/TeachAppActivity$renderTeach$4.smali", """    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v0, v3, v4}, Lcom/ousha/voiceaccess/data/TaughtStore;->save(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)J""",
"""    invoke-static {v0, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->formsWithLabel(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v0, v3, v4}, Lcom/ousha/voiceaccess/data/TaughtStore;->save(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)J""")
# 6 MyTaughtApps edit label: label forms refreshed (p0=label, p2=forms)
patch(S+"ui/MyTaughtAppsActivity.smali", """    invoke-virtual {p2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p3, v0, v1, p0, p2}, Lcom/ousha/voiceaccess/data/TaughtStore;->update(JLjava/lang/String;Ljava/util/List;)I""",
"""    invoke-virtual {p2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->formsWithLabel(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p3, v0, v1, p0, p2}, Lcom/ousha/voiceaccess/data/TaughtStore;->update(JLjava/lang/String;Ljava/util/List;)I""")
# 7 Enrollment: preserve transcription, show it before save
patch(S+"ui/TeachAppActivity$enrollment$3.smali", """    :cond_0
    iget-object p2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;""",
"""    :cond_0
    move-object v0, p2

    iget-object p2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;""")
patch(S+"ui/TeachAppActivity$enrollment$3.smali", r"""    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0627\u062a\u0633\u062c\u0651\u0644 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u0635\u064a\u063a\u0629"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2""",
"""    invoke-static {v0, p2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->teachStatus(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2""")
# 8 Overlay RTL apply at end of ensureFeedbackBar (v0=root, v4=row)
patch(S+"service/OverlayManager.smali", """    .line 330
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;""",
"""    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->heardView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->resultView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintView:Landroid/widget/TextView;

    invoke-static {v0, v4, v1, v2, v3}, Lcom/ousha/voiceaccess/fix/RtlBanner;->apply(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 330
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;""")
# 9 Overlay setter transforms
for line, field, fn in [(370, "heardView", "heard"), (378, "resultView", "result"), (408, "hintView", "hint")]:
    reg = "p0" if field == "resultView" else "v0"
    patch(S+"service/OverlayManager.smali", f"""    .line {line}
    invoke-direct {{p0}}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFeedbackBarLocked()V

    .line {line+1}
    iget-object {reg}, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->{field}:Landroid/widget/TextView;""",
f"""    .line {line}
    invoke-direct {{p0}}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFeedbackBarLocked()V

    invoke-static {{p1}}, Lcom/ousha/voiceaccess/fix/RtlBanner;->{fn}(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line {line+1}
    iget-object {reg}, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->{field}:Landroid/widget/TextView;""")
# 10 Dispatcher rank: unrelated (-1) skipped; polarity: if-ltz -> loop head :cond_2
old_rank = """    .line 732
    invoke-static {v8, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move v5, v4

    goto :goto_2

    :cond_4
    const/4 v9, 0x2

    .line 733
    invoke-static {v8, p1, v4, v9, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    invoke-static {p1, v8, v4, v9, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_2

    .line 734
    :cond_5
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8, v0, v4, v9, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    invoke-static {v0, v8, v4, v9, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    :cond_6
    move v5, v9

    .line 737
    :cond_7
    :goto_2
"""
patch(S+"service/ActionDispatcher.smali", old_rank,
"""    invoke-static {v8, p1}, Lcom/ousha/voiceaccess/fix/AppLabelRank;->rank(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_2

""")
# 11 ListeningService onDestroy head + onTaskRemoved
patch(S+"service/ListeningService.smali", """.method public onDestroy()V
    .locals 4

    .line 354
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V
""",
""".method public onDestroy()V
    .locals 4

    .line 354
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->onServiceDestroy(Landroid/content/Context;Z)V
""")
patch(S+"service/ListeningService.smali", """
.method public onStartCommand(Landroid/content/Intent;II)I""",
"""
.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->onTaskRemoved(Landroid/content/Context;ZZ)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I""")
# 12 STOP: explicit stop clears pause + cancels restart (v2 free)
patch(S+"service/ListeningService.smali", """    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopListening()V""",
"""    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->cancelRestart(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopListening()V""")
# 13 PAUSE persists (v1=1)
patch(S+"service/ListeningService.smali", """    :cond_fix_not_pause
    const-string v1, "com.ousha.voiceaccess.action.TOGGLE\"""",
"""    :cond_fix_not_pause
    const-string v1, "com.ousha.voiceaccess.action.TOGGLE\"""") if False else None
patch(S+"service/ListeningService.smali", """    if-eqz v1, :cond_fix_not_pause

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V""",
"""    if-eqz v1, :cond_fix_not_pause

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V""")
# 14 TOGGLE off persists pause / on clears it
patch(S+"service/ListeningService.smali", """    if-eqz v1, :cond_fix_toggle_on

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V""",
"""    if-eqz v1, :cond_fix_toggle_on

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V""")
patch(S+"service/ListeningService.smali", """    :cond_fix_toggle_on
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V""",
"""    :cond_fix_toggle_on
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V""")
# 15 default START/RESUME clears persisted pause
patch(S+"service/ListeningService.smali", """    :cond_fix_not_toggle
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V""",
"""    :cond_fix_not_toggle
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V""")
# 16 refusal paths mark refused before stopSelf (exit audit unchanged)
patch(S+"service/ListeningService.smali", """    const-string v2, "foreground refused: RECORD_AUDIO not granted\"""",
"""    const-string v2, "foreground refused: RECORD_AUDIO not granted\"""") if False else None
for anchor in ['"foreground refused: RECORD_AUDIO not granted"',
               '"resume refused: RECORD_AUDIO not granted"',
               '"stopSelf after foreground failure"']:
    # insert markRefused immediately before the stopSelf that follows anchor:
    # handled by unique two-line anchors below instead
    pass
patch(S+"service/ListeningService.smali", """    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    const/4 v0, 0x0

    return v0""",
"""    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->markRefused()V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    const/4 v0, 0x0

    return v0""")
patch(S+"service/ListeningService.smali", """    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void

    .line 383""",
"""    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->markRefused()V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void

    .line 383""")
patch(S+"service/ListeningService.smali", """    const-string v2, "stopSelf after foreground failure"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V""",
"""    const-string v2, "stopSelf after foreground failure"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->markRefused()V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V""")
# 17 SoutakService: accessibility destroy no longer stops listening
patch(S+"service/SoutakService.smali", """    :cond_0
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->stop(Landroid/content/Context;)V

    return-void
.end method""",
"""    :cond_0
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->onAccessibilityDestroy(Landroid/content/Context;)V

    return-void
.end method""")
# 18 SoutakService auto-start respects persisted pause
# polarity: isPaused true -> fallthrough sets enabled v2=0; false -> skip
patch(S+"service/SoutakService.smali", """    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 173""",
"""    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->isPaused(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_fix_not_paused

    const/4 v2, 0x0

    :cond_fix_not_paused
    .line 173""")
print(f"PATCHES APPLIED: {count}")
