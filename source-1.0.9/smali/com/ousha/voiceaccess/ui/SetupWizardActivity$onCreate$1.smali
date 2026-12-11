.class public final Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "SetupWizardActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->onCreate(Landroid/os/Bundle;)V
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
        "com/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1",
        "Landroidx/activity/OnBackPressedCallback;",
        "handleOnBackPressed",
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    const/4 p1, 0x1

    .line 92
    invoke-direct {p0, p1}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$getEnrollment$p(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->cancelAll()V

    .line 97
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$getStep$p(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)I

    move-result v0

    if-lez v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$getStep$p(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$setStep$p(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;I)V

    .line 99
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$render(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V

    goto :goto_0

    .line 101
    :cond_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$onCreate$1;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->finish()V

    :goto_0
    return-void
.end method
