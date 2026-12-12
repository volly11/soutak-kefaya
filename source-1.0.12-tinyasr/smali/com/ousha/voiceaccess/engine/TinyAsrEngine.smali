.class public Lcom/ousha/voiceaccess/engine/TinyAsrEngine;
.super Ljava/lang/Object;
.source "TinyAsrEngine.java"


# static fields
.field public static final LANG_FALLBACK:Ljava/lang/String; = "ar"

.field public static final LANG_PRIMARY:Ljava/lang/String; = "ar-EG"

.field public static final MODEL_ASSET:Ljava/lang/String; = "tinyasr/ar.tzf"

.field static final MODEL_SHA256:Ljava/lang/String; = "9d7104277ee5cb5e6e2b66ad135ea1eea841ea43b1eb4108227e1ad47bcfaf41"

.field public static final SAMPLE_RATE:I = 0x3e80

.field private static final TAG:Ljava/lang/String; = "TinyAsrEngine"

.field public static final VAD_ASSET:Ljava/lang/String; = "tinyasr/silero_vad.onnx"

.field static final VAD_SHA256:Ljava/lang/String; = "f6f4407b41e05e277e7f5cfd9b9ae957b1dfe763c6076a934734c0b448e09b31"


# instance fields
.field private appContext:Landroid/content/Context;

.field private final committed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile isLoaded:Z

.field private volatile isStreaming:Z

.field private volatile loadTimeMs:J

.field private modelsHandle:J

.field private final partial:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sessionHandle:J


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z

    .line 76
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->loadTimeMs:J

    .line 77
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isStreaming:Z

    .line 80
    iput-wide v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    .line 81
    iput-wide v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    return-void
.end method

.method private static appendWords(Lorg/json/JSONArray;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 316
    if-nez p0, :cond_3

    return-void

    .line 317
    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 318
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 319
    if-nez v1, :cond_11

    goto :goto_22

    .line 320
    :cond_11
    const-string v2, "text"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 321
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_22

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 317
    :cond_22
    :goto_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 323
    :cond_25
    return-void
.end method

.method private applyEvents(Ljava/lang/String;)V
    .registers 7

    .line 285
    if-eqz p1, :cond_9f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_9f

    .line 287
    :cond_a
    :try_start_a
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 288
    const/4 p1, 0x0

    :goto_10
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_80

    .line 289
    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 290
    if-nez v1, :cond_1d

    goto :goto_7d

    .line 291
    :cond_1d
    const-string v2, "type"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 292
    const-string v3, "commit"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2b} :catch_81

    const-string v4, "words"

    if-eqz v3, :cond_3e

    .line 293
    :try_start_2f
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appendWords(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 294
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    goto :goto_7d

    .line 295
    :cond_3e
    const-string v3, "partial"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_62

    .line 297
    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 298
    const-string v2, "open"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    iget-object v3, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-static {v2, v3}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appendWords(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 299
    const-string v2, "tail"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appendWords(Lorg/json/JSONArray;Ljava/util/List;)V

    goto :goto_7d

    .line 300
    :cond_62
    const-string v3, "replace"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 303
    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 304
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appendWords(Lorg/json/JSONArray;Ljava/util/List;)V

    .line 305
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_7d} :catch_81

    .line 288
    :cond_7d
    :goto_7d
    add-int/lit8 p1, p1, 0x1

    goto :goto_10

    .line 312
    :cond_80
    goto :goto_9e

    .line 310
    :catch_81
    move-exception p1

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "applyEvents: bad event JSON: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TinyAsrEngine"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :goto_9e
    return-void

    .line 285
    :cond_9f
    :goto_9f
    return-void
.end method

.method private static readAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 329
    nop

    .line 331
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_27

    .line 332
    :try_start_5
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 333
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 335
    :goto_e
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_19

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 336
    :cond_19
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_25

    .line 338
    if-eqz p0, :cond_24

    .line 340
    :try_start_1f
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_23

    .line 342
    goto :goto_24

    .line 341
    :catch_23
    move-exception p0

    .line 336
    :cond_24
    :goto_24
    return-object p1

    .line 338
    :catchall_25
    move-exception p1

    goto :goto_29

    :catchall_27
    move-exception p1

    const/4 p0, 0x0

    :goto_29
    if-eqz p0, :cond_30

    .line 340
    :try_start_2b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2e} :catch_2f

    .line 342
    goto :goto_30

    .line 341
    :catch_2f
    move-exception p0

    .line 344
    :cond_30
    :goto_30
    throw p1
.end method

