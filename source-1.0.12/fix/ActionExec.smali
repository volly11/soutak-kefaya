.class public final Lcom/ousha/voiceaccess/fix/ActionExec;
.super Ljava/lang/Object;
.source "ActionExec.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field private static flashOn:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ousha/voiceaccess/fix/ActionExec;->flashOn:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static brightness(Landroid/content/Context;I)Z
    .locals 5

    .line 256
    const-string v0, "screen_brightness"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 257
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.action.MANAGE_WRITE_SETTINGS"

    .line 258
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 259
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 260
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 261
    return v1

    .line 263
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/16 v3, 0x80

    invoke-static {v2, v0, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 265
    const/16 v3, 0xff

    add-int/2addr v2, p1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v2, 0xa

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 266
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "screen_brightness_mode"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 269
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 271
    :catch_0
    move-exception p0

    .line 272
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "brightness failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SoutakFix"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    return v1
.end method

.method private static callMute(Landroid/content/Context;)Z
    .locals 5

    .line 230
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 231
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 232
    :cond_0
    nop

    .line 234
    :try_start_0
    const-string v2, "phone"

    .line 235
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 236
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 237
    :goto_0
    goto :goto_1

    :catch_0
    move-exception p0

    const/4 p0, 0x0

    .line 238
    :goto_1
    const/16 v2, -0x64

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne p0, v4, :cond_2

    .line 240
    invoke-virtual {v0, v3, v2, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 242
    return v4

    .line 244
    :cond_2
    if-ne p0, v3, :cond_3

    .line 245
    invoke-virtual {v0}, Landroid/media/AudioManager;->isMicrophoneMute()Z

    move-result p0

    xor-int/2addr p0, v4

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->setMicrophoneMute(Z)V

    .line 246
    return v4

    .line 249
    :cond_3
    const/4 p0, 0x3

    invoke-virtual {v0, p0, v2, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 251
    return v4
.end method

.method private static closeApp(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)V
    .locals 3

    .line 78
    nop

    .line 80
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 81
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 82
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 84
    :catch_0
    move-exception v1

    :cond_0
    :goto_0
    nop

    .line 85
    const/4 v1, 0x2

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 86
    new-instance v2, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {p0, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    .line 89
    :cond_1
    :try_start_1
    const-string v2, "activity"

    .line 90
    invoke-virtual {p0, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    .line 91
    if-eqz v2, :cond_2

    if-eqz p1, :cond_2

    invoke-virtual {v2, p1}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 92
    :catch_1
    move-exception v2

    :cond_2
    :goto_1
    nop

    .line 93
    if-eqz p1, :cond_3

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 96
    :cond_3
    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {p1, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    .line 98
    :cond_4
    return-void
.end method

.method public static execute(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/Fix112;->brightGate(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fix112_bright_cont

    const/4 v0, 0x0

    return v0

    :fix112_bright_cont

    .line 50
    const-string p2, "ACTION:"

    const-string p3, "CLOSE:"

    const-string v0, "SoutakFix"

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 52
    :cond_0
    :try_start_0
    const-string v2, "CLOSE_FOREGROUND"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "\u0642\u0641\u0644\u062a"

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 53
    :try_start_1
    new-instance p2, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {p2, v4}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {p0, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p2

    .line 54
    invoke-virtual {p0, v3}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 55
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "exec CLOSE_FOREGROUND back="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    return v4

    .line 58
    :cond_1
    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 59
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 60
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/ActionExec;->closeApp(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0, v3}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 62
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "exec CLOSE pkg="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return v4

    .line 65
    :cond_2
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 66
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 67
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/ActionExec;->executeAction(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)Z

    move-result p0

    .line 68
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "exec ACTION:"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " ok="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 69
    return p0

    .line 73
    :cond_3
    goto :goto_0

    .line 71
    :catch_0
    move-exception p0

    .line 72
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "ActionExec failed "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    :goto_0
    return v1

    .line 50
    :cond_4
    :goto_1
    return v1
.end method

.method private static executeAction(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)Z
    .locals 16

    .line 101
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/16 v3, 0x1a

    const/16 v4, 0x58

    const/16 v5, 0x57

    const/16 v6, 0x59

    const/16 v7, 0x5a

    const/16 v8, 0x9

    const/16 v9, 0x8

    const/4 v10, 0x7

    const/4 v11, 0x6

    const/4 v12, 0x5

    const/4 v15, 0x1

    const/4 v14, 0x0

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v2, "OPEN_STORE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xc

    goto/16 :goto_1

    :sswitch_1
    const-string v2, "OPEN_NOTES"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xb

    goto/16 :goto_1

    :sswitch_2
    const-string v2, "WIFI_ON"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x54

    goto/16 :goto_1

    :sswitch_3
    const-string v2, "STOP_DICTATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x33

    goto/16 :goto_1

    :sswitch_4
    const-string v2, "CANCEL"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x12

    goto/16 :goto_1

    :sswitch_5
    const-string v2, "CURSOR_START"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3d

    goto/16 :goto_1

    :sswitch_6
    const-string v2, "RECENTS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto/16 :goto_1

    :sswitch_7
    const-string v2, "STOP_LISTENING"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x10

    goto/16 :goto_1

    :sswitch_8
    const-string v2, "CALL_MUTE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x51

    goto/16 :goto_1

    :sswitch_9
    const-string v2, "CLEAR_SELECTION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3a

    goto/16 :goto_1

    :sswitch_a
    const-string v2, "SHOW_NUMBERS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x22

    goto/16 :goto_1

    :sswitch_b
    const-string v2, "SCROLL_END_UP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x18

    goto/16 :goto_1

    :sswitch_c
    const-string v2, "SCROLL_END_DOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x19

    goto/16 :goto_1

    :sswitch_d
    const-string v2, "FLASHLIGHT_OFF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x59

    goto/16 :goto_1

    :sswitch_e
    const-string v2, "SELECT_START"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3b

    goto/16 :goto_1

    :sswitch_f
    const-string v2, "VOLUME_DOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x45

    goto/16 :goto_1

    :sswitch_10
    const-string v2, "SWIPE_FORWARD"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1a

    goto/16 :goto_1

    :sswitch_11
    const-string v2, "DELETE_WORD"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x38

    goto/16 :goto_1

    :sswitch_12
    const-string v2, "SWIPE_LEFT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1c

    goto/16 :goto_1

    :sswitch_13
    const-string v2, "SWIPE_BACK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1b

    goto/16 :goto_1

    :sswitch_14
    const-string v2, "BLUETOOTH_ON"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x52

    goto/16 :goto_1

    :sswitch_15
    const-string v2, "SHOW_GRID"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x26

    goto/16 :goto_1

    :sswitch_16
    const-string v2, "START_DICTATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x32

    goto/16 :goto_1

    :sswitch_17
    const-string v2, "SHOW_LABELS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x24

    goto/16 :goto_1

    :sswitch_18
    const-string v2, "BRIGHT_DOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x57

    goto/16 :goto_1

    :sswitch_19
    const-string v2, "VOLUME_UP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x44

    goto/16 :goto_1

    :sswitch_1a
    const-string v2, "MAGNIFY_OUT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x2d

    goto/16 :goto_1

    :sswitch_1b
    const-string v2, "MEDIA_REW"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x4c

    goto/16 :goto_1

    :sswitch_1c
    const-string v2, "MAGNIFY_START"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x2a

    goto/16 :goto_1

    :sswitch_1d
    const-string v2, "MAGNIFY_RIGHT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x31

    goto/16 :goto_1

    :sswitch_1e
    const-string v2, "CURSOR_END"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3e

    goto/16 :goto_1

    :sswitch_1f
    const-string v2, "OPEN_APP_DRAWER"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x9

    goto/16 :goto_1

    :sswitch_20
    const-string v2, "SPLIT_SCREEN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto/16 :goto_1

    :sswitch_21
    const-string v2, "OPEN_SETTINGS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xd

    goto/16 :goto_1

    :sswitch_22
    const-string v2, "PINCH_IN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x20

    goto/16 :goto_1

    :sswitch_23
    const-string v2, "BRIGHT_UP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x56

    goto/16 :goto_1

    :sswitch_24
    const-string v2, "HIDE_LABELS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x25

    goto/16 :goto_1

    :sswitch_25
    const-string v2, "MEDIA_PLAY_PAUSE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x48

    goto/16 :goto_1

    :sswitch_26
    const-string v2, "DELETE_SELECTION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x37

    goto/16 :goto_1

    :sswitch_27
    const-string v2, "LOCK_SCREEN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x7

    goto/16 :goto_1

    :sswitch_28
    const-string v2, "NOTIFICATIONS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto/16 :goto_1

    :sswitch_29
    const-string v2, "PASTE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x41

    goto/16 :goto_1

    :sswitch_2a
    const-string v2, "SCREENSHOT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x8

    goto/16 :goto_1

    :sswitch_2b
    const-string v2, "UNDO"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x34

    goto/16 :goto_1

    :sswitch_2c
    const-string v2, "REDO"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x35

    goto/16 :goto_1

    :sswitch_2d
    const-string v2, "MUTE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x46

    goto/16 :goto_1

    :sswitch_2e
    const-string v2, "HOME"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto/16 :goto_1

    :sswitch_2f
    const-string v2, "COPY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x40

    goto/16 :goto_1

    :sswitch_30
    const-string v2, "BACK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto/16 :goto_1

    :sswitch_31
    const-string v2, "CUT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3f

    goto/16 :goto_1

    :sswitch_32
    const-string v2, "OPEN_CAMERA"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xa

    goto/16 :goto_1

    :sswitch_33
    const-string v2, "SCROLL_LEFT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x16

    goto/16 :goto_1

    :sswitch_34
    const-string v2, "SCROLL_DOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x15

    goto/16 :goto_1

    :sswitch_35
    const-string v2, "HIDE_KEYBOARD"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x43

    goto/16 :goto_1

    :sswitch_36
    const-string v2, "CALL_HANGUP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x50

    goto/16 :goto_1

    :sswitch_37
    const-string v2, "MEDIA_FF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x4b

    goto/16 :goto_1

    :sswitch_38
    const-string v2, "GRID_MORE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x28

    goto/16 :goto_1

    :sswitch_39
    const-string v2, "SWIPE_RIGHT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1d

    goto/16 :goto_1

    :sswitch_3a
    const-string v2, "CALL_ANSWER"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x4f

    goto/16 :goto_1

    :sswitch_3b
    const-string v2, "QUICK_SETTINGS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto/16 :goto_1

    :sswitch_3c
    const-string v2, "REPEAT_LAST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x11

    goto/16 :goto_1

    :sswitch_3d
    const-string v2, "WIFI_OFF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x55

    goto/16 :goto_1

    :sswitch_3e
    const-string v2, "HIDE_GRID"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x27

    goto/16 :goto_1

    :sswitch_3f
    const-string v2, "SWIPE_EDGE_FORWARD"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1e

    goto/16 :goto_1

    :sswitch_40
    const-string v2, "OPEN_TUTORIAL"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xe

    goto/16 :goto_1

    :sswitch_41
    const-string v2, "SWIPE_EDGE_BACK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1f

    goto/16 :goto_1

    :sswitch_42
    const-string v2, "SHOW_KEYBOARD"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x42

    goto/16 :goto_1

    :sswitch_43
    const-string v2, "MAGNIFY_STOP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x2b

    goto/16 :goto_1

    :sswitch_44
    const-string v2, "MAGNIFY_LEFT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x30

    goto/16 :goto_1

    :sswitch_45
    const-string v2, "MAGNIFY_DOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x2f

    goto/16 :goto_1

    :sswitch_46
    const-string v2, "SCROLL_UP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x14

    goto/16 :goto_1

    :sswitch_47
    const-string v2, "SELECT_END"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3c

    goto/16 :goto_1

    :sswitch_48
    const-string v2, "SELECT_ALL"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x39

    goto/16 :goto_1

    :sswitch_49
    const-string v2, "HIDE_NUMBERS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x23

    goto/16 :goto_1

    :sswitch_4a
    const-string v2, "MEDIA_PAUSE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x4a

    goto/16 :goto_1

    :sswitch_4b
    const-string v2, "POWER_DIALOG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto/16 :goto_1

    :sswitch_4c
    const-string v2, "BLUETOOTH_OFF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x53

    goto/16 :goto_1

    :sswitch_4d
    const-string v2, "SCROLL_RIGHT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x17

    goto/16 :goto_1

    :sswitch_4e
    const-string v2, "FLASHLIGHT_TOGGLE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x5a

    goto/16 :goto_1

    :sswitch_4f
    const-string v2, "OPEN_COMMANDS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xf

    goto/16 :goto_1

    :sswitch_50
    const-string v2, "FLASHLIGHT_ON"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x58

    goto/16 :goto_1

    :sswitch_51
    const-string v2, "UNMUTE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x47

    goto/16 :goto_1

    :sswitch_52
    const-string v2, "MEDIA_PREV"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x4e

    goto :goto_1

    :sswitch_53
    const-string v2, "MEDIA_PLAY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x49

    goto :goto_1

    :sswitch_54
    const-string v2, "MEDIA_NEXT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x4d

    goto :goto_1

    :sswitch_55
    const-string v2, "GRID_FEWER"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x29

    goto :goto_1

    :sswitch_56
    const-string v2, "UNLOCK_SCREEN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x13

    goto :goto_1

    :sswitch_57
    const-string v2, "MAGNIFY_UP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x2e

    goto :goto_1

    :sswitch_58
    const-string v2, "MAGNIFY_IN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x2c

    goto :goto_1

    :sswitch_59
    const-string v2, "PINCH_OUT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x21

    goto :goto_1

    :sswitch_5a
    const-string v2, "DELETE_ALL"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x36

    goto :goto_1

    :goto_0
    const/4 v2, -0x1

    :goto_1
    const/4 v13, 0x0

    packed-switch v2, :pswitch_data_0

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unknown action code "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoutakFix"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    return v14

    .line 199
    :pswitch_0
    sget-boolean v1, Lcom/ousha/voiceaccess/fix/ActionExec;->flashOn:Z

    xor-int/2addr v1, v15

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/fix/ActionExec;->flashlight(Landroid/content/Context;Z)Z

    move-result v0

    return v0

    .line 198
    :pswitch_1
    invoke-static {v0, v14}, Lcom/ousha/voiceaccess/fix/ActionExec;->flashlight(Landroid/content/Context;Z)Z

    move-result v0

    return v0

    .line 197
    :pswitch_2
    invoke-static {v0, v15}, Lcom/ousha/voiceaccess/fix/ActionExec;->flashlight(Landroid/content/Context;Z)Z

    move-result v0

    return v0

    .line 196
    :pswitch_3
    const/16 v1, -0x1a

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/fix/ActionExec;->brightness(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 195
    :pswitch_4
    invoke-static {v0, v3}, Lcom/ousha/voiceaccess/fix/ActionExec;->brightness(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 194
    :pswitch_5
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;

    invoke-direct {v1, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;-><init>(Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 193
    :pswitch_6
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;

    invoke-direct {v1, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;-><init>(Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 192
    :pswitch_7
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;

    invoke-direct {v1, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;-><init>(Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 191
    :pswitch_8
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;

    invoke-direct {v1, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;-><init>(Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 189
    :pswitch_9
    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/ActionExec;->callMute(Landroid/content/Context;)Z

    move-result v0

    return v0

    .line 188
    :pswitch_a
    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/ActionExec;->hangUp(Landroid/content/Context;)Z

    move-result v0

    return v0

    .line 187
    :pswitch_b
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$AnswerCall;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$AnswerCall;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 185
    :pswitch_c
    invoke-static {v0, v4}, Lcom/ousha/voiceaccess/fix/ActionExec;->mediaKey(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 184
    :pswitch_d
    invoke-static {v0, v5}, Lcom/ousha/voiceaccess/fix/ActionExec;->mediaKey(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 183
    :pswitch_e
    invoke-static {v0, v6}, Lcom/ousha/voiceaccess/fix/ActionExec;->mediaKey(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 182
    :pswitch_f
    invoke-static {v0, v7}, Lcom/ousha/voiceaccess/fix/ActionExec;->mediaKey(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 181
    :pswitch_10
    const/16 v1, 0x7f

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/fix/ActionExec;->mediaKey(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 180
    :pswitch_11
    const/16 v1, 0x7e

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/fix/ActionExec;->mediaKey(Landroid/content/Context;I)Z

    move-result v0

    return v0

    .line 179
    :pswitch_12
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MediaPlayPause;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MediaPlayPause;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 178
    :pswitch_13
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Unmute;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Unmute;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 177
    :pswitch_14
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Mute;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Mute;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 176
    :pswitch_15
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$VolumeDown;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$VolumeDown;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 175
    :pswitch_16
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$VolumeUp;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$VolumeUp;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 173
    :pswitch_17
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$HideKeyboard;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideKeyboard;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 172
    :pswitch_18
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$ShowKeyboard;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowKeyboard;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 171
    :pswitch_19
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Paste;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Paste;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 170
    :pswitch_1a
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Copy;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Copy;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 169
    :pswitch_1b
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Cut;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Cut;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 168
    :pswitch_1c
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorEnd;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorEnd;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 167
    :pswitch_1d
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorStart;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorStart;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 166
    :pswitch_1e
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$SelectToEnd;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$SelectToEnd;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 165
    :pswitch_1f
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$SelectToStart;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$SelectToStart;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 164
    :pswitch_20
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$ClearSelection;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ClearSelection;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 163
    :pswitch_21
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$SelectAll;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$SelectAll;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 162
    :pswitch_22
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteWords;

    invoke-direct {v1, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteWords;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 161
    :pswitch_23
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteSelection;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$DeleteSelection;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 160
    :pswitch_24
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteAll;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$DeleteAll;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 159
    :pswitch_25
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Redo;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Redo;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 158
    :pswitch_26
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Undo;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Undo;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 157
    :pswitch_27
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$StopDictation;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$StopDictation;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 156
    :pswitch_28
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$StartDictation;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$StartDictation;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 154
    :pswitch_29
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;-><init>(Lcom/ousha/voiceaccess/service/Direction;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 153
    :pswitch_2a
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;-><init>(Lcom/ousha/voiceaccess/service/Direction;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 152
    :pswitch_2b
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;-><init>(Lcom/ousha/voiceaccess/service/Direction;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 151
    :pswitch_2c
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;-><init>(Lcom/ousha/voiceaccess/service/Direction;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 150
    :pswitch_2d
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyOut;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyOut;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 149
    :pswitch_2e
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyIn;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyIn;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 148
    :pswitch_2f
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStop;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStop;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 147
    :pswitch_30
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStart;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStart;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 146
    :pswitch_31
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$GridFewer;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$GridFewer;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 145
    :pswitch_32
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$GridMore;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$GridMore;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 144
    :pswitch_33
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$HideGrid;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideGrid;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 143
    :pswitch_34
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$ShowGrid;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowGrid;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 142
    :pswitch_35
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$HideLabels;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideLabels;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 141
    :pswitch_36
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$ShowLabels;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowLabels;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 140
    :pswitch_37
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$HideNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideNumbers;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 139
    :pswitch_38
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$ShowNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowNumbers;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 137
    :pswitch_39
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    invoke-direct {v1, v14, v13, v13, v13}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;-><init>(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 136
    :pswitch_3a
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    invoke-direct {v1, v15, v13, v13, v13}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;-><init>(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 135
    :pswitch_3b
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->BACK:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 134
    :pswitch_3c
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 133
    :pswitch_3d
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 132
    :pswitch_3e
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 131
    :pswitch_3f
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->BACK:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 130
    :pswitch_40
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 129
    :pswitch_41
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 128
    :pswitch_42
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 127
    :pswitch_43
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 126
    :pswitch_44
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 125
    :pswitch_45
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 124
    :pswitch_46
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {v1, v2, v13, v14}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 122
    :pswitch_47
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$UnlockScreen;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$UnlockScreen;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 121
    :pswitch_48
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$Cancel;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Cancel;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 120
    :pswitch_49
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$RepeatLast;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$RepeatLast;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 119
    :pswitch_4a
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$StopListening;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$StopListening;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 118
    :pswitch_4b
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCommands;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCommands;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 117
    :pswitch_4c
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenTutorial;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenTutorial;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 116
    :pswitch_4d
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenSettings;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenSettings;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 115
    :pswitch_4e
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 114
    :pswitch_4f
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 113
    :pswitch_50
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 112
    :pswitch_51
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppDrawer;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppDrawer;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 111
    :pswitch_52
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v8}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 110
    :pswitch_53
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v9}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 109
    :pswitch_54
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v10}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 108
    :pswitch_55
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v11}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 107
    :pswitch_56
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v12}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 106
    :pswitch_57
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 105
    :pswitch_58
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 104
    :pswitch_59
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    .line 103
    :pswitch_5a
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v15}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    return v0

    :sswitch_data_0
    .sparse-switch
        -0x79d52713 -> :sswitch_5a
        -0x76c9c5f7 -> :sswitch_59
        -0x7259355d -> :sswitch_58
        -0x725933e7 -> :sswitch_57
        -0x70059639 -> :sswitch_56
        -0x6f410c14 -> :sswitch_55
        -0x6db60172 -> :sswitch_54
        -0x6db50131 -> :sswitch_53
        -0x6db4ea32 -> :sswitch_52
        -0x6a849fce -> :sswitch_51
        -0x60885268 -> :sswitch_50
        -0x5de77f23 -> :sswitch_4f
        -0x5d113173 -> :sswitch_4e
        -0x56f305f6 -> :sswitch_4d
        -0x5648c3e2 -> :sswitch_4c
        -0x4ac47e1e -> :sswitch_4b
        -0x48efda65 -> :sswitch_4a
        -0x46c0cbd3 -> :sswitch_49
        -0x45b68842 -> :sswitch_48
        -0x45b67908 -> :sswitch_47
        -0x41007ab3 -> :sswitch_46
        -0x40e38960 -> :sswitch_45
        -0x40e00dfb -> :sswitch_44
        -0x40dca600 -> :sswitch_43
        -0x37f43117 -> :sswitch_42
        -0x3282f8bc -> :sswitch_41
        -0x2e785e4d -> :sswitch_40
        -0x2af8e4d8 -> :sswitch_3f
        -0x25489fdd -> :sswitch_3e
        -0x212e8adb -> :sswitch_3d
        -0x1eb51546 -> :sswitch_3c
        -0x12bd19ab -> :sswitch_3b
        -0x11880741 -> :sswitch_3a
        -0xe32c769 -> :sswitch_39
        -0xbd57b52 -> :sswitch_38
        -0x70a50e5 -> :sswitch_37
        -0x64fcc72 -> :sswitch_36
        -0x2e175bc -> :sswitch_35
        -0x2d44d2c -> :sswitch_34
        -0x2d0d1c7 -> :sswitch_33
        -0x1ef3146 -> :sswitch_32
        0x10622 -> :sswitch_31
        0x1efce7 -> :sswitch_30
        0x1fa775 -> :sswitch_2f
        0x21ecdf -> :sswitch_2e
        0x244a19 -> :sswitch_2d
        0x2651fe -> :sswitch_2c
        0x27d0e4 -> :sswitch_2b
        0x4177166 -> :sswitch_2a
        0x4862673 -> :sswitch_29
        0x594acc8 -> :sswitch_28
        0x658de00 -> :sswitch_27
        0x90b1bd8 -> :sswitch_26
        0xe60f866 -> :sswitch_25
        0x11f56d9c -> :sswitch_24
        0x12b23200 -> :sswitch_23
        0x14f13aea -> :sswitch_22
        0x1b853278 -> :sswitch_21
        0x1c2d2151 -> :sswitch_20
        0x1ed69e04 -> :sswitch_1f
        0x2235a852 -> :sswitch_1e
        0x2534afbe -> :sswitch_1d
        0x2547b204 -> :sswitch_1c
        0x25c06189 -> :sswitch_1b
        0x2732a170 -> :sswitch_1a
        0x273d85e0 -> :sswitch_19
        0x2ee5fec7 -> :sswitch_18
        0x30459781 -> :sswitch_17
        0x3417fd22 -> :sswitch_16
        0x3662bf48 -> :sswitch_15
        0x3705e930 -> :sswitch_14
        0x3951ceec -> :sswitch_13
        0x39566a0c -> :sswitch_12
        0x3f3a511e -> :sswitch_11
        0x43755280 -> :sswitch_10
        0x4debdaa7 -> :sswitch_f
        0x4ecbab3f -> :sswitch_e
        0x4f7e04b6 -> :sswitch_d
        0x5b4cb2d8 -> :sswitch_c
        0x62a8b651 -> :sswitch_b
        0x64f446e8 -> :sswitch_a
        0x680325da -> :sswitch_9
        0x697e5b5a -> :sswitch_8
        0x69e5509e -> :sswitch_7
        0x6b4e1158 -> :sswitch_6
        0x6c34de19 -> :sswitch_5
        0x760d227a -> :sswitch_4
        0x792880e2 -> :sswitch_3
        0x7accf349 -> :sswitch_2
        0x7c70786c -> :sswitch_1
        0x7cb9228c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static flashlight(Landroid/content/Context;Z)Z
    .locals 7

    .line 279
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "camera"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    .line 280
    if-nez p0, :cond_0

    return v0

    .line 281
    :cond_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 282
    invoke-virtual {p0, v4}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 283
    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    .line 284
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 285
    invoke-virtual {p0, v4, p1}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    .line 286
    sput-boolean p1, Lcom/ousha/voiceaccess/fix/ActionExec;->flashOn:Z
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 287
    const/4 p0, 0x1

    return p0

    .line 281
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 292
    :cond_2
    goto :goto_2

    .line 290
    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 291
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "flashlight failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SoutakFix"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :goto_2
    return v0
.end method

.method private static hangUp(Landroid/content/Context;)Z
    .locals 3

    .line 219
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "telecom"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telecom/TelecomManager;

    .line 220
    if-nez p0, :cond_0

    return v0

    .line 221
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/telecom/TelecomManager;->endCall()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 222
    :cond_1
    return v0

    .line 223
    :catch_0
    move-exception p0

    .line 224
    invoke-virtual {p0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "endCall denied: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SoutakFix"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    return v0
.end method

.method public static isEncoded(Ljava/lang/String;)Z
    .locals 1

    .line 44
    if-eqz p0, :cond_1

    const-string v0, "ACTION:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 45
    const-string v0, "CLOSE:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "CLOSE_FOREGROUND"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 44
    :goto_0
    return p0
.end method

.method private static mediaKey(Landroid/content/Context;I)Z
    .locals 8

    .line 207
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 208
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 209
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 210
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-wide v3, v1

    move v6, p1

    invoke-direct/range {v0 .. v7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 211
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v7}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 212
    const/4 p0, 0x1

    return p0
.end method
