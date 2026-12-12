.class public final Lcom/ousha/voiceaccess/fix/StreamAligner;
.super Ljava/lang/Object;
.source "StreamAligner.java"


# static fields
.field private static final BUILTIN_EARLY_MIN_FORM:I = 0x4

.field public static final LATCH:Ljava/lang/String; = "\u0000LATCH"

.field public static final MODE_COMMAND:I = 0x1

.field public static final MODE_DICTATION:I = 0x2

.field public static final MODE_WAKE:I = 0x0

.field private static final NUMBER_EARLY_SCORE:D = 0.92

.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field private static final TAUGHT_EARLY_SCORE:D = 0.7

.field private static final TAUGHT_EARLY_TAIL:D = 0.65

.field private static final WAKE_EARLY_MIN_LEN:I = 0x4

.field private static final WAKE_EARLY_SCORE:D = 0.8

.field private static cumulativeNorm:Ljava/lang/String;

.field public static lastFireAtMs:J

.field private static lastFireNorm:Ljava/lang/String;

.field private static lastMode:I

.field private static lastPartialNorm:Ljava/lang/String;

.field private static latchQuietChunks:I

.field private static latched:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 42
    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    .line 43
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 44
    const/4 v1, -0x1

    sput v1, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastMode:I

    .line 45
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireNorm:Ljava/lang/String;

    .line 46
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    .line 47
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 48
    sput v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static chunkRms([SI)D
    .locals 7

    .line 179
    nop

    .line 180
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    aget-short v3, p0, v2

    int-to-long v3, v3

    aget-short v5, p0, v2

    int-to-long v5, v5

    mul-long/2addr v3, v5

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 181
    :cond_0
    long-to-double v0, v0

    const/4 p0, 0x1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-double p0, p0

    div-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    return-wide p0
.end method

.method private static fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 185
    sput-object p1, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireNorm:Ljava/lang/String;

    .line 186
    sput-wide p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    .line 187
    const-string p2, ""

    sput-object p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    .line 188
    sput-object p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->onFire()V

    .line 189
    const/4 p2, 0x1

    sput-boolean p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 190
    const/4 p2, 0x0

    sput p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    .line 191
    sget-wide p2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stream fire "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, " partial="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " score="

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SoutakFix"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    return-object p0
.end method

.method public static onAudio(Lcom/ousha/voiceaccess/engine/TinyAsrEngine;Lcom/ousha/voiceaccess/engine/RegistryMatcher;I[SI)Ljava/lang/String;
    .locals 11

    .line 63
    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p0, :cond_28

    if-eqz p1, :cond_28

    if-eqz p3, :cond_28

    if-gtz p4, :cond_0

    goto/16 :goto_e

    .line 66
    :cond_0
    const/4 v2, 0x2

    if-ne p2, v2, :cond_1

    return-object v1

    .line 67
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded()Z

    move-result v2

    if-nez v2, :cond_2

    return-object v1

    .line 68
    :cond_2
    sget v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastMode:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p2, v2, :cond_4

    .line 72
    sget v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastMode:I

    if-nez v2, :cond_3

    if-ne p2, v3, :cond_3

    .line 73
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 74
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    .line 75
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 76
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->onWakeToCommand()V

    .line 78
    :cond_3
    sput p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastMode:I

    .line 80
    :cond_4
    sget-boolean v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    if-eqz v0, :cond_b

    .line 84
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x384

    cmp-long v0, v5, v7

    if-lez v0, :cond_5

    .line 85
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 86
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->onLatchRelease()V

    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    goto :goto_2

    .line 88
    :cond_5
    invoke-static {p3, p4}, Lcom/ousha/voiceaccess/fix/StreamAligner;->chunkRms([SI)D

    move-result-wide p1

    const-wide v5, 0x4072c00000000000L    # 300.0

    cmpg-double p1, p1, v5

    if-gez p1, :cond_6

    move p1, v3

    goto :goto_0

    :cond_6
    move p1, v4

    .line 89
    :goto_0
    if-eqz p1, :cond_7

    .line 90
    sget p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    add-int/2addr p2, v3

    sput p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    const/16 v0, 0x4

    if-lt p2, v0, :cond_8

    .line 91
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 92
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->onLatchRelease()V

    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    goto :goto_1

    .line 95
    :cond_7
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    .line 97
    :cond_8
    :goto_1
    invoke-virtual {p0, p3, p4}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->feed([SI)V

    .line 98
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->pollText()Ljava/lang/String;

    move-result-object p0

    .line 99
    if-eqz p0, :cond_9

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Aligner109;->applyFullText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 106
    :cond_9
    if-eqz p1, :cond_a

    const-string v1, "\u0000LATCH"

    :cond_a
    return-object v1

    .line 109
    :cond_b
    :goto_2
    invoke-virtual {p0, p3, p4}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->feed([SI)V

    .line 110
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->pollText()Ljava/lang/String;

    move-result-object p0

    .line 111
    if-nez p0, :cond_c

    return-object v1

    .line 116
    :cond_c
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Aligner109;->applyFullText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 120
    :cond_d
    sget-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 121
    nop

    .line 122
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    const/4 p4, 0x3

    if-lt p3, p4, :cond_27

    sget-object p3, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    invoke-static {p1, p0}, Lcom/ousha/voiceaccess/fix/MatchWorker;->pollOrSubmit(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p3

    if-eqz p3, :pending_release

    move-object p1, p3

    goto :cond_f

    :pending_release
    sget-object p3, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireNorm:Ljava/lang/String;

    sget-wide v7, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    invoke-static {p2, p0, p3, v7, v8}, Lcom/ousha/voiceaccess/fix/Aligner109;->pollPending(ILjava/lang/String;Ljava/lang/String;J)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p3

    if-eqz p3, :goto_d

    sget-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingNorm:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string p1, "pending-stable"

    invoke-static {p0, p0, v5, v6, p1}, Lcom/ousha/voiceaccess/fix/StreamAligner;->fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_e
    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    .line 125
    invoke-static {p1, p0}, Lcom/ousha/voiceaccess/fix/MatchWorker;->pollOrSubmit(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p1

    .line 126
    if-nez p1, :cond_f

    return-object v1

    .line 127
    :cond_f
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object p3

    .line 128
    if-nez p3, :cond_10

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    return-object v1

    .line 130
    :cond_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 131
    sget-object p4, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireNorm:Ljava/lang/String;

    invoke-virtual {p0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_11

    sget-wide v7, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sub-long v7, v5, v7

    const-wide/16 v9, 0xbb8

    cmp-long p4, v7, v9

    if-gez p4, :cond_11

    return-object v1

    .line 133
    :cond_11
    const-wide v7, 0x3fe999999999999aL    # 0.8

    const/4 p4, 0x4

    const-wide v9, 0x3fe6666666666666L    # 0.7

    const-string v0, "call"

    const-string v2, "WAKE_"

    if-nez p2, :cond_16

    .line 136
    :try_start_1
    sget-object p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    sget-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    cmpl-double p1, p1, v9

    if-ltz p1, :cond_12

    sget-boolean p1, Lcom/ousha/voiceaccess/fix/Aligner109;->callActive:Z

    if-eqz p1, :cond_12

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->adoptLastResult()V

    .line 138
    const-string p1, "call-early"

    invoke-static {p0, p0, v5, v6, p1}, Lcom/ousha/voiceaccess/fix/StreamAligner;->fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :cond_12
    invoke-virtual {p3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    return-object v1

    .line 141
    :cond_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge p1, p4, :cond_14

    return-object v1

    .line 142
    :cond_14
    sget-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    cmpg-double p1, p1, v7

    if-gez p1, :cond_15

    return-object v1

    .line 143
    :cond_15
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->adoptLastResult()V

    const-string p1, "wake-early"

    invoke-static {p0, p0, v5, v6, p1}, Lcom/ousha/voiceaccess/fix/StreamAligner;->fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 147
    :cond_16
    invoke-virtual {p3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_17

    return-object v1

    .line 148
    :cond_17
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/EchoGuard;->isEchoOnly(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_18

    return-object v1

    .line 149
    :cond_18
    sget-object p2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 151
    const-string v2, "taught"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_24

    const-string v2, "close"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    goto/16 :goto_a

    .line 154
    :cond_19
    const-string v2, "action"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    const-string v2, "phrase"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 155
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_6

    .line 162
    :cond_1a
    const-string p3, "number"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1c

    .line 163
    sget-wide p3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    const-wide v7, 0x3fed70a3d70a3d71L    # 0.92

    cmpl-double p1, p3, v7

    if-ltz p1, :cond_1b

    goto :goto_3

    :cond_1b
    move v3, v4

    :goto_3
    move v4, v3

    goto/16 :goto_c

    .line 164
    :cond_1c
    const-string p3, "built-in"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1e

    const-string p3, "taught-exact"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1d

    goto :goto_4

    .line 168
    :cond_1d
    goto :goto_c

    .line 165
    :cond_1e
    :goto_4
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p1

    .line 166
    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lt p1, p4, :cond_1f

    goto :goto_5

    :cond_1f
    move v3, v4

    .line 167
    :goto_5
    move v4, v3

    goto :goto_c

    .line 159
    :cond_20
    :goto_6
    const-string p1, "CLOSE_FOREGROUND"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    const-string p1, "ACTION:REPEAT_LAST"

    .line 160
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    goto :goto_7

    :cond_21
    move p1, v4

    goto :goto_8

    :cond_22
    :goto_7
    move p1, v3

    .line 161
    :goto_8
    if-nez p1, :cond_23

    sget-wide p3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    cmpl-double p1, p3, v7

    if-ltz p1, :cond_23

    goto :goto_9

    :cond_23
    move v3, v4

    .line 162
    :goto_9
    move v4, v3

    goto :goto_c

    .line 152
    :cond_24
    :goto_a
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix111;->earlyTaughtCloseOk()Z

    move-result p1

    if-eqz p1, :fix112_check_ref

    goto :goto_b

:fix112_check_ref
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_b

    :cond_25
    move v3, v4

    :goto_b
    move v4, v3

    .line 170
    :goto_c
    if-nez v4, :cond_26

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    return-object v1

    .line 171
    :cond_26
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result v4

    if-eqz v4, :fix112_call_gate

    goto :gate_fire

:fix112_call_gate
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/Aligner109;->gate(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :gate_fire

    return-object v1

    :gate_fire
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "command-early:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p0, v5, v6, p1}, Lcom/ousha/voiceaccess/fix/StreamAligner;->fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    .line 122
    :cond_27
    :goto_d
    return-object v1

    .line 172
    :catch_0
    move-exception p0

    .line 173
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "stream aligner failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SoutakFix"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    return-object v1

    .line 64
    :cond_28
    :goto_e
    return-object v1
.end method

.method public static reset()V
    .locals 1

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->resetState()V

    .line 53
    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    .line 54
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 55
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 56
    sput v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    .line 58
    return-void
.end method