.method static sha256Hex([B)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 349
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 351
    array-length v1, p0

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_30

    aget-byte v3, p0, v2

    .line 352
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 354
    :cond_30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public declared-synchronized feed([SI)V
    .registers 7

    monitor-enter p0

    .line 182
    :try_start_1
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_40

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_b

    monitor-exit p0

    return-void

    .line 183
    :cond_b
    if-eqz p1, :cond_3e

    if-gtz p2, :cond_10

    goto :goto_3e

    .line 184
    :cond_10
    :try_start_10
    array-length v0, p1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_40

    .line 186
    :try_start_15
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    invoke-static {v0, v1, p1, p2}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativePush(J[SI)Ljava/lang/String;

    move-result-object p1

    .line 187
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->applyEvents(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1e} :catch_1f
    .catchall {:try_start_15 .. :try_end_1e} :catchall_40

    .line 190
    goto :goto_3c

    .line 188
    :catch_1f
    move-exception p1

    .line 189
    :try_start_20
    const-string p2, "TinyAsrEngine"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "feed failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_20 .. :try_end_3c} :catchall_40

    .line 191
    :goto_3c
    monitor-exit p0

    return-void

    .line 183
    :cond_3e
    :goto_3e
    monitor-exit p0

    return-void

    .line 181
    :catchall_40
    move-exception p1

    :try_start_41
    monitor-exit p0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw p1
.end method

.method public getLoadTimeMs()J
    .registers 3

    .line 93
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->loadTimeMs:J

    return-wide v0
.end method

.method public isLoaded()Z
    .registers 2

    .line 89
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z

    return v0
.end method

.method public isStreaming()Z
    .registers 2

    .line 97
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isStreaming:Z

    return v0
.end method

.method public declared-synchronized load(Landroid/content/Context;)Z
    .registers 11

    monitor-enter p0

    .line 107
    :try_start_1
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_da

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    monitor-exit p0

    return v1

    .line 108
    :cond_8
    const/4 v0, 0x0

    if-nez p1, :cond_d

    monitor-exit p0

    return v0

    .line 109
    :cond_d
    :try_start_d
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appContext:Landroid/content/Context;

    .line 110
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_da

    .line 112
    const-wide/16 v4, 0x0

    :try_start_19
    iget-object p1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v6, "tinyasr/ar.tzf"

    invoke-static {p1, v6}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->readAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)[B

    move-result-object p1

    .line 113
    iget-object v6, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "tinyasr/silero_vad.onnx"

    invoke-static {v6, v7}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->readAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)[B

    move-result-object v6

    .line 114
    if-eqz p1, :cond_ae

    if-nez v6, :cond_36

    goto :goto_ae

    .line 118
    :cond_36
    invoke-static {p1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v7

    const-string v8, "9d7104277ee5cb5e6e2b66ad135ea1eea841ea43b1eb4108227e1ad47bcfaf41"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4b

    .line 119
    const-string p1, "TinyAsrEngine"

    const-string v1, "load failed: ar.tzf hash mismatch"

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_49} :catch_b7
    .catchall {:try_start_19 .. :try_end_49} :catchall_da

    .line 120
    monitor-exit p0

    return v0

    .line 122
    :cond_4b
    :try_start_4b
    invoke-static {v6}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sha256Hex([B)Ljava/lang/String;

    move-result-object v7

    const-string v8, "f6f4407b41e05e277e7f5cfd9b9ae957b1dfe763c6076a934734c0b448e09b31"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_60

    .line 123
    const-string p1, "TinyAsrEngine"

    const-string v1, "load failed: silero_vad.onnx hash mismatch"

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_5e} :catch_b7
    .catchall {:try_start_4b .. :try_end_5e} :catchall_da

    .line 124
    monitor-exit p0

    return v0

    .line 126
    :cond_60
    :try_start_60
    invoke-static {p1, v6}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeLoad([B[B)J

    move-result-wide v6

    .line 128
    nop

    .line 129
    nop

    .line 130
    cmp-long p1, v6, v4

    if-nez p1, :cond_73

    .line 131
    const-string p1, "TinyAsrEngine"

    const-string v1, "load failed: native tinyasr_load returned 0"

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_71} :catch_b7
    .catchall {:try_start_60 .. :try_end_71} :catchall_da

    .line 132
    monitor-exit p0

    return v0

    .line 134
    :cond_73
    :try_start_73
    iput-wide v6, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    .line 135
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v2

    iput-wide v6, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->loadTimeMs:J

    .line 136
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z

    .line 137
    const-string p1, "TinyAsrEngine"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loaded in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v6, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->loadTimeMs:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms (tinyasr v"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 138
    invoke-static {}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeVersion()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", ar-EG primary)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 137
    invoke-static {p1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_ac} :catch_b7
    .catchall {:try_start_73 .. :try_end_ac} :catchall_da

    .line 139
    monitor-exit p0

    return v1

    .line 115
    :cond_ae
    :goto_ae
    :try_start_ae
    const-string p1, "TinyAsrEngine"

    const-string v1, "load failed: model asset missing"

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_b5} :catch_b7
    .catchall {:try_start_ae .. :try_end_b5} :catchall_da

    .line 116
    monitor-exit p0

    return v0

    .line 140
    :catch_b7
    move-exception p1

    .line 141
    :try_start_b8
    const-string v1, "TinyAsrEngine"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "load failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iput-wide v4, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    .line 143
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z
    :try_end_d8
    .catchall {:try_start_b8 .. :try_end_d8} :catchall_da

    .line 144
    monitor-exit p0

    return v0

    .line 106
    :catchall_da
    move-exception p1

    :try_start_db
    monitor-exit p0
    :try_end_dc
    .catchall {:try_start_db .. :try_end_dc} :catchall_da

    throw p1
.end method

.method public declared-synchronized pollText()Ljava/lang/String;
    .registers 6

    monitor-enter p0

    .line 200
    :try_start_1
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_d

    const-string v0, ""
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_58

    monitor-exit p0

    return-object v0

    .line 201
    :cond_d
    :try_start_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 202
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0x20

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 203
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2f

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 204
    :cond_2f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    goto :goto_18

    .line 206
    :cond_33
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_39
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 207
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_4e

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 208
    :cond_4e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    goto :goto_39

    .line 210
    :cond_52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_56
    .catchall {:try_start_d .. :try_end_56} :catchall_58

    monitor-exit p0

    return-object v0

    .line 199
    :catchall_58
    move-exception v0

    :try_start_59
    monitor-exit p0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    throw v0
.end method

.method public declared-synchronized release()V
    .registers 7

    monitor-enter p0

    .line 235
    :try_start_1
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V

    .line 236
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_3c

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_37

    .line 238
    :try_start_c
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeFreeModels(J)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_11} :catch_16
    .catchall {:try_start_c .. :try_end_11} :catchall_14

    .line 242
    :goto_11
    :try_start_11
    iput-wide v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_3c

    .line 243
    goto :goto_37

    .line 242
    :catchall_14
    move-exception v0

    goto :goto_34

    .line 239
    :catch_16
    move-exception v0

    .line 240
    :try_start_17
    const-string v1, "TinyAsrEngine"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "release failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catchall {:try_start_17 .. :try_end_33} :catchall_14

    goto :goto_11

    .line 242
    :goto_34
    :try_start_34
    iput-wide v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    .line 243
    throw v0

    .line 245
    :cond_37
    :goto_37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z
    :try_end_3a
    .catchall {:try_start_34 .. :try_end_3a} :catchall_3c

    .line 246
    monitor-exit p0

    return-void

    .line 234
    :catchall_3c
    move-exception v0

    :try_start_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw v0
.end method

.method public declared-synchronized startStream()Z
    .registers 9

    monitor-enter p0

    .line 153
    :try_start_1
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_60

    iget-wide v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_f

    goto :goto_60

    .line 154
    :cond_f
    iget-wide v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_62

    cmp-long v0, v2, v4

    const/4 v2, 0x1

    if-eqz v0, :cond_18

    monitor-exit p0

    return v2

    .line 156
    :cond_18
    :try_start_18
    iget-wide v6, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    const-string v0, "ar-EG"

    invoke-static {v6, v7, v0}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeNewSession(JLjava/lang/String;)J

    move-result-wide v6

    .line 157
    cmp-long v0, v6, v4

    if-nez v0, :cond_2d

    .line 158
    const-string v0, "TinyAsrEngine"

    const-string v2, "startStream failed: native session is 0"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_2b} :catch_3d
    .catchall {:try_start_18 .. :try_end_2b} :catchall_62

    .line 159
    monitor-exit p0

    return v1

    .line 161
    :cond_2d
    :try_start_2d
    iput-wide v6, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    .line 162
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 163
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 164
    iput-boolean v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isStreaming:Z
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_3b} :catch_3d
    .catchall {:try_start_2d .. :try_end_3b} :catchall_62

    .line 165
    monitor-exit p0

    return v2

    .line 166
    :catch_3d
    move-exception v0

    .line 167
    :try_start_3e
    const-string v2, "TinyAsrEngine"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "startStream failed: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iput-wide v4, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    .line 169
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isStreaming:Z
    :try_end_5e
    .catchall {:try_start_3e .. :try_end_5e} :catchall_62

    .line 170
    monitor-exit p0

    return v1

    .line 153
    :cond_60
    :goto_60
    monitor-exit p0

    return v1

    .line 152
    :catchall_62
    move-exception v0

    :try_start_63
    monitor-exit p0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_62

    throw v0
.end method

.method public declared-synchronized stopStream()V
    .registers 7

    monitor-enter p0

    .line 215
    :try_start_1
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5c

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_4d

    .line 217
    :try_start_9
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeFinish(J)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->applyEvents(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_12} :catch_1e
    .catchall {:try_start_9 .. :try_end_12} :catchall_1c

    .line 222
    :try_start_12
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeFreeSession(J)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_17} :catch_18
    .catchall {:try_start_12 .. :try_end_17} :catchall_5c

    .line 224
    goto :goto_19

    .line 223
    :catch_18
    move-exception v0

    .line 225
    :goto_19
    :try_start_19
    iput-wide v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J
    :try_end_1b
    .catchall {:try_start_19 .. :try_end_1b} :catchall_5c

    .line 226
    goto :goto_4d

    .line 221
    :catchall_1c
    move-exception v0

    goto :goto_43

    .line 218
    :catch_1e
    move-exception v0

    .line 219
    :try_start_1f
    const-string v1, "TinyAsrEngine"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "stopStream finish failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3b
    .catchall {:try_start_1f .. :try_end_3b} :catchall_1c

    .line 222
    :try_start_3b
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeFreeSession(J)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_40} :catch_41
    .catchall {:try_start_3b .. :try_end_40} :catchall_5c

    .line 224
    goto :goto_19

    .line 223
    :catch_41
    move-exception v0

    goto :goto_19

    .line 222
    :goto_43
    :try_start_43
    iget-wide v4, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    invoke-static {v4, v5}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeFreeSession(J)V
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_48} :catch_49
    .catchall {:try_start_43 .. :try_end_48} :catchall_5c

    .line 224
    goto :goto_4a

    .line 223
    :catch_49
    move-exception v1

    .line 225
    :goto_4a
    :try_start_4a
    iput-wide v2, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->sessionHandle:J

    .line 226
    throw v0

    .line 228
    :cond_4d
    :goto_4d
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->committed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 229
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->partial:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 230
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isStreaming:Z
    :try_end_5a
    .catchall {:try_start_4a .. :try_end_5a} :catchall_5c

    .line 231
    monitor-exit p0

    return-void

    .line 214
    :catchall_5c
    move-exception v0

    :try_start_5d
    monitor-exit p0
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    throw v0
.end method

