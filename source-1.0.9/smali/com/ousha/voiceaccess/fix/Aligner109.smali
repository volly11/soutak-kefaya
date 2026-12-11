.class public final Lcom/ousha/voiceaccess/fix/Aligner109;
.super Ljava/lang/Object;
.source "Aligner109.java"


# static fields
.field private static baseNorm:Ljava/lang/String;

.field public static volatile callActive:Z

.field private static lastFullNorm:Ljava/lang/String;

.field private static pendingCmd:Ljava/lang/String;

.field private static pendingHold:I

.field private static pendingMatch:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

.field public static pendingNorm:Ljava/lang/String;

.field public static volatile pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

.field private static pendingStable:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    .line 17
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->lastFullNorm:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adoptLastResult()V
    .locals 1

    .line 85
    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    return-void
.end method

.method public static applyFullText(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 31
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 32
    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 33
    sput-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->lastFullNorm:Ljava/lang/String;

    .line 34
    nop

    .line 35
    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 36
    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 38
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 39
    :cond_2
    return-object p0
.end method

.method public static clearPending()V
    .locals 1

    .line 65
    const/4 v0, 0x0

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingMatch:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 66
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingCmd:Ljava/lang/String;

    .line 67
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingNorm:Ljava/lang/String;

    .line 68
    const/4 v0, 0x0

    sput v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingHold:I

    .line 69
    sput v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingStable:I

    .line 70
    return-void
.end method

.method public static gate(Ljava/lang/String;Ljava/lang/String;)I
    .locals 13

    .line 88
    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 89
    const/4 v1, 0x0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 93
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v2

    .line 96
    const-string v3, "call"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    .line 97
    sget-boolean p0, Lcom/ousha/voiceaccess/fix/Aligner109;->callActive:Z

    if-eqz p0, :cond_1

    .line 98
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 99
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 100
    return v4

    .line 102
    :cond_1
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 103
    return v1

    .line 105
    :cond_2
    nop

    .line 106
    nop

    .line 107
    const-string v3, "ACTION:BACK"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x6

    if-eqz v3, :cond_4

    .line 108
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v3

    .line 109
    if-nez v3, :cond_3

    const/16 v3, 0x63

    goto :goto_0

    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .line 110
    :goto_0
    const/4 v6, 0x5

    if-gt v3, v6, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v3, v5, :cond_4

    .line 111
    nop

    .line 112
    const/4 v3, 0x4

    const/4 v6, 0x1

    goto :goto_1

    .line 117
    :cond_4
    const/4 v3, 0x2

    const/4 v6, 0x0

    :goto_1
    sget-wide v7, Lcom/ousha/voiceaccess/fix/MatchWorker;->capScore:D

    .line 118
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v9

    .line 119
    if-nez v9, :cond_5

    const/4 v9, 0x0

    goto :goto_2

    :cond_5
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    .line 120
    :goto_2
    if-nez v6, :cond_7

    const-wide v10, 0x3fed70a3d70a3d71L    # 0.92

    cmpl-double v12, v7, v10

    if-ltz v12, :cond_7

    if-lt v9, v5, :cond_7

    .line 121
    const-string v5, "taught"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "taught-exact"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    const-string v5, "built-in"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 122
    :cond_6
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 123
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 124
    return v4

    .line 127
    :cond_7
    if-nez v6, :cond_8

    sget-object p1, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingCmd:Ljava/lang/String;

    if-eqz p1, :cond_8

    sget-object p1, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingCmd:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 128
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 129
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 130
    return v4

    .line 132
    :cond_8
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingMatch:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 133
    sput-object v2, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingCmd:Ljava/lang/String;

    .line 134
    sput-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingNorm:Ljava/lang/String;

    .line 135
    sput v3, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingHold:I

    .line 136
    sput v1, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingStable:I

    .line 137
    return v1

    .line 90
    :cond_9
    :goto_3
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 91
    return v1
.end method

.method public static isCallActive(Landroid/content/Context;)Z
    .locals 2

    .line 74
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 75
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 76
    :catchall_0
    move-exception p0

    .line 77
    return v0
.end method

.method public static onFire()V
    .locals 1

    .line 43
    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->lastFullNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    .line 44
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 45
    return-void
.end method

.method public static onLatchRelease()V
    .locals 1

    .line 60
    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->lastFullNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    .line 61
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 62
    return-void
.end method

.method public static onWakeToCommand()V
    .locals 1

    .line 48
    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->lastFullNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    .line 49
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 50
    return-void
.end method

.method public static pollPending(ILjava/lang/String;Ljava/lang/String;J)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 2

    .line 148
    sget-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingMatch:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    goto :goto_1

    .line 149
    :cond_0
    sget-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingNorm:Ljava/lang/String;

    if-eqz p0, :cond_4

    sget-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingNorm:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 150
    :cond_1
    sget p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingStable:I

    add-int/2addr p0, v0

    sput p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingStable:I

    .line 151
    sget p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingStable:I

    sget p1, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingHold:I

    if-ge p0, p1, :cond_2

    return-object v1

    .line 152
    :cond_2
    sget-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingNorm:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sub-long/2addr p0, p3

    const-wide/16 p2, 0xbb8

    cmp-long p4, p0, p2

    if-gez p4, :cond_3

    .line 154
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 155
    return-object v1

    .line 157
    :cond_3
    sget-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingMatch:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 158
    sput-object p0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 159
    return-object p0

    .line 149
    :cond_4
    :goto_0
    return-object v1

    .line 148
    :cond_5
    :goto_1
    return-object v1
.end method

.method public static resetState()V
    .locals 1

    .line 53
    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->baseNorm:Ljava/lang/String;

    .line 54
    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->lastFullNorm:Ljava/lang/String;

    .line 55
    const/4 v0, 0x0

    sput-object v0, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 56
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Aligner109;->clearPending()V

    .line 57
    return-void
.end method
