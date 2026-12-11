.class Lcom/ousha/voiceaccess/fix/SoutakFixUi$5;
.super Ljava/lang/Object;
.source "SoutakFixUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 226
    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 228
    iget-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$5;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->startListening(Landroid/app/Activity;)Z

    .line 229
    iget-object p1, p0, Lcom/ousha/voiceaccess/fix/SoutakFixUi$5;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/SoutakFixUi;->attach(Landroid/app/Activity;)V

    .line 230
    return-void
.end method