.method public declared-synchronized transcribeOnce([S)Ljava/lang/String;
    .registers 3

    monitor-enter p0

    .line 255
    :try_start_1
    const-string v0, "ar-EG"

    invoke-virtual {p0, p1, v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->transcribeOnceLang([SLjava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object p1

    .line 255
    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized transcribeOnceLang([SLjava/lang/String;)Ljava/lang/String;
    .registers 7

    monitor-enter p0

    .line 263
    if-eqz p1, :cond_5b

    :try_start_3
    array-length v0, p1

    if-nez v0, :cond_7

    goto :goto_5b

    .line 264
    :cond_7
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded:Z

    if-nez v0, :cond_1d

    .line 265
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->appContext:Landroid/content/Context;

    .line 266
    if-nez v0, :cond_13

    const-string p1, ""
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_5f

    monitor-exit p0

    return-object p1

    .line 267
    :cond_13
    :try_start_13
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->load(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string p1, ""
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_5f

    monitor-exit p0

    return-object p1

    .line 269
    :cond_1d
    :try_start_1d
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_29

    const-string p1, ""
    :try_end_27
    .catchall {:try_start_1d .. :try_end_27} :catchall_5f

    monitor-exit p0

    return-object p1

    .line 271
    :cond_29
    :try_start_29
    iget-wide v0, p0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->modelsHandle:J

    array-length v2, p1

    .line 273
    if-nez p2, :cond_30

    const-string p2, "ar-EG"

    .line 271
    :cond_30
    invoke-static {v0, v1, p1, v2, p2}, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->nativeTranscribeFile(J[SILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 274
    if-nez p1, :cond_38

    const-string p1, ""
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_38} :catch_3a
    .catchall {:try_start_29 .. :try_end_38} :catchall_5f

    :cond_38
    monitor-exit p0

    return-object p1

    .line 275
    :catch_3a
    move-exception p1

    .line 276
    :try_start_3b
    const-string p2, "TinyAsrEngine"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "transcribeOnce failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    const-string p1, ""
    :try_end_59
    .catchall {:try_start_3b .. :try_end_59} :catchall_5f

    monitor-exit p0

    return-object p1

    .line 263
    :cond_5b
    :goto_5b
    :try_start_5b
    const-string p1, ""
    :try_end_5d
    .catchall {:try_start_5b .. :try_end_5d} :catchall_5f

    monitor-exit p0

    return-object p1

    .line 262
    :catchall_5f
    move-exception p1

    :try_start_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_5f

    throw p1
.end method
