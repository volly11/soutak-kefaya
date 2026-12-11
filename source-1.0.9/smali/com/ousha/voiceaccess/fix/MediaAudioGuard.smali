.class public final Lcom/ousha/voiceaccess/fix/MediaAudioGuard;
.super Ljava/lang/Object;
.source "MediaAudioGuard.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field private static aec:Landroid/media/audiofx/AcousticEchoCanceler;

.field private static duckManager:Landroid/media/AudioManager;

.field private static duckRequest:Landroid/media/AudioFocusRequest;

.field private static ns:Landroid/media/audiofx/NoiseSuppressor;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowInWake(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 127
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 128
    :cond_0
    const-string v1, "ACTION:CALL_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    .line 129
    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->isRinging(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public static attachEffects(Landroid/media/AudioRecord;)V
    .locals 5

    .line 47
    const-string v0, "SoutakFix"

    if-nez p0, :cond_0

    return-void

    .line 48
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/media/AudioRecord;->getAudioSessionId()I

    move-result p0

    .line 49
    invoke-static {}, Landroid/media/audiofx/AcousticEchoCanceler;->isAvailable()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 50
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    invoke-virtual {v1}, Landroid/media/audiofx/AcousticEchoCanceler;->release()V

    sput-object v2, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    .line 51
    :cond_1
    invoke-static {p0}, Landroid/media/audiofx/AcousticEchoCanceler;->create(I)Landroid/media/audiofx/AcousticEchoCanceler;

    move-result-object v1

    sput-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    .line 52
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    if-eqz v1, :cond_2

    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    invoke-virtual {v1, v3}, Landroid/media/audiofx/AcousticEchoCanceler;->setEnabled(Z)I

    .line 54
    :cond_2
    invoke-static {}, Landroid/media/audiofx/NoiseSuppressor;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 55
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    if-eqz v1, :cond_3

    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    invoke-virtual {v1}, Landroid/media/audiofx/NoiseSuppressor;->release()V

    sput-object v2, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    .line 56
    :cond_3
    invoke-static {p0}, Landroid/media/audiofx/NoiseSuppressor;->create(I)Landroid/media/audiofx/NoiseSuppressor;

    move-result-object v1

    sput-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    .line 57
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    if-eqz v1, :cond_4

    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    invoke-virtual {v1, v3}, Landroid/media/audiofx/NoiseSuppressor;->setEnabled(Z)I

    .line 59
    :cond_4
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->aec:Landroid/media/audiofx/AcousticEchoCanceler;

    invoke-virtual {v1}, Landroid/media/audiofx/AcousticEchoCanceler;->getEnabled()Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    sget-object v4, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    if-eqz v4, :cond_6

    sget-object v4, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->ns:Landroid/media/audiofx/NoiseSuppressor;

    .line 60
    invoke-virtual {v4}, Landroid/media/audiofx/NoiseSuppressor;->getEnabled()Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    :cond_6
    const/4 v3, 0x0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "audio effects aec="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ns="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " session="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 59
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    goto :goto_2

    .line 62
    :catch_0
    move-exception p0

    .line 63
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "attachEffects failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    :goto_2
    return-void
.end method

.method public static duckForClip(Landroid/content/Context;)V
    .locals 3

    .line 70
    if-nez p0, :cond_0

    return-void

    .line 71
    :cond_0
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 72
    if-nez p0, :cond_1

    return-void

    .line 73
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x3

    if-lt v0, v1, :cond_2

    .line 74
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 75
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 76
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 78
    new-instance v1, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v1, v2}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    .line 80
    invoke-virtual {v1, v0}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    .line 81
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    .line 83
    sput-object p0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;

    .line 84
    sget-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    .line 85
    goto :goto_0

    .line 86
    :cond_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v2, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    .line 88
    sput-object p0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    :goto_0
    goto :goto_1

    .line 90
    :catch_0
    move-exception p0

    .line 91
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "duckForClip failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SoutakFix"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :goto_1
    return-void
.end method

.method public static isRinging(Landroid/content/Context;)Z
    .locals 2

    .line 112
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 113
    :cond_0
    :try_start_0
    const-string v1, "phone"

    .line 114
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 115
    if-eqz p0, :cond_1

    .line 116
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    nop

    .line 115
    :goto_0
    return v0

    .line 117
    :catch_0
    move-exception p0

    .line 118
    return v0
.end method

.method public static releaseDuck()V
    .locals 3

    .line 97
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 105
    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    .line 106
    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;

    .line 97
    return-void

    .line 98
    :cond_0
    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    if-eqz v1, :cond_1

    .line 99
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;

    sget-object v2, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    goto :goto_0

    .line 101
    :cond_1
    sget-object v1, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 105
    :catchall_0
    move-exception v1

    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    .line 106
    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;

    .line 107
    throw v1

    .line 103
    :catch_0
    move-exception v1

    .line 105
    :goto_0
    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckRequest:Landroid/media/AudioFocusRequest;

    .line 106
    sput-object v0, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckManager:Landroid/media/AudioManager;

    .line 107
    nop

    .line 108
    return-void
.end method
