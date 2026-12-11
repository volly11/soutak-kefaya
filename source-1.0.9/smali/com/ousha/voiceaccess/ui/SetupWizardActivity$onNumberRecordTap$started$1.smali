.class final Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onNumberRecordTap$started$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SetupWizardActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->onNumberRecordTap(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onNumberRecordTap$started$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;
    .locals 3

    .line 477
    new-instance v0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onNumberRecordTap$started$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 478
    invoke-static {v0, p0, v1, v2}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->start$default(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;IILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 476
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onNumberRecordTap$started$1;->invoke()Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    move-result-object p0

    return-object p0
.end method
