.class public final Lcom/ousha/voiceaccess/fix/MatchWorker;
.super Ljava/lang/Object;
.source "MatchWorker.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field public static volatile capKind:Ljava/lang/String;

.field public static volatile capScore:D

.field public static volatile capTail:D

.field private static doneKind:Ljava/lang/String;

.field private static doneNorm:Ljava/lang/String;

.field private static doneResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

.field private static doneScore:D

.field private static doneTail:D

.field public static volatile lastMatchMs:J

.field public static volatile lastResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

.field private static lastSubmittedNorm:Ljava/lang/String;

.field private static matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

.field private static pendingNorm:Ljava/lang/String;

.field private static thread:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$smloop()V
    .locals 0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/MatchWorker;->loop()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ensureThreadLocked()V
    .locals 3

    .line 65
    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 66
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ousha/voiceaccess/fix/MatchWorker$1;

    invoke-direct {v1}, Lcom/ousha/voiceaccess/fix/MatchWorker$1;-><init>()V

    const-string v2, "soutak-match"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    sput-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->thread:Ljava/lang/Thread;

    .line 69
    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->thread:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 70
    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 71
    return-void
.end method

.method private static loop()V
    .locals 13

    .line 77
    nop

    :goto_0
    sget-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 78
    :goto_1
    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/MatchWorker;->pendingNorm:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-nez v1, :cond_0

    .line 79
    :try_start_1
    sget-object v1, Lcom/ousha/voiceaccess/fix/MatchWorker;->LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_2
    monitor-exit v0

    return-void

    .line 81
    :cond_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/MatchWorker;->pendingNorm:Ljava/lang/String;

    .line 82
    const/4 v2, 0x0

    sput-object v2, Lcom/ousha/voiceaccess/fix/MatchWorker;->pendingNorm:Ljava/lang/String;

    .line 83
    sget-object v3, Lcom/ousha/voiceaccess/fix/MatchWorker;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    .line 84
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 86
    nop

    .line 87
    nop

    .line 88
    nop

    .line 90
    const-wide/16 v6, 0x0

    :try_start_3
    invoke-virtual {v3, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 91
    :try_start_4
    sget-object v2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 92
    sget-wide v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 93
    :try_start_5
    sget-wide v6, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 95
    goto :goto_4

    .line 94
    :catchall_0
    move-exception v3

    move-object v12, v2

    move-object v2, v0

    move-object v0, v12

    goto :goto_3

    :catchall_1
    move-exception v3

    move-object v8, v2

    move-object v2, v0

    move-object v0, v8

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v0, v2

    :goto_2
    move-wide v8, v6

    :goto_3
    move-object v12, v2

    move-object v2, v0

    move-object v0, v12

    .line 96
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sub-long/2addr v10, v4

    sput-wide v10, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastMatchMs:J

    .line 97
    sget-object v3, Lcom/ousha/voiceaccess/fix/MatchWorker;->LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 100
    :try_start_6
    sget-object v4, Lcom/ousha/voiceaccess/fix/MatchWorker;->pendingNorm:Ljava/lang/String;

    if-nez v4, :cond_1

    sget-object v4, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastSubmittedNorm:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 101
    sput-object v1, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneNorm:Ljava/lang/String;

    .line 102
    sput-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 103
    sput-object v2, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneKind:Ljava/lang/String;

    .line 104
    sput-wide v8, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneScore:D

    .line 105
    sput-wide v6, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneTail:D

    .line 107
    :cond_1
    monitor-exit v3

    .line 108
    goto :goto_0

    .line 107
    :catchall_3
    move-exception v0

    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    throw v0

    .line 84
    :catchall_4
    move-exception v1

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_6

    :goto_5
    throw v1

    :goto_6
    goto :goto_5
.end method

.method public static pollOrSubmit(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 3

    .line 38
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/MatchWorker;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 40
    :try_start_0
    sget-object v2, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneNorm:Ljava/lang/String;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneNorm:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 41
    sget-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneKind:Ljava/lang/String;

    sput-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->capKind:Ljava/lang/String;

    .line 42
    sget-wide p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneScore:D

    sput-wide p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->capScore:D

    .line 43
    sget-wide p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneTail:D

    sput-wide p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->capTail:D

    .line 44
    sget-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneKind:Ljava/lang/String;

    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 45
    sget-wide p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneScore:D

    sput-wide p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 46
    sget-wide p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneTail:D

    sput-wide p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 47
    sget-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 48
    sput-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 49
    sput-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneNorm:Ljava/lang/String;

    .line 50
    sput-object v0, Lcom/ousha/voiceaccess/fix/MatchWorker;->doneResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 51
    monitor-exit v1

    return-object p0

    .line 53
    :cond_1
    sput-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    .line 54
    sget-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastSubmittedNorm:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 55
    sput-object p1, Lcom/ousha/voiceaccess/fix/MatchWorker;->lastSubmittedNorm:Ljava/lang/String;

    .line 56
    sput-object p1, Lcom/ousha/voiceaccess/fix/MatchWorker;->pendingNorm:Ljava/lang/String;

    .line 57
    invoke-static {}, Lcom/ousha/voiceaccess/fix/MatchWorker;->ensureThreadLocked()V

    .line 58
    sget-object p0, Lcom/ousha/voiceaccess/fix/MatchWorker;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 60
    :cond_2
    monitor-exit v1

    return-object v0

    .line 61
    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 38
    :cond_3
    :goto_0
    return-object v0
.end method
