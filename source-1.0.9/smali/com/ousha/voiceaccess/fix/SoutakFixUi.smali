.class public final Lcom/ousha/voiceaccess/fix/SoutakFixUi;
.super Ljava/lang/Object;
.source "SoutakFixUi.java"


# static fields
.field private static final KEY_LISTENING_ENABLED:Ljava/lang/String; = "listening_enabled"

.field private static final KEY_PAUSED:Ljava/lang/String; = "listening_paused_by_user"

.field private static final LISTENING_SERVICE:Ljava/lang/String; = "com.ousha.voiceaccess.service.ListeningService"

.field private static final PANEL_TAG:Ljava/lang/String; = "soutak_fix_panel"

.field private static final PREFS:Ljava/lang/String; = "soutak_prefs"

.field private static final TAG:Ljava/lang/String; = "SoutakFix"


# direct methods
.method static bridge synthetic -$$Nest$smstatusText(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->statusText(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 15

    .line 115
    const-string v0, "soutak_fix_panel"

    const-string v1, "SoutakFix"

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 116
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_0

    return-void

    .line 117
    :cond_0
    check-cast v2, Landroid/view/ViewGroup;

    .line 118
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 119
    if-eqz v3, :cond_1

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 121
    :cond_1
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v3

    .line 122
    const-string v4, "soutak_prefs"

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v6, "listening_enabled"

    .line 123
    const/4 v7, 0x1

    invoke-interface {v4, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 125
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 127
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 129
    const/4 v0, 0x4

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setTextDirection(I)V

    .line 130
    const/16 v8, 0x1c

    const/16 v9, 0x18

    invoke-static {v9, v9, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 131
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41400000    # 12.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    .line 132
    invoke-virtual {v6, v8, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setLayoutDirection(I)V

    .line 136
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 137
    const/4 v9, 0x5

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 138
    const v10, 0x800013

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 139
    const/4 v11, -0x1

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 141
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->statusText(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    new-instance v12, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 146
    new-instance v13, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;

    invoke-direct {v13, v8, p0, v12}, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;-><init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/os/Handler;)V

    .line 153
    new-instance v14, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;

    invoke-direct {v14, v12, v13}, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 162
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setLayoutDirection(I)V

    .line 164
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 165
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 166
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 167
    const/16 v0, 0x4f

    const/16 v7, 0xd5

    const/16 v9, 0xff

    invoke-static {v9, v7, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 169
    const-string v12, "\u0639\u0634\u0627\u0646 \u064a\u0641\u0636\u0644 \u0634\u063a\u0627\u0644 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629 \u0628\u0639\u062f \u0645\u0627 \u062a\u0642\u0641\u0644 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c (HONOR): Settings \u2190 Battery \u2190 App launch \u2190 \u0635\u0648\u062a\u0643 \u0643\u0641\u0627\u064a\u0647 \u2190 Manage manually\u060c \u0648\u0634\u063a\u0651\u0644 \u0627\u0644\u062a\u0644\u0627\u062a\u0629: Auto-launch + Secondary launch + Run in background. \u062f\u064a \u0646\u0641\u0633 \u062e\u0637\u0648\u0629 \u0628\u0631\u0646\u0627\u0645\u062c \u0627\u0644\u0630\u0643\u0631\u060c \u0648\u0645\u0646 \u063a\u064a\u0631\u0647\u0627 \u0647\u0648\u0646\u0631 \u0645\u0645\u0643\u0646 \u064a\u0642\u062a\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0645\u0647\u0645\u0627 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u062d\u0627\u0648\u0644."

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 174
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v12, "\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0648\u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629"

    invoke-virtual {v8, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 178
    new-instance v12, Lcom/ousha/voiceaccess/fix/SoutakFixUi$3;

    invoke-direct {v12, p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v8, v12}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    if-nez v3, :cond_2

    .line 196
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-static {v9, v7, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 199
    const-string v0, "\u062e\u062f\u0645\u0629 \u0627\u0644\u0648\u0635\u0648\u0644 \u0644\u0627\u0632\u0645 \u062a\u062a\u0641\u0639\u0651\u0644 \u0639\u0634\u0627\u0646 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u062a\u062a\u0646\u0641\u0630. \u0644\u0648 \u0627\u0644\u0632\u0631 \u0645\u0642\u0641\u0648\u0644: \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u2190 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u2190 \u0635\u0648\u062a\u0643 \u0643\u0641\u0627\u064a\u0647 \u2190 \u0627\u0644\u0646\u0642\u0637 \u0627\u0644\u062a\u0644\u0627\u062a\u0629 \u0641\u0648\u0642 \u2190 \u0627\u0644\u0633\u0645\u0627\u062d \u0628\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0645\u0642\u064a\u062f\u0629\u060c \u0648\u0628\u0639\u062f\u064a\u0646 \u0641\u0639\u0651\u0644 \u0627\u0644\u062e\u062f\u0645\u0629."

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 205
    const-string v7, "\u0641\u062a\u062d \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u062e\u062f\u0645\u0629 \u0627\u0644\u0648\u0635\u0648\u0644"

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 206
    new-instance v7, Lcom/ousha/voiceaccess/fix/SoutakFixUi$4;

    invoke-direct {v7, p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi$4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    :cond_2
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 224
    new-instance v7, Landroid/widget/Button;

    invoke-direct {v7, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 225
    const-string v8, "\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 226
    new-instance v8, Lcom/ousha/voiceaccess/fix/SoutakFixUi$5;

    invoke-direct {v8, p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 233
    const-string v9, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 234
    new-instance v9, Lcom/ousha/voiceaccess/fix/SoutakFixUi$6;

    invoke-direct {v9, p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {p0, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v8, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v11, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 246
    const/16 v0, 0x50

    iput v0, p0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 247
    invoke-virtual {v2, v6, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "panel attached accessibility="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " listening_enabled="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    goto :goto_0

    .line 250
    :catch_0
    move-exception p0

    .line 251
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "panel attach failed: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    :goto_0
    return-void
.end method

.method public static isAccessibilityEnabled(Landroid/content/Context;)Z
    .locals 6

    .line 42
    nop

    .line 43
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "enabled_accessibility_services"

    .line 42
    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 44
    if-nez v1, :cond_0

    return v0

    .line 45
    :cond_0
    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 46
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4

    .line 47
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_1

    .line 48
    const/4 p0, 0x1

    return p0

    .line 45
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 51
    :cond_2
    return v0

    .line 52
    :catch_0
    move-exception p0

    .line 53
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "accessibility check failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SoutakFix"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    return v0
.end method

.method private static listeningIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    .line 59
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 60
    new-instance p1, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "com.ousha.voiceaccess.service.ListeningService"

    invoke-direct {p1, p0, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 61
    return-object v0
.end method

.method public static startListening(Landroid/app/Activity;)Z
    .locals 7

    .line 65
    const-string v0, "SoutakFix"

    .line 66
    const-string v1, "soutak_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 67
    const-string v3, "listening_enabled"

    const/4 v4, 0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 68
    const-string v3, "listening_paused_by_user"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 69
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    :try_start_0
    const-string v1, "com.ousha.voiceaccess.action.START"

    .line 72
    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->listeningIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 71
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 73
    const-string v1, "UI start dispatched (listening_enabled=true)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    const-string v1, "\u0628\u0646\u0628\u062f\u0623 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639\u2026 \u0642\u0648\u0644 \u00ab\u064a\u0627 \u0628\u0637\u0644\u00bb"

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    return v4

    .line 76
    :catch_0
    move-exception v1

    .line 77
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UI start refused: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0645\u0627 \u0628\u062f\u0623\u0634: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 80
    return v2
.end method

.method private static statusText(Landroid/app/Activity;)Ljava/lang/String;
    .locals 3

    .line 104
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->isAccessibilityEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 105
    const-string v1, "soutak_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 106
    const-string v1, "listening_enabled"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    .line 107
    if-eqz p0, :cond_0

    const-string p0, "\u0645\u0641\u0639\u0651\u0644"

    goto :goto_0

    :cond_0
    const-string p0, "\u0648\u0627\u0642\u0641"

    .line 108
    :goto_0
    if-eqz v0, :cond_1

    const-string v0, "\u0634\u063a\u0627\u0644\u0629"

    goto :goto_1

    :cond_1
    const-string v0, "\u0645\u0634 \u0645\u0641\u0639\u0651\u0644\u0629"

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u2022 \u062e\u062f\u0645\u0629 \u0627\u0644\u0648\u0635\u0648\u0644: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n\u0643\u0644\u0645\u0629 \u0627\u0644\u062a\u0646\u0628\u064a\u0647: \u00ab\u064a\u0627 \u0628\u0637\u0644\u00bb (\u0648\u00ab\u064a\u0627 \u0631\u0627\u062f\u0627\u0631\u00bb \u0634\u063a\u0627\u0644\u0629 \u0628\u0631\u0636\u0647\u060c \u0648\u062a\u0642\u062f\u0631 \u062a\u0633\u062c\u0651\u0644 \u0635\u0648\u062a\u0643 \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 107
    return-object p0
.end method

.method public static stopListening(Landroid/app/Activity;)V
    .locals 5

    .line 85
    const-string v0, "SoutakFix"

    .line 86
    const-string v1, "soutak_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 87
    const-string v3, "listening_enabled"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 88
    const-string v3, "listening_paused_by_user"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 89
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 90
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->cancelRestart(Landroid/content/Context;)V

    .line 92
    :try_start_0
    const-string v1, "com.ousha.voiceaccess.action.STOP"

    .line 93
    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->listeningIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 92
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 94
    const-string v1, "UI stop dispatched (listening_enabled=false)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    const-string v1, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0648\u0642\u0641"

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    goto :goto_0

    .line 96
    :catch_0
    move-exception v1

    .line 97
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "UI stop refused: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u0625\u064a\u0642\u0627\u0641 \u0645\u0627 \u062a\u0645\u0634: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 99
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 101
    :goto_0
    return-void
.end method
