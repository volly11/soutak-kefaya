.class Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;
.super Ljava/lang/Object;
.source "SoutakFixUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$status:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 148
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$status:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$status:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->-$$Nest$smstatusText(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$1;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 151
    return-void
.end method
