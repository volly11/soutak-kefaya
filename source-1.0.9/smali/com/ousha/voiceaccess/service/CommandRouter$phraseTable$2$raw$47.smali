.class final Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 542
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-static {p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$getDispatcher(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->expandFirstNotification()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 544
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$getClipPlayer$p(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/ClipPlayer;

    move-result-object p0

    const-string p1, "tam"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    const/4 p0, 0x1

    goto :goto_0

    .line 546
    :cond_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const-string p1, "\u0645\u0641\u064a\u0634 \u0625\u0634\u0639\u0627\u0631 \u064a\u062a\u0648\u0633\u0651\u0639 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629 \u062f\u064a"

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$notUnderstood(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Z

    move-result p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 541
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;->invoke(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
