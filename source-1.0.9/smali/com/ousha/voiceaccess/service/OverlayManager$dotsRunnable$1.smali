.class public final Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;
.super Ljava/lang/Object;
.source "OverlayManager.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/OverlayManager;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ousha/voiceaccess/service/OverlayManager;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    .line 254
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 256
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-static {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$getDotsOn$p(Lcom/ousha/voiceaccess/service/OverlayManager;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-static {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$getDotsStep$p(Lcom/ousha/voiceaccess/service/OverlayManager;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    rem-int/lit8 v1, v1, 0x4

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$setDotsStep$p(Lcom/ousha/voiceaccess/service/OverlayManager;I)V

    .line 258
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-static {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$getDotsView$p(Lcom/ousha/voiceaccess/service/OverlayManager;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "\u25cf"

    check-cast v1, Ljava/lang/CharSequence;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-static {v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$getDotsStep$p(Lcom/ousha/voiceaccess/service/OverlayManager;)I

    move-result v2

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->repeat(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u25cb"

    check-cast v2, Ljava/lang/CharSequence;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-static {v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$getDotsStep$p(Lcom/ousha/voiceaccess/service/OverlayManager;)I

    move-result v3

    rsub-int/lit8 v3, v3, 0x3

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->repeat(Ljava/lang/CharSequence;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    :goto_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-static {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$getMainHandler$p(Lcom/ousha/voiceaccess/service/OverlayManager;)Landroid/os/Handler;

    move-result-object v0

    check-cast p0, Ljava/lang/Runnable;

    const-wide/16 v1, 0x15e

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
