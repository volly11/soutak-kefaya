.class public final Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
.super Ljava/lang/Object;
.source "EngineStats.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/engine/EngineStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SessionStats"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\'\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001Bq\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\t\u00a2\u0006\u0002\u0010\u0010J\t\u0010$\u001a\u00020\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\tH\u00c6\u0003J\t\u0010&\u001a\u00020\tH\u00c6\u0003J\t\u0010\'\u001a\u00020\u0003H\u00c6\u0003J\t\u0010(\u001a\u00020\u0006H\u00c6\u0003J\t\u0010)\u001a\u00020\u0006H\u00c6\u0003J\t\u0010*\u001a\u00020\tH\u00c6\u0003J\t\u0010+\u001a\u00020\tH\u00c6\u0003J\t\u0010,\u001a\u00020\tH\u00c6\u0003J\t\u0010-\u001a\u00020\u0003H\u00c6\u0003J\t\u0010.\u001a\u00020\u0006H\u00c6\u0003Jw\u0010/\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u000e\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\tH\u00c6\u0001J\u0013\u00100\u001a\u0002012\u0008\u00102\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00103\u001a\u00020\u0006H\u00d6\u0001J\t\u00104\u001a\u000205H\u00d6\u0001R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\t8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0017\u001a\u00020\t8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0018\u0010\u0019R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u000f\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0019R\u0011\u0010\u000e\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0019R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001bR\u0011\u0010\u000b\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0019R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u0019R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u0019R\u0011\u0010\r\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u0012\u00a8\u00066"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;",
        "",
        "startMs",
        "",
        "endMs",
        "batteryStartPct",
        "",
        "batteryEndPct",
        "tempStartC",
        "",
        "tempPeakC",
        "tempEndC",
        "loadTimeMs",
        "threads",
        "listenedMinutes",
        "idleMinutes",
        "(JJIIFFFJIFF)V",
        "getBatteryEndPct",
        "()I",
        "getBatteryStartPct",
        "drainPerHour",
        "getDrainPerHour",
        "()Ljava/lang/Float;",
        "durationMinutes",
        "getDurationMinutes",
        "()F",
        "getEndMs",
        "()J",
        "getIdleMinutes",
        "getListenedMinutes",
        "getLoadTimeMs",
        "getStartMs",
        "getTempEndC",
        "getTempPeakC",
        "getTempStartC",
        "getThreads",
        "component1",
        "component10",
        "component11",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private final batteryEndPct:I

.field private final batteryStartPct:I

.field private final endMs:J

.field private final idleMinutes:F

.field private final listenedMinutes:F

.field private final loadTimeMs:J

.field private final startMs:J

.field private final tempEndC:F

.field private final tempPeakC:F

.field private final tempStartC:F

.field private final threads:I


# direct methods
.method public constructor <init>(JJIIFFFJIFF)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-wide p1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    .line 31
    iput-wide p3, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    .line 32
    iput p5, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    .line 33
    iput p6, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    .line 34
    iput p7, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    .line 35
    iput p8, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    .line 36
    iput p9, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    .line 37
    iput-wide p10, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    .line 38
    iput p12, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    .line 39
    iput p13, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    .line 40
    iput p14, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    return-void
.end method

