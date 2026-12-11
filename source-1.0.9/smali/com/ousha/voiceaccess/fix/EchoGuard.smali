.class public final Lcom/ousha/voiceaccess/fix/EchoGuard;
.super Ljava/lang/Object;
.source "EchoGuard.java"


# static fields
.field private static final PROVISIONAL_MS:J = 0x708L

.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field private static final TAIL_MS:J = 0x12cL

.field private static volatile commandMisses:I

.field private static volatile muteUntilMs:J

.field private static volatile mutedFrameSeen:Z

.field private static volatile pendingClips:I

.field private static volatile unmutePending:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    .line 27
    const/4 v0, 0x0

    sput v0, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    .line 28
    sput-boolean v0, Lcom/ousha/voiceaccess/fix/EchoGuard;->mutedFrameSeen:Z

    .line 29
    sput-boolean v0, Lcom/ousha/voiceaccess/fix/EchoGuard;->unmutePending:Z

    .line 30
    sput v0, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method public static declared-synchronized clipFinished()V
    .locals 6

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 57
    :try_start_0
    sget v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    if-lez v1, :cond_0

    .line 58
    sget v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    .line 60
    :cond_0
    sget v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    if-nez v1, :cond_1

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x12c

    add-long/2addr v1, v3

    .line 65
    sget-wide v3, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    cmp-long v5, v1, v3

    if-gez v5, :cond_1

    .line 66
    sput-wide v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    .line 69
    :cond_1
    const-string v1, "SoutakFix"

    const-string v2, "echo guard: clip finished, tail 300ms"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    monitor-exit v0

    return-void

    .line 56
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized clipRequested()V
    .locals 6

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 37
    :try_start_0
    sget v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->pendingClips:I

    .line 38
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x708

    add-long/2addr v1, v3

    .line 39
    sget-wide v3, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    .line 40
    sput-wide v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    .line 42
    :cond_0
    const-string v1, "SoutakFix"

    const-string v2, "echo guard: clip requested, mic muted"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    monitor-exit v0

    return-void

    .line 36
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized clipStarted(I)V
    .locals 9

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 47
    if-lez p0, :cond_0

    int-to-long v1, p0

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x384

    .line 48
    :goto_0
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    add-long/2addr v3, v1

    const-wide/16 v5, 0x12c

    add-long/2addr v3, v5

    .line 49
    sget-wide v7, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    cmp-long p0, v3, v7

    if-lez p0, :cond_1

    .line 50
    sput-wide v3, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    .line 52
    :cond_1
    const-string p0, "SoutakFix"

    add-long/2addr v5, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "echo guard: clip started dur="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms, mute +"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    monitor-exit v0

    return-void

    .line 46
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized consumeUnmute()Z
    .locals 3

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 88
    :try_start_0
    sget-boolean v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->unmutePending:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->isMuted()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 91
    :cond_0
    sput-boolean v2, Lcom/ousha/voiceaccess/fix/EchoGuard;->unmutePending:Z

    .line 92
    sput-boolean v2, Lcom/ousha/voiceaccess/fix/EchoGuard;->mutedFrameSeen:Z

    .line 93
    const-string v1, "SoutakFix"

    const-string v2, "echo guard: mic unmuted"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 89
    :cond_1
    :goto_0
    monitor-exit v0

    return v2

    .line 87
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static isEchoOnly(Ljava/lang/String;)Z
    .locals 7

    .line 104
    const/4 v0, 0x1

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 109
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 110
    nop

    .line 111
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_6

    .line 112
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 113
    const/16 v6, 0x20

    if-eq v5, v6, :cond_5

    const/16 v6, 0xa0

    if-eq v5, v6, :cond_5

    const/16 v6, 0x640

    if-eq v5, v6, :cond_5

    const/16 v6, 0x64b

    if-lt v5, v6, :cond_1

    const/16 v6, 0x65f

    if-le v5, v6, :cond_5

    :cond_1
    const/16 v6, 0x670

    if-ne v5, v6, :cond_2

    .line 115
    goto :goto_1

    .line 117
    :cond_2
    const/16 v6, 0x629

    if-eq v5, v6, :cond_3

    const/16 v6, 0x647

    if-ne v5, v6, :cond_4

    .line 118
    :cond_3
    const/16 v5, 0x62a

    .line 120
    :cond_4
    if-eq v5, v4, :cond_5

    .line 121
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 122
    move v4, v5

    .line 111
    :cond_5
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 125
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 126
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_8

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x621

    if-eq v1, v3, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x62d

    if-ne v1, v3, :cond_8

    .line 127
    :cond_7
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 129
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x7

    if-gt v1, v3, :cond_a

    const-string v1, "\u062c\u0627\u0647\u0632"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "\u062c\u0627\u062a\u0632"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 130
    const-string v1, "\u062c\u0627\u062d\u0632"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "\u062c\u0627\u062d\u0633"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "\u062c\u0627\u0647\u0633"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 131
    :cond_9
    return v0

    .line 133
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xb

    if-gt v1, v3, :cond_c

    const-string v1, "\u0641\u0647\u0645\u062a\u0634"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "\u0641\u062d\u0645\u062a\u0634"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 134
    const-string v1, "\u0641\u0647\u0645\u062a\u0634\u062a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "\u0645\u0627\u0641\u062a\u0645\u062a\u0634"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "\u0645\u0627\u0641\u062d\u0645\u062a\u0634"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 135
    :cond_b
    return v0

    .line 137
    :cond_c
    const-string v1, "\u0639\u064a\u062f\u062a\u0627\u0646\u064a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "\u0639\u064a\u062a\u0627\u0646\u064a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "\u0639\u064a\u062f\u062a\u0627\u062a\u064a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_3

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_3
    return v0

    .line 105
    :cond_f
    :goto_4
    return v0
.end method

.method public static isMuted()Z
    .locals 5

    .line 73
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/ousha/voiceaccess/fix/EchoGuard;->muteUntilMs:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static declared-synchronized noteMutedFrame()Z
    .locals 2

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 78
    :try_start_0
    sget-boolean v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->mutedFrameSeen:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 79
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 81
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->mutedFrameSeen:Z

    .line 82
    sput-boolean v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->unmutePending:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    monitor-exit v0

    return v1

    .line 77
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static declared-synchronized onCommandMiss()I
    .locals 5

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 156
    :try_start_0
    sget v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I

    .line 157
    const-string v1, "SoutakFix"

    sget v2, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "command window: miss "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    sget v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 155
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized onWake()V
    .locals 2

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 142
    const/4 v1, 0x0

    :try_start_0
    sput v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    monitor-exit v0

    return-void

    .line 141
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized resetCommand()V
    .locals 2

    const-class v0, Lcom/ousha/voiceaccess/fix/EchoGuard;

    monitor-enter v0

    .line 147
    const/4 v1, 0x0

    :try_start_0
    sput v1, Lcom/ousha/voiceaccess/fix/EchoGuard;->commandMisses:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    monitor-exit v0

    return-void

    .line 146
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
