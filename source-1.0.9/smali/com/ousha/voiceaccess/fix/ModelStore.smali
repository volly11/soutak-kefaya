.class public final Lcom/ousha/voiceaccess/fix/ModelStore;
.super Ljava/lang/Object;
.source "ModelStore.java"


# static fields
.field static final MODEL_ASSET:Ljava/lang/String; = "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

.field static final MODEL_SHA256:Ljava/lang/String; = "31755836528da336a6192121cd7bc82cb41752dddb65566fd000b89c8686da6b"

.field static final MODEL_SIZE:J = 0x4556570L

.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field static final TOKENS_ASSET:Ljava/lang/String; = "ousha_sherpa/tokens.txt"

.field static final TOKENS_SHA256:Ljava/lang/String; = "ed1cf15923b96a8c6fb4b2e03791d1ec2e5d09aa2dac99086e1b3175986a581f"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static extract(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Z
    .locals 4

    .line 72
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 75
    const/high16 v2, 0x40000

    :try_start_2
    new-array v2, v2, [B

    .line 77
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {p1, v2, v1, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 79
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 80
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_1

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 85
    :cond_1
    nop

    .line 86
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 87
    :cond_2
    invoke-virtual {v0, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    return p0

    .line 73
    :catchall_0
    move-exception p2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 80
    :catch_0
    move-exception p0

    .line 83
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 84
    return v1
.end method

.method public static prepare(Landroid/content/Context;)[Ljava/lang/String;
    .locals 9

    .line 45
    const-string v0, "ed1cf15923b96a8c6fb4b2e03791d1ec2e5d09aa2dac99086e1b3175986a581f"

    const-string v1, "31755836528da336a6192121cd7bc82cb41752dddb65566fd000b89c8686da6b"

    const-string v2, "SoutakFix"

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "ousha_model_v1"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 46
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-nez v5, :cond_0

    return-object v3

    .line 47
    :cond_0
    new-instance v5, Ljava/io/File;

    const-string v6, "zipformer_p_arabic_v3.1.int8.onnx"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 48
    new-instance v6, Ljava/io/File;

    const-string v7, "tokens.txt"

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 49
    const-wide/32 v7, 0x4556570

    invoke-static {v5, v7, v8, v1}, Lcom/ousha/voiceaccess/fix/ModelStore;->verified(Ljava/io/File;JLjava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 50
    const-string v4, "ousha_sherpa/zipformer_p_arabic_v3.1.int8.onnx"

    invoke-static {p0, v4, v5}, Lcom/ousha/voiceaccess/fix/ModelStore;->extract(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 51
    invoke-static {v5, v7, v8, v1}, Lcom/ousha/voiceaccess/fix/ModelStore;->verified(Ljava/io/File;JLjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 55
    :cond_1
    const-string v1, "model extracted to persistent storage"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 52
    :cond_2
    :goto_0
    const-string p0, "model extract/verify failed, asset fallback"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    return-object v3

    .line 57
    :cond_3
    :goto_1
    const-wide/16 v7, -0x1

    invoke-static {v6, v7, v8, v0}, Lcom/ousha/voiceaccess/fix/ModelStore;->verified(Ljava/io/File;JLjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 58
    const-string v1, "ousha_sherpa/tokens.txt"

    invoke-static {p0, v1, v6}, Lcom/ousha/voiceaccess/fix/ModelStore;->extract(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 59
    invoke-static {v6, v7, v8, v0}, Lcom/ousha/voiceaccess/fix/ModelStore;->verified(Ljava/io/File;JLjava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 60
    :cond_4
    const-string p0, "tokens extract/verify failed, asset fallback"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    return-object v3

    .line 64
    :cond_5
    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p0, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 65
    :catch_0
    move-exception p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ModelStore.prepare failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    return-object v3
.end method

.method static verified(Ljava/io/File;JLjava/lang/String;)Z
    .locals 4

    .line 92
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 93
    :cond_0
    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-lez v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long p1, v1, p1

    if-eqz p1, :cond_1

    return v0

    .line 94
    :cond_1
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 95
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    const/high16 p0, 0x40000

    :try_start_1
    new-array p0, p0, [B

    .line 98
    :goto_0
    invoke-virtual {p2, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p1, p0, v0, v1}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 99
    :cond_2
    :try_start_2
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 100
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 101
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length p2, p1

    move v1, v0

    :goto_1
    if-ge v1, p2, :cond_3

    aget-byte v2, p1, v1

    const-string v3, "%02x"

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 102
    :cond_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return p0

    .line 95
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 103
    :catch_0
    move-exception p0

    .line 104
    return v0
.end method
