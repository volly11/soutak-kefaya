.class public final Lcom/ousha/voiceaccess/data/SessionLog;
.super Ljava/lang/Object;
.source "SessionLog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSessionLog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SessionLog.kt\ncom/ousha/voiceaccess/data/SessionLog\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,96:1\n533#2,6:97\n*S KotlinDebug\n*F\n+ 1 SessionLog.kt\ncom/ousha/voiceaccess/data/SessionLog\n*L\n54#1:97,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008J\u0010\u0010\u000c\u001a\u0004\u0018\u00010\n2\u0006\u0010\u0007\u001a\u00020\u0008R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/data/SessionLog;",
        "",
        "()V",
        "FILE_NAME",
        "",
        "appendSession",
        "",
        "context",
        "Landroid/content/Context;",
        "stats",
        "Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;",
        "describeLastSession",
        "lastSession",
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


# static fields
.field private static final FILE_NAME:Ljava/lang/String; = "session_log.jsonl"

.field public static final INSTANCE:Lcom/ousha/voiceaccess/data/SessionLog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ousha/voiceaccess/data/SessionLog;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/data/SessionLog;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/data/SessionLog;->INSTANCE:Lcom/ousha/voiceaccess/data/SessionLog;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final appendSession(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;)V
    .locals 3

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "stats"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 30
    const-string v0, "startMs"

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getStartMs()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 31
    const-string v0, "endMs"

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getEndMs()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 32
    const-string v0, "batteryStartPct"

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getBatteryStartPct()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 33
    const-string v0, "batteryEndPct"

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getBatteryEndPct()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 34
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempStartC()F

    move-result v0

    float-to-double v0, v0

    const-string v2, "tempStartC"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 35
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v0

    float-to-double v0, v0

    const-string v2, "tempPeakC"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 36
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempEndC()F

    move-result v0

    float-to-double v0, v0

    const-string v2, "tempEndC"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 37
    const-string v0, "loadTimeMs"

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getLoadTimeMs()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 38
    const-string v0, "threads"

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getThreads()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 39
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getListenedMinutes()F

    move-result v0

    float-to-double v0, v0

    const-string v2, "listenedMinutes"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 40
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getIdleMinutes()F

    move-result p2

    float-to-double v0, p2

    const-string p2, "idleMinutes"

    invoke-virtual {p0, p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 43
    :try_start_0
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v0, "session_log.jsonl"

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x2

    const/4 v0, 0x0

    invoke-static {p2, p0, v0, p1, v0}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final describeLastSession(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/data/SessionLog;->lastSession(Landroid/content/Context;)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "\u0644\u0633\u0647 \u0645\u0641\u064a\u0634 \u062c\u0644\u0633\u0629"

    return-object p0

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getEndMs()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getStartMs()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x414b774000000000L    # 3600000.0

    div-double/2addr v0, v2

    .line 82
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getBatteryStartPct()I

    move-result p1

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getBatteryEndPct()I

    move-result v2

    sub-int/2addr p1, v2

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpl-double v2, v0, v2

    const/4 v3, 0x1

    .line 83
    const-string v4, "format(...)"

    if-lez v2, :cond_1

    int-to-double v5, p1

    div-double/2addr v5, v0

    .line 85
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "\u0627\u0633\u062a\u0647\u0644\u0627\u0643 \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629 %.1f%% \u0641\u064a \u0627\u0644\u0633\u0627\u0639\u0629"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 87
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "\u0627\u0633\u062a\u0647\u0644\u0627\u0643 \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629 %d%% \u0641\u064a \u0627\u0644\u062c\u0644\u0633\u0629"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    :goto_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 92
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getListenedMinutes()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p1, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x3

    .line 89
    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s \u2022 \u0623\u0639\u0644\u0649 \u062d\u0631\u0627\u0631\u0629 %.1f\u00b0\u0645 \u2022 \u0627\u0633\u062a\u0645\u0627\u0639 %.0f \u062f\u0642\u064a\u0642\u0629"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final lastSession(Landroid/content/Context;)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 19

    const-string v0, "context"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "session_log.jsonl"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    const/4 v1, 0x1

    .line 54
    :try_start_0
    invoke-static {v0, v2, v1, v2}, Lkotlin/io/FilesKt;->readLines$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 97
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v0, v3}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 98
    :cond_1
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 99
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    .line 100
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 54
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/2addr v4, v1

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_0
    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_3

    return-object v2

    .line 55
    :cond_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 56
    new-instance v1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    .line 57
    const-string v3, "startMs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 58
    const-string v3, "endMs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 59
    const-string v3, "batteryStartPct"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    .line 60
    const-string v3, "batteryEndPct"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    .line 61
    const-string v3, "tempStartC"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v11, v3

    .line 62
    const-string v3, "tempPeakC"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v12, v3

    .line 63
    const-string v3, "tempEndC"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v13, v3

    .line 64
    const-string v3, "loadTimeMs"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    .line 65
    const-string v3, "threads"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    .line 66
    const-string v3, "listenedMinutes"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    double-to-float v3, v3

    .line 67
    const-string v4, "idleMinutes"

    move/from16 v17, v3

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v0, v2

    move-object v4, v1

    move/from16 v18, v0

    .line 56
    invoke-direct/range {v4 .. v18}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;-><init>(JJIIFFFJIFF)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v1

    goto :goto_1

    :catch_0
    const/4 v2, 0x0

    :goto_1
    return-object v2
.end method