.method public synthetic constructor <init>(JJIIFFFJIFFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 19

    move/from16 v0, p15

    and-int/lit8 v1, v0, 0x2

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    move-wide v7, v2

    goto :goto_0

    :cond_0
    move-wide/from16 v7, p3

    :goto_0
    and-int/lit8 v1, v0, 0x4

    const/4 v4, -0x1

    if-eqz v1, :cond_1

    move v9, v4

    goto :goto_1

    :cond_1
    move/from16 v9, p5

    :goto_1
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_2

    move v10, v4

    goto :goto_2

    :cond_2
    move/from16 v10, p6

    :goto_2
    and-int/lit8 v1, v0, 0x10

    const/high16 v4, 0x7fc00000    # Float.NaN

    if-eqz v1, :cond_3

    move v11, v4

    goto :goto_3

    :cond_3
    move/from16 v11, p7

    :goto_3
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_4

    move v12, v4

    goto :goto_4

    :cond_4
    move/from16 v12, p8

    :goto_4
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_5

    move v13, v4

    goto :goto_5

    :cond_5
    move/from16 v13, p9

    :goto_5
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_6

    move-wide v14, v2

    goto :goto_6

    :cond_6
    move-wide/from16 v14, p10

    :goto_6
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_7

    const/4 v1, 0x2

    move/from16 v16, v1

    goto :goto_7

    :cond_7
    move/from16 v16, p12

    :goto_7
    and-int/lit16 v1, v0, 0x200

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    move/from16 v17, v2

    goto :goto_8

    :cond_8
    move/from16 v17, p13

    :goto_8
    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_9

    move/from16 v18, v2

    goto :goto_9

    :cond_9
    move/from16 v18, p14

    :goto_9
    move-object/from16 v4, p0

    move-wide/from16 v5, p1

    .line 29
    invoke-direct/range {v4 .. v18}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;-><init>(JJIIFFFJIFF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;JJIIFFFJIFFILjava/lang/Object;)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 15

    move-object v0, p0

    move/from16 v1, p15

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-wide v2, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p1

    :goto_0
    and-int/lit8 v4, v1, 0x2

    if-eqz v4, :cond_1

    iget-wide v4, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    goto :goto_1

    :cond_1
    move-wide/from16 v4, p3

    :goto_1
    and-int/lit8 v6, v1, 0x4

    if-eqz v6, :cond_2

    iget v6, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    goto :goto_2

    :cond_2
    move/from16 v6, p5

    :goto_2
    and-int/lit8 v7, v1, 0x8

    if-eqz v7, :cond_3

    iget v7, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    goto :goto_3

    :cond_3
    move/from16 v7, p6

    :goto_3
    and-int/lit8 v8, v1, 0x10

    if-eqz v8, :cond_4

    iget v8, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    goto :goto_4

    :cond_4
    move/from16 v8, p7

    :goto_4
    and-int/lit8 v9, v1, 0x20

    if-eqz v9, :cond_5

    iget v9, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    goto :goto_5

    :cond_5
    move/from16 v9, p8

    :goto_5
    and-int/lit8 v10, v1, 0x40

    if-eqz v10, :cond_6

    iget v10, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    goto :goto_6

    :cond_6
    move/from16 v10, p9

    :goto_6
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_7

    iget-wide v11, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    goto :goto_7

    :cond_7
    move-wide/from16 v11, p10

    :goto_7
    and-int/lit16 v13, v1, 0x100

    if-eqz v13, :cond_8

    iget v13, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    goto :goto_8

    :cond_8
    move/from16 v13, p12

    :goto_8
    and-int/lit16 v14, v1, 0x200

    if-eqz v14, :cond_9

    iget v14, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    goto :goto_9

    :cond_9
    move/from16 v14, p13

    :goto_9
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_a

    iget v1, v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    goto :goto_a

    :cond_a
    move/from16 v1, p14

    :goto_a
    move-wide/from16 p1, v2

    move-wide/from16 p3, v4

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move-wide/from16 p10, v11

    move/from16 p12, v13

    move/from16 p13, v14

    move/from16 p14, v1

    invoke-virtual/range {p0 .. p14}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->copy(JJIIFFFJIFF)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    return-wide v0
.end method

.method public final component10()F
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    return p0
.end method

.method public final component11()F
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    return p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    return-wide v0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    return p0
.end method

.method public final component5()F
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    return p0
.end method

.method public final component6()F
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    return p0
.end method

.method public final component7()F
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    return p0
.end method

.method public final component8()J
    .locals 2

    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    return-wide v0
.end method

.method public final component9()I
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    return p0
.end method

.method public final copy(JJIIFFFJIFF)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 16

    new-instance v15, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-object v0, v15

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-wide/from16 v10, p10

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    invoke-direct/range {v0 .. v14}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;-><init>(JJIIFFFJIFF)V

    return-object v15
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    iget-wide v3, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    iget-wide v5, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    iget-wide v5, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_8

    return v2

    :cond_8
    iget-wide v3, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    iget-wide v5, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    iget v3, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_b

    return v2

    :cond_b
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    iget p1, p1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final getBatteryEndPct()I
    .locals 0

    .line 33
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    return p0
.end method

.method public final getBatteryStartPct()I
    .locals 0

    .line 32
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    return p0
.end method

.method public final getDrainPerHour()Ljava/lang/Float;
    .locals 6

    .line 52
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    iget-wide v2, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    cmp-long v4, v0, v2

    const/4 v5, 0x0

    if-lez v4, :cond_2

    iget v4, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    if-ltz v4, :cond_2

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    sub-long/2addr v0, v2

    long-to-float v0, v0

    const v1, 0x4a5bba00    # 3600000.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1

    return-object v5

    :cond_1
    sub-int/2addr v4, p0

    int-to-float p0, v4

    div-float/2addr p0, v0

    .line 55
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    return-object v5
.end method

.method public final getDurationMinutes()F
    .locals 4

    .line 44
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    iget-wide v2, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    sub-long/2addr v0, v2

    long-to-float p0, v0

    const v0, 0x476a6000    # 60000.0f

    div-float/2addr p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getEndMs()J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    return-wide v0
.end method

.method public final getIdleMinutes()F
    .locals 0

    .line 40
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    return p0
.end method

.method public final getListenedMinutes()F
    .locals 0

    .line 39
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    return p0
.end method

.method public final getLoadTimeMs()J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    return-wide v0
.end method

.method public final getStartMs()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    return-wide v0
.end method

.method public final getTempEndC()F
    .locals 0

    .line 36
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    return p0
.end method

.method public final getTempPeakC()F
    .locals 0

    .line 35
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    return p0
.end method

.method public final getTempStartC()F
    .locals 0

    .line 34
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    return p0
.end method

.method public final getThreads()I
    .locals 0

    .line 38
    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 15

    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->startMs:J

    iget-wide v2, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->endMs:J

    iget v4, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryStartPct:I

    iget v5, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->batteryEndPct:I

    iget v6, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempStartC:F

    iget v7, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempPeakC:F

    iget v8, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->tempEndC:F

    iget-wide v9, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->loadTimeMs:J

    iget v11, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->threads:I

    iget v12, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->listenedMinutes:F

    iget p0, p0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->idleMinutes:F

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "SessionStats(startMs="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", endMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", batteryStartPct="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", batteryEndPct="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tempStartC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tempPeakC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tempEndC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", loadTimeMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", threads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", listenedMinutes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", idleMinutes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
