.class public final Lcom/ousha/voiceaccess/engine/TinyAsrJni;
.super Ljava/lang/Object;
.source "TinyAsrJni.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TinyAsrJni"

.field private static volatile loaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 13
    const/4 v0, 0x0

    sput-boolean v0, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->loaded:Z

    .line 17
    :try_start_3
    const-string v1, "tinyasr"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 18
    const/4 v1, 0x1

    sput-boolean v1, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->loaded:Z
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_c

    .line 22
    goto :goto_2b

    .line 19
    :catchall_c
    move-exception v1

    .line 20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadLibrary(tinyasr) failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TinyAsrJni"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    sput-boolean v0, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->loaded:Z

    .line 23
    :goto_2b
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method public static isLoaded()Z
    .registers 1

    .line 29
    sget-boolean v0, Lcom/ousha/voiceaccess/engine/TinyAsrJni;->loaded:Z

    return v0
.end method

.method public static native nativeFinish(J)Ljava/lang/String;
.end method

.method public static native nativeFreeModels(J)V
.end method

.method public static native nativeFreeSession(J)V
.end method

.method public static native nativeLoad([B[B)J
.end method

.method public static native nativeNewSession(JLjava/lang/String;)J
.end method

.method public static native nativePush(J[SI)Ljava/lang/String;
.end method

.method public static native nativeTranscribeFile(J[SILjava/lang/String;)Ljava/lang/String;
.end method

.method public static native nativeVersion()I
.end method
