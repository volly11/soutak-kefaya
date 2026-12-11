.class Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;
.super Ljava/lang/Object;
.source "SoutakFixUi.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$refresher:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;->val$handler:Landroid/os/Handler;

    iput-object p2, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;->val$refresher:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 3

    .line 155
    iget-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;->val$refresher:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 156
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 158
    iget-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$2;->val$refresher:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 159
    return-void
.end method
