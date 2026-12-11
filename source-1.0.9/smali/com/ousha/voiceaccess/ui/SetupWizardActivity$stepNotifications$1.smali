.class final Lcom/ousha/voiceaccess/ui/SetupWizardActivity$stepNotifications$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SetupWizardActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->stepNotifications(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$stepNotifications$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 260
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$stepNotifications$1;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 3

    .line 261
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$stepNotifications$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    aput-object v2, v0, v1

    const/16 v1, 0x3ea

    invoke-virtual {p0, v0, v1}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method
