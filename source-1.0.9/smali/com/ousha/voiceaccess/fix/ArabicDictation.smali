.class public final Lcom/ousha/voiceaccess/fix/ArabicDictation;
.super Ljava/lang/Object;
.source "ArabicDictation.java"


# static fields
.field private static final MODEL_ASSET:Ljava/lang/String; = "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

.field private static final TAG:Ljava/lang/String; = "ArabicDictation"

.field private static final TOKENS_ASSET:Ljava/lang/String; = "ousha_sherpa/tokens.txt"


# instance fields
.field private volatile isLoaded:Z

.field private recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static stripDiacritics(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 105
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 106
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 107
    const/16 v3, 0x64b

    if-lt v2, v3, :cond_0

    const/16 v3, 0x65f

    if-le v2, v3, :cond_2

    :cond_0
    const/16 v3, 0x670

    if-eq v2, v3, :cond_2

    const/16 v3, 0x640

    if-ne v2, v3, :cond_1

    .line 108
    goto :goto_1

    .line 110
    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 105
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 112
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final isLoaded()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z

    return v0
.end method

.method public final declared-synchronized load(Landroid/content/Context;)Z
    .locals 22

    move-object/from16 v1, p0

    monitor-enter p0

    .line 33
    :try_start_0
    iget-boolean v0, v1, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 34
    monitor-exit p0

    return v2

    .line 37
    :cond_0
    :try_start_1
    new-instance v0, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;

    new-instance v5, Lcom/k2fsa/sherpa/onnx/FeatureConfig;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/16 v6, 0x3e80

    const/16 v7, 0x50

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/k2fsa/sherpa/onnx/FeatureConfig;-><init>(IIFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    new-instance v6, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;

    new-instance v9, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;

    const-string v7, "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

    invoke-direct {v9, v7}, Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;-><init>(Ljava/lang/String;)V

    const-string v13, "ousha_sherpa/tokens.txt"

    const-string v16, "cpu"

    const/16 v20, 0x1d3b

    const/16 v21, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v6 .. v21}, Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;-><init>(Lcom/k2fsa/sherpa/onnx/OnlineTransducerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineParaformerModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineZipformer2CtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineNeMoCtcModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineToneCtcModelConfig;Lcom/k2fsa/sherpa/onnx/KaldiModelConfig;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v12, "greedy_search"

    const/16 v19, 0x3f3c

    const/16 v20, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v4 .. v20}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;-><init>(Lcom/k2fsa/sherpa/onnx/FeatureConfig;Lcom/k2fsa/sherpa/onnx/OnlineModelConfig;Lcom/k2fsa/sherpa/onnx/OnlineLMConfig;Lcom/k2fsa/sherpa/onnx/OnlineCtcFstDecoderConfig;Lcom/k2fsa/sherpa/onnx/HomophoneReplacerConfig;Lcom/k2fsa/sherpa/onnx/EndpointConfig;ZLjava/lang/String;ILjava/lang/String;FLjava/lang/String;Ljava/lang/String;FILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-direct {v0, v3, v4}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;-><init>(Landroid/content/res/AssetManager;Lcom/k2fsa/sherpa/onnx/OnlineRecognizerConfig;)V

    iput-object v0, v1, Lcom/ousha/voiceaccess/fix/ArabicDictation;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 46
    iput-boolean v2, v1, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z

    .line 47
    const-string v0, "ArabicDictation"

    const-string v3, "loaded (arabic sherpa, threads=2)"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    monitor-exit p0

    return v2

    .line 49
    :catch_0
    move-exception v0

    .line 50
    :try_start_2
    const-string v2, "ArabicDictation"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/ousha/voiceaccess/fix/ArabicDictation;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 52
    const/4 v0, 0x0

    iput-boolean v0, v1, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 53
    monitor-exit p0

    return v0

    .line 32
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public final declared-synchronized release()V
    .locals 4

    monitor-enter p0

    .line 117
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    invoke-virtual {v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    :cond_0
    goto :goto_0

    .line 116
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 120
    :catch_0
    move-exception v0

    .line 121
    :try_start_1
    const-string v1, "ArabicDictation"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "release failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 125
    monitor-exit p0

    return-void

    .line 116
    :goto_1
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public final declared-synchronized transcribe([S)Ljava/lang/String;
    .locals 10

    monitor-enter p0

    .line 58
    if-eqz p1, :cond_a

    :try_start_0
    array-length v0, p1

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->recognizer:Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;

    .line 62
    if-nez v0, :cond_1

    .line 63
    const-string p1, "ArabicDictation"

    const-string v0, "transcribe refused: recognizer not loaded"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    const-string p1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object p1

    .line 66
    :cond_1
    nop

    .line 68
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_1
    invoke-static {v0, v2, v1, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->createStream$default(Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;Ljava/lang/String;ILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/OnlineStream;

    move-result-object v2

    .line 69
    const/4 v1, 0x0

    move v3, v1

    .line 70
    :goto_0
    array-length v4, p1

    const/16 v5, 0x3e80

    if-ge v3, v4, :cond_4

    .line 71
    array-length v4, p1

    sub-int/2addr v4, v3

    const/16 v6, 0x1f40

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 72
    new-array v6, v4, [F

    .line 73
    move v7, v1

    :goto_1
    if-ge v7, v4, :cond_2

    .line 74
    add-int v8, v3, v7

    aget-short v8, p1, v8

    int-to-float v8, v8

    const/high16 v9, 0x47000000    # 32768.0f

    div-float/2addr v8, v9

    aput v8, v6, v7

    .line 73
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 76
    :cond_2
    invoke-virtual {v2, v6, v5}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    .line 77
    :goto_2
    invoke-virtual {v0, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 78
    invoke-virtual {v0, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    goto :goto_2

    .line 80
    :cond_3
    add-int/2addr v3, v4

    .line 81
    goto :goto_0

    .line 83
    :cond_4
    new-array p1, v5, [F

    invoke-virtual {v2, p1, v5}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    .line 84
    :goto_3
    invoke-virtual {v0, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 85
    invoke-virtual {v0, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    goto :goto_3

    .line 87
    :cond_5
    invoke-virtual {v0, v2}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->getResult(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;

    move-result-object p1

    invoke-virtual {p1}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizerResult;->getText()Ljava/lang/String;

    move-result-object p1

    .line 88
    if-nez p1, :cond_6

    const-string p1, ""

    goto :goto_4

    :cond_6
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/ArabicDictation;->stripDiacritics(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 93
    :goto_4
    if-eqz v2, :cond_7

    .line 95
    :try_start_2
    invoke-virtual {v2}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 97
    goto :goto_5

    .line 96
    :catch_0
    move-exception v0

    .line 88
    :cond_7
    :goto_5
    monitor-exit p0

    return-object p1

    .line 93
    :catchall_0
    move-exception p1

    goto :goto_7

    .line 89
    :catch_1
    move-exception p1

    .line 90
    :try_start_3
    const-string v0, "ArabicDictation"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "transcribe failed: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    const-string p1, ""
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 93
    if-eqz v2, :cond_8

    .line 95
    :try_start_4
    invoke-virtual {v2}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 97
    goto :goto_6

    .line 96
    :catch_2
    move-exception v0

    .line 91
    :cond_8
    :goto_6
    monitor-exit p0

    return-object p1

    .line 93
    :goto_7
    if-eqz v2, :cond_9

    .line 95
    :try_start_5
    invoke-virtual {v2}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 97
    goto :goto_8

    .line 96
    :catch_3
    move-exception v0

    .line 99
    :cond_9
    :goto_8
    :try_start_6
    throw p1

    .line 59
    :cond_a
    :goto_9
    const-string p1, ""
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    monitor-exit p0

    return-object p1

    .line 57
    :catchall_1
    move-exception p1

    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw p1
.end method
