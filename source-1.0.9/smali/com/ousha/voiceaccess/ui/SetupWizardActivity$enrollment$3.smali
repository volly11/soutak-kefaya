.class final Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;
.super Lkotlin/jvm/internal/Lambda;
.source "SetupWizardActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/SetupWizardActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "slot",
        "",
        "form",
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 68
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->invoke(ILjava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(ILjava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    const/16 v1, 0x3e8

    if-ge p1, v1, :cond_1

    if-eqz p2, :cond_0

    .line 71
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$getWakeForms$p(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)[Ljava/lang/String;

    move-result-object v0

    aput-object p2, v0, p1

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v2}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$fixMaybeAutoSaveWake(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V

    goto :goto_0

    .line 73
    :cond_0
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    check-cast p1, Landroid/content/Context;

    const-string p2, "\u0645\u0627 \u0633\u0645\u0639\u062a\u0634 \u062d\u0627\u062c\u0629 \u0648\u0627\u0636\u062d\u0629 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a \u0628\u0628\u0637\u0621"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    sub-int/2addr p1, v1

    if-eqz p2, :cond_2

    .line 77
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 78
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$getNumberForms$p(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 80
    :cond_2
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    check-cast p1, Landroid/content/Context;

    const-string p2, "\u0645\u0627 \u0633\u0645\u0639\u062a\u0634 \u062d\u0627\u062c\u0629 \u0648\u0627\u0636\u062d\u0629 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 83
    :goto_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$3;->this$0:Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;->access$render(Lcom/ousha/voiceaccess/ui/SetupWizardActivity;)V

    return-void
.end method
