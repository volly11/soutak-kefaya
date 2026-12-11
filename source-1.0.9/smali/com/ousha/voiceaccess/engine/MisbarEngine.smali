.class public final Lcom/ousha/voiceaccess/engine/MisbarEngine;
.super Ljava/lang/Object;
.source "MisbarEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/engine/MisbarEngine$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0017\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\u0018\u0000 !2\u00020\u0001:\u0001!B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019J\u000e\u0010\u001a\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u0004J\u0006\u0010\u001c\u001a\u00020\u000bJ\u0006\u0010\u001d\u001a\u00020\u0015J\u0006\u0010\u001e\u001a\u00020\u0006J\u0006\u0010\u001f\u001a\u00020\u0015J\u000e\u0010 \u001a\u00020\u000b2\u0006\u0010\u0016\u001a\u00020\u0017R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0006@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u001e\u0010\t\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0006@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\r\u001a\u00020\u000c2\u0006\u0010\u0005\u001a\u00020\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/MisbarEngine;",
        "",
        "()V",
        "appContext",
        "Landroid/content/Context;",
        "<set-?>",
        "",
        "isLoaded",
        "()Z",
        "isStreaming",
        "lastPolledText",
        "",
        "",
        "loadTimeMs",
        "getLoadTimeMs",
        "()J",
        "recognizer",
        "Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;",
        "stream",
        "Lcom/k2fsa/sherpa/onnx/OnlineStream;",
        "feed",
        "",
        "samples",
        "",
        "count",
        "",
        "load",
        "context",
        "pollText",
        "release",
        "startStream",
        "stopStream",
        "transcribeOnce",
        "Companion",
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
.field public static final Companion:Lcom/ousha/voiceaccess/engine/MisbarEngine$Companion;

.field public static final DECODING_METHOD:Ljava/lang/String; = "greedy_search"

.field public static final MODEL_ASSET:Ljava/lang/String; = "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

.field public static final NUM_THREADS:I = 0x2

.field public static final SAMPLE_RATE:I = 0x3e80

.field private static final TAG:Ljava/lang/String; = "MisbarEngine"

.field public static final TOKENS_ASSET:Ljava/lang/String; = "ousha_sherpa/tokens.txt"


# instance fields
.field private appContext:Landroid/content/Context;

.field private volatile isLoaded:Z

.field private volatile isStreaming:Z

.field private lastPolledText:Ljava/lang/String;

.field private volatile loadTimeMs:J

.field private recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

