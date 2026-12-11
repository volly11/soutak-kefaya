.class final Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;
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
        "t",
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 6

    const-string v0, "t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 496
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-static {v0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$directionIn(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Lcom/ousha/voiceaccess/service/Direction;

    move-result-object p1

    if-nez p1, :cond_0

    sget-object p1, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    :cond_0
    move-object v1, p1

    .line 497
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 495
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;->invoke(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
