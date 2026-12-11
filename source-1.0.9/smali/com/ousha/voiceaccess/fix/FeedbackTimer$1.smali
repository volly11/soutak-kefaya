.class Lcom/ousha/voiceaccess/fix/FeedbackTimer$1;
.super Ljava/lang/Object;
.source "FeedbackTimer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/fix/FeedbackTimer;->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$manager:Lcom/ousha/voiceaccess/service/OverlayManager;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/FeedbackTimer$1;->val$manager:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 44
    invoke-static {}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->-$$Nest$sfgetPENDING()Ljava/util/WeakHashMap;

    move-result-object v0

    monitor-enter v0

    .line 45
    :try_start_0
    invoke-static {}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->-$$Nest$sfgetPENDING()Ljava/util/WeakHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/fix/FeedbackTimer$1;->val$manager:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-virtual {v1, v2}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    const-string v0, "SoutakFix"

    const-string v1, "feedback banner: hide timer fired"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/FeedbackTimer$1;->val$manager:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFeedbackBar()V

    .line 49
    return-void

    .line 46
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
