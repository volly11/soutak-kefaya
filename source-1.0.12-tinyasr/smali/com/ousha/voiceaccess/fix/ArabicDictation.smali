.class public final Lcom/ousha/voiceaccess/fix/ArabicDictation;
.super Ljava/lang/Object;
.source "ArabicDictation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ArabicDictation"


# instance fields
.field private final engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

.field private volatile isLoaded:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;-><init>()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    return-void
.end method


# virtual methods
.method public final isLoaded()Z
    .registers 2

    .line 31
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z

    return v0
.end method

.method public final declared-synchronized load(Landroid/content/Context;)Z
    .registers 5

    monitor-enter p0

    .line 35
    :try_start_1
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_45

    if-eqz v0, :cond_8

    .line 36
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 39
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->load(Landroid/content/Context;)Z

    move-result p1

    .line 40
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z

    .line 41
    if-eqz p1, :cond_1a

    .line 42
    const-string v0, "ArabicDictation"

    const-string v1, "loaded (tinyasr ar-EG, file mode)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_21

    .line 44
    :cond_1a
    const-string v0, "ArabicDictation"

    const-string v1, "load failed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_21} :catch_23
    .catchall {:try_start_8 .. :try_end_21} :catchall_45

    .line 46
    :goto_21
    monitor-exit p0

    return p1

    .line 47
    :catch_23
    move-exception p1

    .line 48
    :try_start_24
    const-string v0, "ArabicDictation"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z
    :try_end_43
    .catchall {:try_start_24 .. :try_end_43} :catchall_45

    .line 50
    monitor-exit p0

    return p1

    .line 34
    :catchall_45
    move-exception p1

    :try_start_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_45

    throw p1
.end method

.method public final declared-synchronized release()V
    .registers 5

    monitor-enter p0

    .line 73
    :try_start_1
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_9
    .catchall {:try_start_1 .. :try_end_6} :catchall_7

    .line 76
    goto :goto_26

    .line 72
    :catchall_7
    move-exception v0

    goto :goto_2b

    .line 74
    :catch_9
    move-exception v0

    .line 75
    :try_start_a
    const-string v1, "ArabicDictation"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "release failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :goto_26
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z
    :try_end_29
    .catchall {:try_start_a .. :try_end_29} :catchall_7

    .line 78
    monitor-exit p0

    return-void

    .line 72
    :goto_2b
    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_7

    throw v0
.end method

.method public final declared-synchronized transcribe([S)Ljava/lang/String;
    .registers 5

    monitor-enter p0

    .line 55
    if-eqz p1, :cond_48

    :try_start_3
    array-length v0, p1

    if-nez v0, :cond_7

    goto :goto_48

    .line 58
    :cond_7
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->isLoaded:Z

    if-nez v0, :cond_16

    .line 59
    const-string p1, "ArabicDictation"

    const-string v0, "transcribe refused: engine not loaded"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    const-string p1, ""
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_4c

    monitor-exit p0

    return-object p1

    .line 63
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/ArabicDictation;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->transcribeOnce([S)Ljava/lang/String;

    move-result-object p1

    .line 64
    if-nez p1, :cond_21

    const-string p1, ""

    goto :goto_25

    :cond_21
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_25} :catch_27
    .catchall {:try_start_16 .. :try_end_25} :catchall_4c

    :goto_25
    monitor-exit p0

    return-object p1

    .line 65
    :catch_27
    move-exception p1

    .line 66
    :try_start_28
    const-string v0, "ArabicDictation"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "transcribe failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    const-string p1, ""
    :try_end_46
    .catchall {:try_start_28 .. :try_end_46} :catchall_4c

    monitor-exit p0

    return-object p1

    .line 56
    :cond_48
    :goto_48
    :try_start_48
    const-string p1, ""
    :try_end_4a
    .catchall {:try_start_48 .. :try_end_4a} :catchall_4c

    monitor-exit p0

    return-object p1

    .line 54
    :catchall_4c
    move-exception p1

    :try_start_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw p1
.end method
