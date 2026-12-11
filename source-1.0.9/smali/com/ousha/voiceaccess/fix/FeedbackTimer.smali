.class public final Lcom/ousha/voiceaccess/fix/FeedbackTimer;
.super Ljava/lang/Object;
.source "FeedbackTimer.java"


# static fields
.field private static final HIDE_DELAY_MS:J = 0x1770L

.field private static final MAIN:Landroid/os/Handler;

.field private static final PENDING:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lcom/ousha/voiceaccess/service/OverlayManager;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "SoutakFix"


# direct methods
.method static bridge synthetic -$$Nest$sfgetPENDING()Ljava/util/WeakHashMap;
    .locals 1

    sget-object v0, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->MAIN:Landroid/os/Handler;

    .line 23
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method public static hideNow(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 3

    .line 58
    if-nez p0, :cond_0

    .line 59
    return-void

    .line 61
    :cond_0
    sget-object v0, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 62
    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 63
    if-eqz v1, :cond_1

    .line 64
    sget-object v2, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->MAIN:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 66
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    const-string v0, "SoutakFix"

    const-string v1, "feedback banner: hide on listening stop"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFeedbackBar()V

    .line 73
    return-void

    .line 66
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 4

    .line 31
    if-nez p0, :cond_0

    .line 32
    return-void

    .line 36
    :cond_0
    sget-object v0, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 38
    if-eqz v1, :cond_1

    .line 39
    sget-object v2, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->MAIN:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 41
    :cond_1
    new-instance v1, Lcom/ousha/voiceaccess/fix/FeedbackTimer$1;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer$1;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    .line 51
    sget-object v2, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->PENDING:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object p0, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->MAIN:Landroid/os/Handler;

    const-wide/16 v2, 0x1770

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 53
    monitor-exit v0

    .line 54
    return-void

    .line 53
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
