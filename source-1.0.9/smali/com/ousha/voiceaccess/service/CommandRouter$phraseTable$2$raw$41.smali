.class final Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;
.super Lkotlin/jvm/internal/Lambda;
.source "CommandRouter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->invoke()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
        "invoke",
        "(Ljava/lang/String;)Ljava/lang/Boolean;"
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/service/CommandRouter;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 2

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 522
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-static {p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$getService$p(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    new-instance v0, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;-><init>(Z)V

    check-cast v0, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 524
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-static {v0}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$getService$p(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    const-string v1, "\u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a \u0628\u064a\u062a\u0634\u063a\u0651\u0644 \u0645\u0646 \u0644\u0648\u062d\u0629 \u0627\u0644\u0646\u0638\u0627\u0645 \u0628\u0633"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 525
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$getService$p(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p0

    const-string v0, "\u0627\u0644\u0623\u0646\u062f\u0631\u0648\u064a\u062f \u0628\u064a\u0645\u0646\u0639 \u0627\u0644\u0628\u0631\u0627\u0645\u062c \u062a\u0634\u063a\u0651\u0644 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a \u2014 \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u062a\u0641\u062a\u062d\u062a"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    .line 527
    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 521
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;->invoke(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
