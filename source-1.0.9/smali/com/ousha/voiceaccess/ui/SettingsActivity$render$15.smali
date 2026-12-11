.class final Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 182
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/ui/SettingsActivity;->access$setCapturingKey$p(Lcom/ousha/voiceaccess/ui/SettingsActivity;Z)V

    .line 189
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$15;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    check-cast p0, Landroid/content/Context;

    .line 190
    const-string v0, "\u062f\u0648\u0633 \u0627\u0644\u0645\u0641\u062a\u0627\u062d \u0627\u0644\u0641\u064a\u0632\u064a\u0627\u0626\u064a \u0627\u0644\u0644\u064a \u0639\u0627\u064a\u0632\u0647 \u062f\u0644\u0648\u0642\u062a\u064a"

    check-cast v0, Ljava/lang/CharSequence;

    .line 188
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 192
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
