.class public final Lcom/ousha/voiceaccess/ui/SettingsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingsActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0014J\u001a\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016J\u0008\u0010\u000e\u001a\u00020\u0006H\u0014J\u0008\u0010\u000f\u001a\u00020\u0006H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/SettingsActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "capturingKey",
        "",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onKeyDown",
        "keyCode",
        "",
        "event",
        "Landroid/view/KeyEvent;",
        "onResume",
        "render",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private capturingKey:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method public static final synthetic access$setCapturingKey$p(Lcom/ousha/voiceaccess/ui/SettingsActivity;Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity;->capturingKey:Z

    return-void
.end method

.method private final render()V
    .locals 20

    move-object/from16 v0, p0

    .line 60
    sget-object v1, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    move-object v10, v0

    check-cast v10, Landroid/content/Context;

    invoke-virtual {v1, v10}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 61
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v2, v10}, Lcom/ousha/voiceaccess/ui/UiKit;->screenRoot(Landroid/content/Context;)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/ScrollView;

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/LinearLayout;

    .line 62
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 63
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v3, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0648\u0635\u0648\u0644 \u0627\u0644\u0635\u0648\u062a\u064a"

    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 66
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v3, "\u0645\u0633\u0627\u0639\u062f\u0629"

    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 67
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$1;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$1;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0648\u0635\u0648\u0644 \u0627\u0644\u0635\u0648\u062a\u064a"

    const-string v6, "\u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0645\u0631\u062a\u0628\u0629 \u062d\u0633\u0628 \u0627\u0644\u0641\u0626\u0629"

    move-object v3, v11

    move-object v4, v10

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 70
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$2;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$2;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0627\u0644\u0645\u0633\u0627\u0639\u062f\u0629 \u0648\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    const-string v6, "\u0645\u0644\u0627\u062d\u0638\u0627\u062a\u0643 \u2014 \u0645\u062d\u0644\u064a\u0629 \u0639\u0644\u0649 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646\u060c \u0645\u0634 \u0628\u062a\u062a\u0628\u0639\u062a"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 73
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0627\u0641\u062a\u062d \u0627\u0644\u0634\u0631\u062d"

    const-string v6, "\u0627\u0644\u0634\u0631\u062d \u0627\u0644\u062a\u0641\u0627\u0639\u0644\u064a \u2014 8 \u062f\u0631\u0648\u0633"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 79
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$4;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$4;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0639\u0644\u0651\u0645 \u0628\u0631\u0646\u0627\u0645\u062c \u062c\u062f\u064a\u062f"

    const-string v6, "\u0633\u062c\u0651\u0644 \u0627\u0633\u0645 \u0628\u0631\u0646\u0627\u0645\u062c \u0628\u0635\u0648\u062a\u0643 \u0648\u0627\u0643\u062a\u0628\u0647 \u2014 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u064a\u0641\u062a\u062d\u0647"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/TeachActionLauncher;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/TeachActionLauncher;-><init>(Landroid/content/Context;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0639\u0644\u0651\u0645 \u0623\u0645\u0631"

    const-string v6, "\u0627\u0642\u0641\u0644 \u0628\u0631\u0646\u0627\u0645\u062c \u2014 \u062a\u0646\u0642\u0651\u0644 \u0648\u0641\u064a\u062f\u064a\u0648 \u0648\u0645\u0643\u0627\u0644\u0645\u0627\u062a \u0628\u0635\u0648\u062a\u0643"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 82
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$5;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$5;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0628\u0631\u0627\u0645\u062c\u064a \u0627\u0644\u0644\u064a \u0639\u0644\u0651\u0645\u062a\u0647\u0627"

    const-string v6, "\u0639\u062f\u0651\u0644 \u0623\u0648 \u0627\u0645\u0633\u062d \u0623\u064a \u0628\u0631\u0646\u0627\u0645\u062c \u0639\u0644\u0651\u0645\u062a\u0647"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 85
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$6;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$6;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0633\u062c\u064a\u0644 \u0643\u0644\u0645\u0629 \u0627\u0644\u062a\u0646\u0628\u064a\u0647 \u0648\u0627\u0644\u0623\u0631\u0642\u0627\u0645"

    const-string v6, "\u0633\u062c\u0651\u0644 \u00ab\u064a\u0627 \u0628\u0637\u0644\u00bb \u0648\u0627\u0644\u0623\u0631\u0642\u0627\u0645 \u0628\u0635\u0648\u062a\u0643 \u0645\u0646 \u062c\u062f\u064a\u062f"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 97
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v3, "\u062a\u0641\u0636\u064a\u0644\u0627\u062a \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0635\u0648\u062a\u064a\u0629"

    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 98
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 102
    const-string v3, "require_verbs"

    const/4 v12, 0x0

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 98
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$7;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$7;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0627\u0634\u062a\u0631\u0627\u0637 \u0627\u0644\u0623\u0641\u0639\u0627\u0644"

    const-string v6, "\u0627\u0634\u062a\u0631\u0627\u0637 \u0623\u0641\u0639\u0627\u0644 (\u0645\u062b\u0644 \u00ab\u0627\u0636\u063a\u0637\u00bb \u0623\u0648 \u00ab\u0627\u0641\u062a\u062d\u00bb) \u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 106
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 110
    const-string v3, "timeout_after_no_speech"

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 106
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$8;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$8;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0625\u064a\u0642\u0627\u0641 \u0628\u0639\u062f \u063a\u064a\u0627\u0628 \u0627\u0644\u0643\u0644\u0627\u0645"

    const-string v6, "\u064a\u0648\u0642\u0641 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0628\u0639\u062f 30 \u062b\u0627\u0646\u064a\u0629 \u0644\u0648 \u0645\u0641\u064a\u0634 \u0643\u0644\u0627\u0645"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 114
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 118
    const-string v3, "focus_mode"

    const/4 v13, 0x1

    invoke-interface {v1, v3, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 114
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$9;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$9;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0648\u0636\u0639 \u0627\u0644\u062a\u0631\u0643\u064a\u0632"

    const-string v6, "\u0644\u0645\u0627 \u064a\u062a\u0641\u0639\u0644\u060c \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0628\u064a\u0631\u0643\u0651\u0632 \u0639\u0644\u0649 \u0627\u0644\u0635\u0648\u062a \u0627\u0644\u0644\u064a \u062c\u0627\u064a \u0645\u0646 \u0642\u062f\u0627\u0645 \u0627\u0644\u062c\u0647\u0627\u0632. \u0628\u064a\u0633\u0627\u0639\u062f \u0641\u064a \u0641\u0644\u062a\u0631\u0629 \u0627\u0644\u0636\u0648\u0636\u0627\u0621 \u0648\u0627\u0644\u0623\u0635\u0648\u0627\u062a \u0627\u0644\u062a\u0627\u0646\u064a\u0629"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 124
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v3, "\u0627\u0644\u062a\u0641\u0639\u064a\u0644"

    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 125
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 129
    const-string v3, "activation_button"

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 125
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$10;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$10;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0632\u0631 \u0627\u0644\u062a\u0641\u0639\u064a\u0644"

    const-string v6, "\u0627\u0639\u0631\u0636 \u0632\u0631 \u0644\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0645\u0646 \u0623\u064a \u0634\u0627\u0634\u0629"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 133
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 135
    const-string v3, "\u0645\u0644\u062d\u0648\u0638\u0629: \u0632\u0631 \u0627\u0644\u062a\u0641\u0639\u064a\u0644 \u0647\u0648 \u0632\u0631 \u0627\u062e\u062a\u0635\u0627\u0631 \u0627\u0644\u0648\u0635\u0648\u0644 \u0628\u062a\u0627\u0639 \u0627\u0644\u0646\u0638\u0627\u0645 \u2014 \u0645\u0634 \u0632\u0631 \u0639\u0627\u0626\u0645 \u0645\u0646\u0641\u0635\u0644 (\u0633\u0644\u0648\u0643 \u0646\u0633\u062e\u0629 17.0)."

    .line 133
    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addNote(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    const/4 v14, 0x3

    .line 138
    new-array v7, v14, [Ljava/lang/String;

    const-string v2, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u062f\u0627\u064a\u0645\u064b\u0627"

    aput-object v2, v7, v12

    .line 139
    const-string v2, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0625\u0644\u0627 \u0644\u0648 \u0637\u0644\u0628\u062a \u0627\u0644\u0625\u064a\u0642\u0627\u0641 \u0642\u0628\u0644 \u0643\u062f\u0647"

    aput-object v2, v7, v13

    .line 140
    const-string v2, "\u0644\u0627 \u062a\u0628\u062f\u0623 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0623\u0628\u062f\u064b\u0627"

    const/4 v15, 0x2

    aput-object v2, v7, v15

    .line 143
    new-array v2, v14, [Ljava/lang/String;

    const-string v3, "always"

    aput-object v3, v2, v12

    .line 144
    const-string v3, "last_state"

    aput-object v3, v2, v13

    .line 145
    const-string v4, "never"

    aput-object v4, v2, v15

    .line 148
    const-string v4, "listening_on_screen_wake"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 147
    invoke-static {v2, v3}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 149
    invoke-static {v3, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 150
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v4, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$11;

    invoke-direct {v4, v1, v2}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$11;-><init>(Landroid/content/SharedPreferences;[Ljava/lang/String;)V

    move-object v9, v4

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0633\u0644\u0648\u0643 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0639\u0646\u062f \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v6, ""

    move-object v2, v3

    move-object v3, v11

    move-object v4, v10

    invoke-virtual/range {v2 .. v9}, Lcom/ousha/voiceaccess/ui/UiKit;->addListRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILkotlin/jvm/functions/Function1;)Landroid/widget/Spinner;

    .line 159
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 163
    const-string v3, "activate_for_incoming_calls"

    invoke-interface {v1, v3, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 159
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$12;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$12;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0627\u0644\u062a\u0641\u0639\u064a\u0644 \u0644\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a \u0627\u0644\u0648\u0627\u0631\u062f\u0629"

    const-string v6, "\u0634\u063a\u0651\u0644 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0644\u0645\u0627 \u062a\u064a\u062c\u064a \u0645\u0643\u0627\u0644\u0645\u0629"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 167
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 171
    const-string v3, "active_during_calls"

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 167
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$13;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$13;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0646\u0634\u0637 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a"

    const-string v6, "\u062e\u0644\u0651\u064a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0634\u063a\u0627\u0644 \u0623\u062b\u0646\u0627\u0621 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0627\u062a"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 177
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v3, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f"

    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 178
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$14;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$14;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v3

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0625\u0639\u062f\u0627\u062f \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    const-string v6, "\u064a\u0641\u062a\u062d \u0645\u0639\u0627\u0644\u062c \u0627\u0644\u0625\u0639\u062f\u0627\u062f"

    move-object v3, v11

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 181
    const-string v2, "activation_keycode"

    const/4 v3, -0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 182
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    if-ltz v2, :cond_0

    .line 185
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0627\u0644\u062d\u0627\u0644\u064a: \u0643\u0648\u062f "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u2014 \u062f\u0648\u0633 \u0639\u0634\u0627\u0646 \u062a\u063a\u064a\u0651\u0631\u0647"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "\u062f\u0648\u0633 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0627\u0644\u0644\u064a \u0639\u0627\u064a\u0632\u0647"

    :goto_0
    move-object v6, v2

    .line 182
    new-instance v2, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;

    invoke-direct {v2, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v2

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0636\u0628\u0637 \u0645\u0641\u062a\u0627\u062d \u0627\u0644\u062a\u0641\u0639\u064a\u0644"

    move-object v2, v3

    move-object v3, v11

    move-object v4, v10

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 195
    new-array v7, v15, [Ljava/lang/String;

    const-string v2, "\u062f\u0648\u0633\u0629 \u062a\u0634\u063a\u0651\u0644 \u0648\u062f\u0648\u0633\u0629 \u062a\u0648\u0642\u0651\u0641"

    aput-object v2, v7, v12

    .line 196
    const-string v2, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627 \u062a\u0634\u063a\u0651\u0644 \u0648\u0633\u064a\u0628 \u062a\u0648\u0642\u0651\u0641"

    aput-object v2, v7, v13

    .line 199
    new-array v2, v15, [Ljava/lang/String;

    const-string v3, "tap"

    aput-object v3, v2, v12

    .line 200
    const-string v4, "hold"

    aput-object v4, v2, v13

    .line 204
    const-string v4, "activation_key_behavior"

    .line 203
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 202
    invoke-static {v2, v3}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 207
    invoke-static {v3, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 208
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v4, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$16;

    invoke-direct {v4, v1, v2}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$16;-><init>(Landroid/content/SharedPreferences;[Ljava/lang/String;)V

    move-object v9, v4

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0633\u0644\u0648\u0643 \u0645\u0641\u062a\u0627\u062d \u0627\u0644\u062a\u0641\u0639\u064a\u0644"

    const-string v6, ""

    move-object v2, v3

    move-object v3, v11

    move-object v4, v10

    invoke-virtual/range {v2 .. v9}, Lcom/ousha/voiceaccess/ui/UiKit;->addListRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILkotlin/jvm/functions/Function1;)Landroid/widget/Spinner;

    .line 219
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 223
    const-string v3, "recognize_common_icons"

    invoke-interface {v1, v3, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 219
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$17;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$17;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u062a\u0639\u0631\u0651\u0641 \u0639\u0644\u0649 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u0634\u0627\u0626\u0639\u0629"

    const-string v6, "\u0627\u0643\u062a\u0634\u0641 \u0623\u0633\u0645\u0627\u0621 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0627\u0644\u0634\u0627\u0626\u0639\u0629"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 227
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 229
    const-string v3, "\u0641\u064a \u0627\u0644\u0645\u0631\u062d\u0644\u0629 \u0627\u0644\u0623\u0648\u0644\u0649 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0627\u062a \u0628\u062a\u0627\u062e\u062f \u0623\u0631\u0642\u0627\u0645 \u0632\u064a\u0647\u0627 \u0632\u064a \u0623\u064a \u062d\u0627\u062c\u0629\u060c \u0648\u0627\u0644\u0627\u0633\u0645 \u0628\u064a\u064a\u062c\u064a \u0645\u0646 \u0648\u0635\u0641 \u0627\u0644\u0623\u064a\u0642\u0648\u0646\u0629 \u0644\u0648 \u0645\u0648\u062c\u0648\u062f \u2014 \u0627\u0644\u062a\u0633\u0645\u064a\u0629 \u0628\u0627\u0644\u0630\u0643\u0627\u0621 \u0627\u0644\u0627\u0635\u0637\u0646\u0627\u0639\u064a \u0645\u0631\u062d\u0644\u0629 \u062a\u0627\u0646\u064a\u0629."

    .line 227
    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addNote(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 233
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v3, "\u062e\u064a\u0627\u0631\u0627\u062a \u0623\u0643\u062a\u0631"

    invoke-virtual {v2, v11, v10, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    const/4 v9, 0x4

    .line 234
    new-array v7, v9, [Ljava/lang/String;

    const-string v2, "\u0627\u0644\u0623\u0641\u062a\u062d"

    aput-object v2, v7, v12

    const-string v2, "\u0641\u0627\u062a\u062d"

    aput-object v2, v7, v13

    const-string v16, "\u0645\u062a\u0648\u0633\u0637"

    aput-object v16, v7, v15

    const-string v2, "\u063a\u0627\u0645\u0642"

    aput-object v2, v7, v14

    .line 236
    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "lightest"

    aput-object v3, v2, v12

    .line 237
    const-string v3, "light"

    aput-object v3, v2, v13

    .line 238
    const-string v8, "medium"

    aput-object v8, v2, v15

    .line 239
    const-string v3, "dark"

    aput-object v3, v2, v14

    .line 242
    const-string v3, "label_contrast"

    invoke-interface {v1, v3, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 241
    invoke-static {v2, v3}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 243
    invoke-static {v3, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v17

    .line 244
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v4, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$18;

    invoke-direct {v4, v1, v2}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$18;-><init>(Landroid/content/SharedPreferences;[Ljava/lang/String;)V

    move-object/from16 v18, v4

    check-cast v18, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u062a\u0628\u0627\u064a\u0646 \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    const-string v6, ""

    move-object v2, v3

    move-object v3, v11

    move-object v4, v10

    move-object/from16 v19, v8

    move/from16 v8, v17

    move/from16 v17, v9

    move-object/from16 v9, v18

    invoke-virtual/range {v2 .. v9}, Lcom/ousha/voiceaccess/ui/UiKit;->addListRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILkotlin/jvm/functions/Function1;)Landroid/widget/Spinner;

    .line 247
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 251
    const-string v3, "show_borders"

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 247
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$19;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$19;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0625\u0638\u0647\u0627\u0631 \u0627\u0644\u062d\u062f\u0648\u062f"

    const-string v6, "\u062d\u0637 \u062d\u062f\u0648\u062f \u062d\u0648\u0627\u0644\u064a\u0646 \u0623\u064a \u062d\u0627\u062c\u0629 \u0639\u0644\u064a\u0647\u0627 \u062a\u0633\u0645\u064a\u0627\u062a"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    .line 255
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 259
    const-string v3, "grid_selection"

    invoke-interface {v1, v3, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 255
    new-instance v3, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$20;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$20;-><init>(Landroid/content/SharedPreferences;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0634\u0628\u0643\u0629"

    const-string v6, "\u0634\u063a\u0651\u0644 \u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0634\u0628\u0643\u0629"

    move-object v3, v11

    invoke-virtual/range {v2 .. v8}, Lcom/ousha/voiceaccess/ui/UiKit;->addSwitchRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)Landroidx/appcompat/widget/SwitchCompat;

    const/4 v2, 0x5

    .line 263
    new-array v7, v2, [Ljava/lang/String;

    const-string v3, "\u0627\u0644\u0623\u0635\u063a\u0631"

    aput-object v3, v7, v12

    const-string v3, "\u0635\u063a\u064a\u0631"

    aput-object v3, v7, v13

    aput-object v16, v7, v15

    const-string v3, "\u0643\u0628\u064a\u0631"

    aput-object v3, v7, v14

    const-string v3, "\u0627\u0644\u0623\u0643\u0628\u0631"

    aput-object v3, v7, v17

    .line 265
    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "smallest"

    aput-object v3, v2, v12

    .line 266
    const-string v3, "small"

    aput-object v3, v2, v13

    move-object/from16 v3, v19

    .line 267
    aput-object v3, v2, v15

    .line 268
    const-string v4, "large"

    aput-object v4, v2, v14

    .line 269
    const-string v4, "largest"

    aput-object v4, v2, v17

    .line 272
    const-string v4, "grid_size"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 271
    invoke-static {v2, v3}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    .line 273
    invoke-static {v3, v12}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    .line 274
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v4, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$21;

    invoke-direct {v4, v1, v2}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$21;-><init>(Landroid/content/SharedPreferences;[Ljava/lang/String;)V

    move-object v9, v4

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const-string v5, "\u062d\u062c\u0645 \u0627\u0644\u0634\u0628\u0643\u0629"

    const-string v6, ""

    move-object v2, v3

    move-object v3, v11

    move-object v4, v10

    invoke-virtual/range {v2 .. v9}, Lcom/ousha/voiceaccess/ui/UiKit;->addListRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;ILkotlin/jvm/functions/Function1;)Landroid/widget/Spinner;

    .line 279
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629"

    invoke-virtual {v1, v11, v10, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 280
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v1, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$22;

    invoke-direct {v1, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$22;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629"

    const-string v6, "\u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0623\u0648\u0641\u0644\u0627\u064a\u0646 \u0628\u0627\u0644\u0643\u0627\u0645\u0644 \u2014 \u0627\u0642\u0631\u0623 \u0627\u0644\u062a\u0641\u0627\u0635\u064a\u0644"

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 289
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 292
    sget-object v1, Lcom/ousha/voiceaccess/data/SessionLog;->INSTANCE:Lcom/ousha/voiceaccess/data/SessionLog;

    invoke-virtual {v1, v10}, Lcom/ousha/voiceaccess/data/SessionLog;->describeLastSession(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 289
    new-instance v1, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$23;

    invoke-direct {v1, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$23;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629 \u0648\u0627\u0644\u062d\u0631\u0627\u0631\u0629"

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 296
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v1, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$24;

    invoke-direct {v1, v0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$24;-><init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function0;

    const-string v5, "\u0639\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    const-string v6, "\u0627\u0644\u0646\u0633\u062e\u0629 \u0648\u0627\u0644\u0645\u062d\u0631\u0643 \u0648\u0627\u0644\u0631\u062e\u0635\u0629"

    invoke-virtual/range {v2 .. v7}, Lcom/ousha/voiceaccess/ui/UiKit;->addNavRow(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/LinearLayout;

    .line 301
    sget-object v0, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v1, ""

    invoke-virtual {v0, v11, v10, v1}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 302
    sget-object v0, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 304
    const-string v1, "\u0645\u0644\u062d\u0648\u0638\u0629: \u0645\u0641\u064a\u0634 \u0628\u0646\u062f \u00ab\u0633\u0627\u0639\u062f \u0641\u064a \u062a\u062d\u0633\u064a\u0646 \u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c\u00bb \u2014 \u0627\u0644\u0625\u0639\u062f\u0627\u062f \u062f\u0647 \u0628\u064a\u0628\u0639\u062a \u0635\u0648\u062a\u0643 \u0644\u062c\u0648\u062c\u0644\u060c \u0648\u0628\u0631\u0646\u0627\u0645\u062c\u0646\u0627 \u0645\u0634 \u0628\u064a\u0628\u0639\u062a \u0623\u064a \u062d\u0627\u062c\u0629 \u0644\u0623\u064a \u062d\u062f."

    .line 302
    invoke-virtual {v0, v11, v10, v1}, Lcom/ousha/voiceaccess/ui/UiKit;->addNote(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->render()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 44
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity;->capturingKey:Z

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    .line 45
    iput-boolean p2, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity;->capturingKey:Z

    .line 46
    sget-object v0, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 47
    const-string v2, "activation_keycode"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0627\u062a\u0633\u062c\u0651\u0644 \u0645\u0641\u062a\u0627\u062d \u0627\u0644\u062a\u0641\u0639\u064a\u0644 (\u0643\u0648\u062f "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 48
    invoke-static {v1, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 53
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->render()V

    const/4 p0, 0x1

    return p0

    .line 56
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method protected onResume()V
    .locals 0

    .line 38
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 39
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->render()V

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V

    return-void
.end method
