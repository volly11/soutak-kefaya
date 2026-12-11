.class final Lcom/ousha/voiceaccess/ui/SettingsActivity$render$22;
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$22;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 280
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$22;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 281
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/SettingsActivity$render$22;->this$0:Lcom/ousha/voiceaccess/ui/SettingsActivity;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 282
    const-string p0, "\u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 284
    const-string v0, "\u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0623\u0648\u0641\u0644\u0627\u064a\u0646 \u0628\u0627\u0644\u0643\u0627\u0645\u0644. \u0635\u0648\u062a\u0643 \u0645\u0634 \u0628\u064a\u0637\u0644\u0639 \u0645\u0646 \u062a\u0644\u064a\u0641\u0648\u0646\u0643. \u0645\u0641\u064a\u0634 \u0623\u064a \u0628\u064a\u0627\u0646\u0627\u062a \u0628\u062a\u062a\u0628\u0639\u062a \u0644\u0623\u064a \u062d\u062f."

    check-cast v0, Ljava/lang/CharSequence;

    .line 283
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 286
    const-string v0, "\u062a\u0645\u0627\u0645"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 287
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
