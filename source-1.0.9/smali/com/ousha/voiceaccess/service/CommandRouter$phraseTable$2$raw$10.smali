.class final Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$10;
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$10;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 4

    const-string v0, "t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 479
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    const/4 v1, 0x0

    const/4 v2, 0x2

    const-string v3, "\u0627\u0648\u0627\u0645\u0631"

    invoke-static {p1, v3, v1, v2, v1}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_0

    .line 480
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 481
    :cond_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$10;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    if-eqz v0, :cond_1

    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$CommandsFor;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/ousha/voiceaccess/service/ServiceAction$CommandsFor;-><init>(I)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCommands;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCommands;

    :goto_0
    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$execSilent(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 478
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$10;->invoke(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