.field private stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/engine/MisbarEngine$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/engine/MisbarEngine$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->Companion:Lcom/ousha/voiceaccess/engine/MisbarEngine$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    const-string v0, ""

    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final declared-synchronized feed([SI)V
    .locals 6

    monitor-enter p0

    :try_start_0
    const-string v0, "samples"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 172
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    if-gtz p2, :cond_2

    .line 173
    monitor-exit p0

    return-void

    .line 174
    :cond_2
    :try_start_2
    array-length v2, p1

    invoke-static {p2, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p2

    .line 175
    new-array v2, p2, [F

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_3

    aget-short v4, p1, v3

    int-to-float v4, v4

    const/high16 v5, 0x47000000    # 32768.0f

    div-float/2addr v4, v5

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/16 p1, 0x3e80

    .line 176
    invoke-virtual {v1, v2, p1}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    .line 177
    invoke-virtual {v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 178
    invoke-virtual {v0, v1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 180
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public final getLoadTimeMs()J
    .locals 2

    .line 84
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->loadTimeMs:J

    return-wide v0
.end method

.method public final isLoaded()Z
    .locals 0

    .line 79
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z

    return p0
.end method

.method public final isStreaming()Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isStreaming:Z

    return p0
.end method

.method public final declared-synchronized load(Landroid/content/Context;)Z
    .locals 32

    move-object/from16 v1, p0

    const-string v0, "loaded in "

    const-string v2, "load failed: "

    monitor-enter p0

    :try_start_0
    const-string v3, "context"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    iget-boolean v3, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    monitor-exit p0

    return v5

    .line 110
    :cond_0
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iput-object v3, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->appContext:Landroid/content/Context;

    .line 111
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 113
    :try_start_2
    invoke-static/range {p1 .. p1}, Lcom/ousha/voiceaccess/fix/ModelStore;->prepare(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v30

    new-instance v3, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/16 v9, 0x3e80

    const/16 v10, 0x50

    const/4 v11, 0x0

    move-object v8, v3

    invoke-direct/range {v8 .. v13}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 114
    new-instance v10, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    .line 115
    new-instance v8, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    if-eqz v30, :cond_1

    const/16 v31, 0x0

    aget-object v9, v30, v31

    goto :goto_0

    :cond_1
    const-string v9, "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

    :goto_0
    invoke-direct {v8, v9}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    .line 116
    if-eqz v30, :cond_2

    const/16 v31, 0x1

    aget-object v21, v30, v31

    goto :goto_1

    :cond_2
    const-string v21, "ousha_sherpa/tokens.txt"

    .line 118
    :goto_1
    const-string v24, "cpu"

    const/16 v28, 0x1d3b

    const/16 v29, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object v14, v10

    move-object/from16 v17, v8

    .line 114
    invoke-direct/range {v14 .. v29}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Lcom/k2fsa/sherpa/onnx/KaldiModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 122
    new-instance v9, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;

    .line 125
    const-string v16, "greedy_search"

    const/16 v23, 0x3f3c

    const/16 v24, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v8, v9

    move-object v5, v9

    move-object v9, v3

    .line 122
    invoke-direct/range {v8 .. v24}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;-><init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;Lcom/k2fsa/sherpa/onnx/HomophoneReplacerConfig;Lcom/k2fsa/sherpa/onnx/EndpointConfig;ZLjava/lang/String;ILjava/lang/String;FLjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 128
    new-instance v3, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    if-eqz v30, :cond_3

    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    :goto_2
    invoke-direct {v3, v4, v5}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)V

    iput-object v3, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 129
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v6

    iput-wide v3, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->loadTimeMs:J

    const/4 v3, 0x1

    .line 130
    iput-boolean v3, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z

    .line 131
    const-string v4, "MisbarEngine"

    iget-wide v5, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->loadTimeMs:J

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "ms (threads=2)"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v5, v3

    goto :goto_3

    :catch_0
    move-exception v0

    .line 134
    :try_start_3
    const-string v3, "MisbarEngine"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 135
    iput-object v0, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    const/4 v5, 0x0

    .line 136
    iput-boolean v5, v1, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 112
    :goto_3
    monitor-exit p0

    return v5

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public final declared-synchronized pollText()Ljava/lang/String;
    .locals 5

    const-string v0, "pollText failed: "

    monitor-enter p0

    .line 191
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    if-nez v1, :cond_0

    const-string v0, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 192
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    if-nez v2, :cond_1

    const-string v0, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 194
    :cond_1
    :try_start_2
    invoke-virtual {v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->getResult(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;

    move-result-object v1

    invoke-virtual {v1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_2

    .line 198
    :try_start_3
    const-string v0, ""
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 199
    :cond_2
    :try_start_4
    move-object v1, v0

    .line 206
    :goto_0
    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 207
    monitor-exit p0

    return-object v1

    :catch_0
    move-exception v1

    .line 196
    :try_start_5
    const-string v2, "MisbarEngine"

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    const-string v0, ""
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method public final declared-synchronized release()V
    .locals 6

    const-string v0, "release failed: "

    monitor-enter p0

    .line 230
    :try_start_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stopStream()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 232
    :try_start_1
    iget-object v3, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 236
    :cond_0
    :try_start_2
    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 237
    :goto_0
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 234
    :try_start_3
    const-string v4, "MisbarEngine"

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 236
    :try_start_4
    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    .line 239
    :goto_1
    monitor-exit p0

    return-void

    .line 236
    :goto_2
    :try_start_5
    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 237
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z

    throw v0

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method public final declared-synchronized startStream()Z
    .locals 6

    const-string v0, "startStream failed: "

    monitor-enter p0

    .line 147
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit p0

    return v2

    .line 148
    :cond_0
    :try_start_1
    iget-object v3, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    monitor-exit p0

    return v4

    :cond_1
    const/4 v3, 0x0

    .line 150
    :try_start_2
    invoke-static {v1, v3, v4, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->createStream$default(Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;Ljava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlineStream;

    move-result-object v1

    iput-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    .line 151
    const-string v1, ""

    iput-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;

    .line 152
    iput-boolean v4, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isStreaming:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v2, v4

    goto :goto_0

    :catch_0
    move-exception v1

    .line 155
    :try_start_3
    const-string v4, "MisbarEngine"

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iput-object v3, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    .line 157
    iput-boolean v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isStreaming:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 149
    :goto_0
    monitor-exit p0

    return v2

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public final declared-synchronized stopStream()V
    .locals 6

    const-string v0, "stopStream failed: "

    monitor-enter p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 214
    :try_start_0
    iget-object v3, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    :cond_0
    :try_start_1
    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    .line 219
    const-string v0, ""

    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;

    .line 220
    :goto_0
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isStreaming:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 216
    :try_start_2
    const-string v4, "MisbarEngine"

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 218
    :try_start_3
    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    .line 219
    const-string v0, ""

    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    .line 222
    :goto_1
    monitor-exit p0

    return-void

    .line 218
    :goto_2
    :try_start_4
    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->stream:Lcom/k2fsa/sherpa/onnx/OnlineStream;

    .line 219
    const-string v2, ""

    iput-object v2, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;

    .line 220
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isStreaming:Z

    throw v0

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public final declared-synchronized transcribeOnce([S)Ljava/lang/String;
    .locals 10

    const-string v0, "transcribeOnce: createStream failed: "

    monitor-enter p0

    :try_start_0
    const-string v1, "samples"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    array-length v1, p1

    if-nez v1, :cond_0

    const-string p1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object p1

    .line 256
    :cond_0
    :try_start_1
    iget-boolean v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded:Z

    if-nez v1, :cond_2

    .line 257
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->appContext:Landroid/content/Context;

    if-nez v1, :cond_1

    const-string p1, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    .line 258
    :cond_1
    :try_start_2
    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->load(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string p1, ""
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-object p1

    .line 260
    :cond_2
    :try_start_3
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    if-nez v1, :cond_3

    const-string p1, ""
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-object p1

    :cond_3
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 262
    :try_start_4
    invoke-static {v1, v3, v2, v3}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->createStream$default(Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;Ljava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlineStream;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v2, 0x0

    move v3, v2

    .line 271
    :goto_0
    :try_start_5
    array-length v4, p1

    const/16 v5, 0x3e80

    if-ge v3, v4, :cond_6

    .line 272
    array-length v4, p1

    sub-int/2addr v4, v3

    const/16 v6, 0x1f40

    invoke-static {v4, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v4

    .line 273
    new-array v6, v4, [F

    move v7, v2

    :goto_1
    if-ge v7, v4, :cond_4

    add-int v8, v3, v7

    aget-short v8, p1, v8

    int-to-float v8, v8

    const/high16 v9, 0x47000000    # 32768.0f

    div-float/2addr v8, v9

    aput v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 274
    :cond_4
    invoke-virtual {v0, v6, v5}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    :goto_2
    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    goto :goto_2

    :cond_5
    add-int/2addr v3, v4

    goto :goto_0

    .line 279
    :cond_6
    new-array p1, v5, [F

    .line 280
    invoke-virtual {v0, p1, v5}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    .line 281
    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    .line 282
    :cond_7
    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->getResult(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;->getText()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    const-string p1, ""
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 288
    :cond_8
    :try_start_6
    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 282
    :catch_0
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 284
    :try_start_7
    const-string v1, "MisbarEngine"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "transcribeOnce failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    const-string p1, ""
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 288
    :try_start_8
    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 285
    :catch_2
    monitor-exit p0

    return-object p1

    .line 288
    :goto_3
    :try_start_9
    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 289
    :catch_3
    :try_start_a
    throw p1

    :catch_4
    move-exception p1

    .line 264
    const-string v1, "MisbarEngine"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    const-string p1, ""
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    monitor-exit p0

    return-object p1

    :catchall_1
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    throw p1
.end method
