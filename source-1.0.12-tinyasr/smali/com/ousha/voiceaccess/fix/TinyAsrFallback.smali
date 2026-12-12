.class public final Lcom/ousha/voiceaccess/fix/TinyAsrFallback;
.super Ljava/lang/Object;
.source "TinyAsrFallback.java"


# static fields
.field private static final NO_WAKE_BAR:D = 0.85

.field private static final TAG:Ljava/lang/String; = "TinyAsrFallback"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    return-void
.end method

.method private static score(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)D
    .registers 5

    .line 68
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 71
    :cond_5
    sput-wide v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 72
    const/4 v2, 0x0

    sput-object v2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 73
    sput-wide v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 74
    invoke-static {p1}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->adapt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 75
    sget-wide p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    return-wide p0
.end method

.method public static transcribeBest(Lcom/ousha/voiceaccess/engine/TinyAsrEngine;[SLcom/ousha/voiceaccess/engine/RegistryMatcher;)Ljava/lang/String;
    .registers 10

    .line 43
    const-string v0, "TinyAsrFallback"

    const-string v1, ""

    if-eqz p0, :cond_83

    if-eqz p1, :cond_83

    array-length v2, p1

    if-nez v2, :cond_d

    goto/16 :goto_83

    .line 46
    :cond_d
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->transcribeOnce([S)Ljava/lang/String;

    move-result-object v2

    .line 47
    if-eqz v2, :cond_7e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1a

    goto :goto_7e

    .line 51
    :cond_1a
    :try_start_1a
    invoke-static {p2, v2}, Lcom/ousha/voiceaccess/fix/TinyAsrFallback;->score(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)D

    move-result-wide v3

    .line 52
    const-wide v5, 0x3feb333333333333L    # 0.85

    cmpl-double v1, v3, v5

    if-ltz v1, :cond_28

    return-object v2

    .line 53
    :cond_28
    const-string v1, "ar"

    invoke-virtual {p0, p1, v1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->transcribeOnceLang([SLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 55
    if-eqz p0, :cond_61

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_37

    goto :goto_61

    .line 56
    :cond_37
    invoke-static {p2, p0}, Lcom/ousha/voiceaccess/fix/TinyAsrFallback;->score(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)D

    move-result-wide p1

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "fallback: ar-EG="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " ar="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_5b} :catch_62

    .line 58
    cmpl-double p1, p1, v3

    if-lez p1, :cond_60

    move-object v2, p0

    :cond_60
    return-object v2

    .line 55
    :cond_61
    :goto_61
    return-object v2

    .line 59
    :catch_62
    move-exception p0

    .line 60
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "transcribeBest failed, keeping ar-EG text: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 61
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 60
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    return-object v2

    .line 48
    :cond_7e
    :goto_7e
    if-nez v2, :cond_81

    goto :goto_82

    :cond_81
    move-object v1, v2

    :goto_82
    return-object v1

    .line 44
    :cond_83
    :goto_83
    return-object v1
.end method
