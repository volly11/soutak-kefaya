.class public final Lcom/ousha/voiceaccess/fix/TaughtCache;
.super Ljava/lang/Object;
.source "TaughtCache.java"


# static fields
.field private static volatile rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static invalidate()V
    .locals 1

    .line 29
    const/4 v0, 0x0

    sput-object v0, Lcom/ousha/voiceaccess/fix/TaughtCache;->rows:Ljava/util/List;

    .line 30
    return-void
.end method

.method public static rows(Lcom/ousha/voiceaccess/data/TaughtStore;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/data/TaughtStore;",
            ")",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
            ">;"
        }
    .end annotation

    .line 16
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtCache;->rows:Ljava/util/List;

    .line 17
    if-eqz v0, :cond_0

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    .line 18
    :cond_0
    const-class v0, Lcom/ousha/voiceaccess/fix/TaughtCache;

    monitor-enter v0

    .line 19
    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtCache;->rows:Ljava/util/List;

    .line 20
    if-nez v1, :cond_1

    .line 21
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->queryRows()Ljava/util/List;

    move-result-object v1

    .line 22
    sput-object v1, Lcom/ousha/voiceaccess/fix/TaughtCache;->rows:Ljava/util/List;

    .line 24
    :cond_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object p0

    .line 25
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
