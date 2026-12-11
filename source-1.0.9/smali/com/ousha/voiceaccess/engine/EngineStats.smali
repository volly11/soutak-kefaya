.class public final Lcom/ousha/voiceaccess/engine/EngineStats;
.super Ljava/lang/Object;
.source "EngineStats.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\t\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0016B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\tJ&\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u0008J\u0016\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0008J\u001e\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0004J\u0016\u0010\u0015\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/EngineStats;",
        "",
        "()V",
        "batteryPercent",
        "",
        "context",
        "Landroid/content/Context;",
        "batteryTemperatureC",
        "",
        "(Landroid/content/Context;)Ljava/lang/Float;",
        "endSession",
        "Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;",
        "stats",
        "listenedMinutes",
        "idleMinutes",
        "recordPeakTemp",
        "tempC",
        "startSession",
        "loadTimeMs",
        "",
        "threads",
        "updatePeakTemp",
        "SessionStats",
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
.field public static final INSTANCE:Lcom/ousha/voiceaccess/engine/EngineStats;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ousha/voiceaccess/engine/EngineStats;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/engine/EngineStats;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/engine/EngineStats;->INSTANCE:Lcom/ousha/voiceaccess/engine/EngineStats;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final batteryPercent(Landroid/content/Context;)I
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    const-string p0, "batterymanager"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Landroid/os/BatteryManager;

    if-eqz p1, :cond_0

    check-cast p0, Landroid/os/BatteryManager;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 p1, -0x1

    if-nez p0, :cond_1

    return p1

    :cond_1
    const/4 v0, 0x4

    .line 63
    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result p0

    if-gez p0, :cond_2

    goto :goto_1

    :cond_2
    move p1, p0

    :goto_1
    return p1
.end method

.method public final batteryTemperatureC(Landroid/content/Context;)Ljava/lang/Float;
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    new-instance p0, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {p0, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 76
    :cond_0
    const-string p1, "temperature"

    const/high16 v1, -0x80000000

    invoke-virtual {p0, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    if-ne p0, v1, :cond_1

    return-object v0

    :cond_1
    int-to-float p0, p0

    const/high16 p1, 0x41200000    # 10.0f

    div-float/2addr p0, p1

    .line 78
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public final endSession(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;FF)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 19

    const-string v0, "context"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stats"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    invoke-virtual/range {p0 .. p1}, Lcom/ousha/voiceaccess/engine/EngineStats;->batteryTemperatureC(Landroid/content/Context;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x7fc00000    # Float.NaN

    :goto_0
    move v11, v0

    .line 123
    invoke-static {v11}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v0

    :goto_1
    move v10, v0

    goto :goto_2

    .line 124
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2

    move v10, v11

    goto :goto_2

    .line 125
    :cond_2
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v0

    invoke-static {v0, v11}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_1

    .line 128
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 129
    invoke-virtual/range {p0 .. p1}, Lcom/ousha/voiceaccess/engine/EngineStats;->batteryPercent(Landroid/content/Context;)I

    move-result v8

    const/16 v17, 0x195

    const/16 v18, 0x0

    const-wide/16 v3, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    move-object/from16 v2, p2

    move/from16 v15, p3

    move/from16 v16, p4

    .line 127
    invoke-static/range {v2 .. v18}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->copy$default(Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;JJIIFFFJIFFILjava/lang/Object;)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-result-object v0

    return-object v0
.end method

.method public final recordPeakTemp(Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;F)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 17

    move-object/from16 v0, p1

    const-string v1, "stats"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 100
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_1

    move/from16 v8, p2

    goto :goto_0

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->getTempPeakC()F

    move-result v1

    move/from16 v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move v8, v1

    :goto_0
    const/16 v15, 0x7df

    const/16 v16, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v0, p1

    .line 101
    invoke-static/range {v0 .. v16}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;->copy$default(Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;JJIIFFFJIFFILjava/lang/Object;)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-result-object v0

    return-object v0
.end method

.method public final startSession(Landroid/content/Context;JI)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 19

    const-string v0, "context"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual/range {p0 .. p1}, Lcom/ousha/voiceaccess/engine/EngineStats;->batteryTemperatureC(Landroid/content/Context;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x7fc00000    # Float.NaN

    :goto_0
    move v10, v0

    .line 84
    new-instance v0, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-object v2, v0

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 86
    invoke-virtual/range {p0 .. p1}, Lcom/ousha/voiceaccess/engine/EngineStats;->batteryPercent(Landroid/content/Context;)I

    move-result v7

    const/16 v17, 0x64a

    const/16 v18, 0x0

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move v9, v10

    move-wide/from16 v12, p2

    move/from16 v14, p4

    .line 84
    invoke-direct/range {v2 .. v18}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;-><init>(JJIIFFFJIFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public final updatePeakTemp(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stats"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/engine/EngineStats;->batteryTemperatureC(Landroid/content/Context;)Ljava/lang/Float;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 107
    invoke-virtual {p0, p2, p1}, Lcom/ousha/voiceaccess/engine/EngineStats;->recordPeakTemp(Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;F)Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p2
.end method
