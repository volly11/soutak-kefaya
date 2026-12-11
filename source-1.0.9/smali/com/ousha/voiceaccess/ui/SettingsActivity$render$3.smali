.class final Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;
.super Lkotlin/jvm/internal/Lambda;
.source "SettingsActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/SettingsActivity;->render()V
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/ui/SettingsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 3

    .line 74
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    .line 75
    new-instance v1, Landroid/content/Intent;

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$3;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    check-cast p0, Landroid/content/Context;

    const-class v2, Lcom/ousha/voiceaccess/ui/SetupWizardActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 76
    const-string p0, "start_step"

    const/16 v2, 0x9

    invoke-virtual {v1, p0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    .line 74
    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
