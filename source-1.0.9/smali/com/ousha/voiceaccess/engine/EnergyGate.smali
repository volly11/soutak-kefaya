.class public final Lcom/ousha/voiceaccess/engine/EnergyGate;
.super Ljava/lang/Object;
.source "EnergyGate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;
    }
.end annotation


# static fields
.field public static final DEFAULT_RMS_THRESHOLD:I = 0x190

.field public static final PRE_ROLL_MS:I = 0x258

.field public static final PRE_ROLL_SAMPLES:I = 0x2580

.field public static final SAMPLE_RATE:I = 0x3e80

.field public static final SLEEP_AFTER_SILENCE_MS:I = 0xbb8


# instance fields
.field private isSleeping:Z

.field private lastRms:I

.field private noiseFloor:F

.field private final ring:[S

.field private ringCount:I

.field private ringWrite:I

.field private final rmsThreshold:I

.field private silentSamples:I

.field private warmupFrames:I

.field private wasFeeding:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    const/16 v0, 0x190

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/engine/EnergyGate;-><init>(I)V

    .line 35
    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/16 v0, 0x2580

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ring:[S

    .line 38
    iput p1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->rmsThreshold:I

    .line 39
    return-void
.end method

.method public constructor <init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 42
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/16 p1, 0x190

    :cond_0
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/EnergyGate;-><init>(I)V

    .line 43
    return-void
.end method


# virtual methods
.method public final drainPreRoll()[S
    .locals 6

    .line 131
    iget v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    .line 132
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 133
    new-array v0, v1, [S

    return-object v0

    .line 135
    :cond_0
    new-array v2, v0, [S

    .line 136
    iget v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringWrite:I

    sub-int/2addr v3, v0

    add-int/lit16 v3, v3, 0x4b00

    rem-int/lit16 v3, v3, 0x2580

    .line 137
    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_1

    .line 138
    iget-object v5, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ring:[S

    aget-short v5, v5, v3

    aput-short v5, v2, v4

    .line 139
    add-int/lit8 v3, v3, 0x1

    rem-int/lit16 v3, v3, 0x2580

    .line 137
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 141
    :cond_1
    iput v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    .line 142
    return-object v2
.end method

.method public final getEffectiveThreshold()I
    .locals 2

    .line 72
    iget v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    const v1, 0x3faccccd    # 1.35f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 73
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->rmsThreshold:I

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public final getLastRms()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->lastRms:I

    return v0
.end method

.method public final getNoiseFloor()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    float-to-int v0, v0

    return v0
.end method

.method public final getRmsThreshold()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->rmsThreshold:I

    return v0
.end method

.method public final getWasFeeding()Z
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->wasFeeding:Z

    return v0
.end method

.method public final isSleeping()Z
    .locals 1

    .line 54
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->isSleeping:Z

    return v0
.end method

.method public final preRollBuffered()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    return v0
.end method

.method public final process([SI)Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;
    .locals 7

    .line 77
    if-eqz p1, :cond_c

    if-gtz p2, :cond_0

    goto/16 :goto_3

    .line 80
    :cond_0
    array-length v0, p1

    if-le p2, v0, :cond_1

    .line 81
    array-length p2, p1

    .line 83
    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x1

    if-ge v1, p2, :cond_3

    .line 84
    iget-object v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ring:[S

    iget v4, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringWrite:I

    aget-short v5, p1, v1

    aput-short v5, v3, v4

    .line 85
    iget v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringWrite:I

    add-int/2addr v3, v2

    const/16 v4, 0x2580

    rem-int/2addr v3, v4

    iput v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringWrite:I

    .line 86
    iget v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    if-ge v3, v4, :cond_2

    .line 87
    iget v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    .line 83
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 90
    :cond_3
    nop

    .line 91
    const-wide/16 v3, 0x0

    move v1, v0

    :goto_1
    if-ge v1, p2, :cond_4

    .line 92
    aget-short v5, p1, v1

    int-to-long v5, v5

    .line 93
    mul-long/2addr v5, v5

    add-long/2addr v3, v5

    .line 91
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 95
    :cond_4
    long-to-double v3, v3

    int-to-double v5, p2

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-int p1, v3

    .line 96
    iput p1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->lastRms:I

    .line 102
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->warmupFrames:I

    const/16 v3, 0x14

    if-ge v1, v3, :cond_8

    .line 103
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->warmupFrames:I

    if-nez v1, :cond_5

    .line 104
    int-to-float v1, p1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    goto :goto_2

    .line 105
    :cond_5
    int-to-float v1, p1

    iget v4, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    const v5, 0x3f99999a    # 1.2f

    mul-float/2addr v4, v5

    const/high16 v5, 0x42480000    # 50.0f

    add-float/2addr v4, v5

    cmpg-float v4, v1, v4

    if-gez v4, :cond_6

    .line 106
    iget v4, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v5

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v5

    add-float/2addr v4, v1

    iput v4, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    .line 108
    :cond_6
    :goto_2
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    const v4, 0x45bb8000    # 6000.0f

    cmpl-float v1, v1, v4

    if-lez v1, :cond_7

    .line 109
    iput v4, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    .line 111
    :cond_7
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->warmupFrames:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->warmupFrames:I

    .line 113
    :cond_8
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/EnergyGate;->getEffectiveThreshold()I

    move-result v1

    if-lt p1, v1, :cond_9

    .line 114
    iput v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->silentSamples:I

    .line 115
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->isSleeping:Z

    .line 116
    iput-boolean v2, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->wasFeeding:Z

    .line 117
    sget-object p1, Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;->FEED:Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;

    return-object p1

    .line 119
    :cond_9
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->warmupFrames:I

    if-lt v1, v3, :cond_a

    .line 120
    iget v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    const v3, 0x3f7ae148    # 0.98f

    mul-float/2addr v1, v3

    int-to-float p1, p1

    const v3, 0x3ca3d70a    # 0.02f

    mul-float/2addr p1, v3

    add-float/2addr v1, p1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->noiseFloor:F

    .line 122
    :cond_a
    iget p1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->silentSamples:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->silentSamples:I

    .line 123
    iget p1, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->silentSamples:I

    const p2, 0xbb80

    if-lt p1, p2, :cond_b

    .line 124
    iput-boolean v2, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->isSleeping:Z

    .line 126
    :cond_b
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->wasFeeding:Z

    .line 127
    sget-object p1, Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;->IDLE:Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;

    return-object p1

    .line 78
    :cond_c
    :goto_3
    sget-object p1, Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;->IDLE:Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;

    return-object p1
.end method

.method public final reset()V
    .locals 1

    .line 146
    const/4 v0, 0x0

    iput v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringCount:I

    .line 147
    iput v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->ringWrite:I

    .line 148
    iput v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->silentSamples:I

    .line 149
    iput v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->lastRms:I

    .line 150
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->isSleeping:Z

    .line 151
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/EnergyGate;->wasFeeding:Z

    .line 153
    return-void
.end method
