.class final Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 2

    const-string v0, "t"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 565
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const-string v1, "\u0627\u062a\u0635\u0644"

    invoke-static {v0, p1, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$remainderAfter(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 566
    const-string v0, "\u0628"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 567
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parseDigitSequence(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 568
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    new-instance v0, Lcom/ousha/voiceaccess/service/ServiceAction$Dial;

    invoke-direct {v0, p1}, Lcom/ousha/voiceaccess/service/ServiceAction$Dial;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/ousha/voiceaccess/service/ServiceAction;

    const/4 p1, 0x2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p0

    goto :goto_0

    .line 569
    :cond_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const-string p1, "\u0642\u0648\u0644 \u0627\u0644\u0631\u0642\u0645 \u0631\u0642\u0645 \u0631\u0642\u0645 \u2014 \u0645\u062b\u0627\u0644: \u0627\u062a\u0635\u0644 \u0628\u062e\u0645\u0633\u0629 \u062a\u0644\u0627\u062a\u0629 \u0635\u0641\u0631"

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->access$notUnderstood(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Z

    move-result p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 564
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;->invoke(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
