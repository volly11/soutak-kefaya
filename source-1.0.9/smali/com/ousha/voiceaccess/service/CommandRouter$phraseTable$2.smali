.class final Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;
.super Lkotlin/jvm/internal/Lambda;
.source "CommandRouter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/CommandRouter;-><init>(Lcom/ousha/voiceaccess/service/SoutakService;Lkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/util/List<",
        "+",
        "Lkotlin/Pair<",
        "+",
        "Ljava/lang/String;",
        "+",
        "Lkotlin/jvm/functions/Function1<",
        "-",
        "Ljava/lang/String;",
        "+",
        "Ljava/lang/Boolean;",
        ">;>;>;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCommandRouter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CommandRouter.kt\ncom/ousha/voiceaccess/service/CommandRouter$phraseTable$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,717:1\n1054#2:718\n1549#2:719\n1620#2,3:720\n*S KotlinDebug\n*F\n+ 1 CommandRouter.kt\ncom/ousha/voiceaccess/service/CommandRouter$phraseTable$2\n*L\n622#1:718\n623#1:719\n623#1:720,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a \u0012\u001c\u0012\u001a\u0012\u0004\u0012\u00020\u0003\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00050\u00040\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlin/Pair;",
        "",
        "Lkotlin/Function1;",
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/service/CommandRouter;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 462
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final invoke()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;>;"
        }
    .end annotation

    const/16 v0, 0x5f

    .line 465
    new-array v0, v0, [Lkotlin/Pair;

    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$1;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$1;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0627\u0631\u0642\u0627\u0645"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 466
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$2;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$2;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u062e\u0641\u064a \u0627\u0644\u0627\u0631\u0642\u0627\u0645"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 467
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$3;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$3;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u0638\u0647\u0631 \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 468
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$4;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$4;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u062e\u0641\u064a \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 469
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$5;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$5;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0634\u0628\u0643\u0647"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 470
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$6;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$6;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u062e\u0641\u064a \u0627\u0644\u0634\u0628\u0643\u0647"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 471
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$7;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$7;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0643\u062a\u0631"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 472
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$8;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$8;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0642\u0644"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 473
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$9;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$9;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u064a\u0647 \u0631\u0642\u0645"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 478
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$10;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$10;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u0648\u0627\u0645\u0631"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 484
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$11;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$11;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v2, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u0627"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 485
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$12;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$12;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0636\u063a\u0637"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0xb

    aput-object v1, v0, v3

    .line 487
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$13;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$13;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0645\u0631\u0631 \u0644\u0644\u0627\u062e\u0631 \u0641\u0648\u0642"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0xc

    aput-object v1, v0, v3

    .line 488
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$14;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$14;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0645\u0631\u0631 \u0644\u0644\u0627\u062e\u0631 \u062a\u062d\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0xd

    aput-object v1, v0, v3

    .line 489
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$15;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$15;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0645\u0631\u0631 \u0641\u0648\u0642"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0xe

    aput-object v1, v0, v3

    .line 490
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$16;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$16;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0645\u0631\u0631 \u062a\u062d\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0xf

    aput-object v1, v0, v3

    .line 491
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$17;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$17;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0645\u0631\u0631 \u064a\u0645\u064a\u0646"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x10

    aput-object v1, v0, v3

    .line 492
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$18;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$18;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0645\u0631\u0631 \u0634\u0645\u0627\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x11

    aput-object v1, v0, v3

    .line 493
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$19;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$19;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0633\u062d\u0628 \u0644\u0642\u062f\u0627\u0645"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x12

    aput-object v1, v0, v3

    .line 494
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$20;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$20;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0633\u062d\u0628 \u0644\u0648\u0631\u0627"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x13

    aput-object v1, v0, v3

    .line 495
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$21;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0633\u062d\u0628 \u0645\u0646 \u0627\u0644\u062d\u0627\u0641\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x14

    aput-object v1, v0, v3

    .line 500
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$22;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$22;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0642\u0631\u0628"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x15

    aput-object v1, v0, v3

    .line 501
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$23;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$23;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0628\u0639\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x16

    aput-object v1, v0, v3

    .line 503
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$24;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$24;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0631\u062c\u0639"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x17

    aput-object v1, v0, v3

    .line 504
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$25;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$25;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x18

    aput-object v1, v0, v3

    .line 505
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$26;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$26;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u0627\u0634\u0639\u0627\u0631\u0627\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x19

    aput-object v1, v0, v3

    .line 506
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$27;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$27;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u0627\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x1a

    aput-object v1, v0, v3

    .line 507
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$28;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$28;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0627\u062e\u064a\u0631\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    .line 508
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$29;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$29;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0644\u064a \u0642\u0628\u0644\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    .line 509
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$30;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$30;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0642\u0641\u0644 \u0627\u0644\u0634\u0627\u0634\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    .line 510
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$31;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$31;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0637\u0641\u064a \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x1e

    aput-object v1, v0, v3

    .line 511
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$32;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$32;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u062e\u062f \u0644\u0642\u0637\u0647 \u0634\u0627\u0634\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x1f

    aput-object v1, v0, v3

    .line 512
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$33;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$33;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0641\u062a\u062d \u0627\u0644\u0634\u0627\u0634\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x20

    aput-object v1, v0, v3

    .line 513
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$34;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$34;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0648\u0642\u0641 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x21

    aput-object v1, v0, v3

    .line 514
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$35;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$35;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u062a\u0627\u0646\u064a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x22

    aput-object v1, v0, v3

    .line 515
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$36;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$36;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u063a\u0627\u0621"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x23

    aput-object v1, v0, v3

    .line 517
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$37;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$37;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0634\u064a\u0644 \u0627\u0644\u0639\u0644\u0627\u0645\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x24

    aput-object v1, v0, v3

    .line 518
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$38;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$38;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0639\u0644\u0645"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x25

    aput-object v1, v0, v3

    .line 519
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$39;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$39;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0634\u063a\u0644 \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x26

    aput-object v1, v0, v3

    .line 520
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$40;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$40;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0637\u0641\u064a \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x27

    aput-object v1, v0, v3

    .line 521
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$41;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0634\u063a\u0644 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x28

    aput-object v1, v0, v3

    .line 529
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$42;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$42;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0637\u0641\u064a \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x29

    aput-object v1, v0, v3

    .line 537
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$43;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$43;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0634\u063a\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2a

    aput-object v1, v0, v3

    .line 538
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$44;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$44;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0637\u0641\u064a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2b

    aput-object v1, v0, v3

    .line 539
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$45;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$45;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0632\u0648\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2c

    aput-object v1, v0, v3

    .line 540
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$46;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$46;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0642\u0644\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2d

    aput-object v1, v0, v3

    .line 541
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$47;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0648\u0633\u0639 \u0627\u0644\u0627\u0634\u0639\u0627\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2e

    aput-object v1, v0, v3

    .line 548
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$48;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$48;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0635\u063a\u0631 \u0627\u0644\u0627\u0634\u0639\u0627\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2f

    aput-object v1, v0, v3

    .line 555
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$49;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$49;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0645\u0633\u062d"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x30

    aput-object v1, v0, v3

    .line 557
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$50;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$50;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0639\u0644\u064a \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x31

    aput-object v1, v0, v3

    .line 558
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$51;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$51;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0648\u0637\u064a \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x32

    aput-object v1, v0, v3

    .line 559
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$52;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$52;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x33

    aput-object v1, v0, v3

    .line 560
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$53;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$53;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0634\u063a\u0644 \u0627\u0644\u0635\u0648\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x34

    aput-object v1, v0, v3

    .line 561
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$54;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$54;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0648\u0642\u0641"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x35

    aput-object v1, v0, v3

    .line 563
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$55;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$55;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0631\u062f \u0639\u0644\u064a \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x36

    aput-object v1, v0, v3

    .line 564
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$56;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u062a\u0635\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x37

    aput-object v1, v0, v3

    .line 571
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$57;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$57;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0646\u0633\u062e \u0631\u0642\u0645 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x38

    aput-object v1, v0, v3

    .line 573
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$58;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$58;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0643\u062a\u0627\u0628\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x39

    aput-object v1, v0, v3

    .line 574
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$59;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$59;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0648\u0642\u0641 \u0627\u0644\u0643\u062a\u0627\u0628\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x3a

    aput-object v1, v0, v3

    .line 575
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$60;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$60;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u062a\u0631\u0627\u062c\u0639"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x3b

    aput-object v1, v0, v3

    .line 576
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$61;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$61;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0639\u0627\u062f\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x3c

    aput-object v1, v0, v3

    .line 577
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$62;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$62;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0645\u0633\u062d \u0627\u0644\u0643\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x3d

    aput-object v1, v0, v3

    .line 578
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$63;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$63;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0645\u0633\u062d \u0627\u0644\u0645\u062d\u062f\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x3e

    aput-object v1, v0, v3

    .line 579
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$64;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$64;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0645\u0633\u062d \u0644\u062d\u062f \u0627\u0644\u0627\u0648\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x3f

    aput-object v1, v0, v3

    .line 580
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$65;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$65;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0645\u0633\u062d \u0644\u062d\u062f \u0627\u0644\u0627\u062e\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x40

    aput-object v1, v0, v3

    .line 581
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$66;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$66;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u062d\u062f\u062f \u0627\u0644\u0643\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x41

    aput-object v1, v0, v3

    .line 582
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$67;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$67;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x42

    aput-object v1, v0, v3

    .line 583
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$68;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$68;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u062d\u062f\u062f \u0644\u0644\u0627\u0648\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x43

    aput-object v1, v0, v3

    .line 584
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$69;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$69;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u062d\u062f\u062f \u0644\u0644\u0627\u062e\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x44

    aput-object v1, v0, v3

    .line 585
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$70;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$70;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0631\u0648\u062d \u0644\u0644\u0627\u0648\u0644"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x45

    aput-object v1, v0, v3

    .line 586
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$71;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$71;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0631\u0648\u062d \u0644\u0644\u0627\u062e\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x46

    aput-object v1, v0, v3

    .line 587
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$72;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$72;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0642\u0635"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x47

    aput-object v1, v0, v3

    .line 588
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$73;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$73;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0646\u0633\u062e"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x48

    aput-object v1, v0, v3

    .line 589
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$74;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$74;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0644\u0635\u0642"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x49

    aput-object v1, v0, v3

    .line 590
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$75;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$75;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x4a

    aput-object v1, v0, v3

    .line 591
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$76;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$76;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u062e\u0641\u064a \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x4b

    aput-object v1, v0, v3

    .line 593
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$77;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$77;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0641\u0627\u0635\u0644\u0647 \u0645\u0646\u0642\u0648\u0637\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x4c

    aput-object v1, v0, v3

    .line 594
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$78;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$78;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0641\u0627\u0635\u0644\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x4d

    aput-object v1, v0, v3

    .line 595
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$79;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$79;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0646\u0642\u0637\u062a\u064a\u0646"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x4e

    aput-object v1, v0, v3

    .line 596
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$80;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$80;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0646\u0642\u0637\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x4f

    aput-object v1, v0, v3

    .line 597
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$81;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$81;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0639\u0644\u0627\u0645\u0647 \u062a\u0639\u062c\u0628"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x50

    aput-object v1, v0, v3

    .line 598
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$82;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$82;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0639\u0644\u0627\u0645\u0647 \u0627\u0633\u062a\u0641\u0647\u0627\u0645"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x51

    aput-object v1, v0, v3

    .line 599
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$83;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$83;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0639\u0644\u0627\u0645\u0647 \u062a\u0646\u0635\u064a\u0635"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x52

    aput-object v1, v0, v3

    .line 600
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$84;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$84;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0633\u0637\u0631 \u062c\u062f\u064a\u062f"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x53

    aput-object v1, v0, v3

    .line 602
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$85;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$85;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0628\u062f\u0627 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x54

    aput-object v1, v0, v3

    .line 603
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$86;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$86;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0648\u0642\u0641 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x55

    aput-object v1, v0, v3

    .line 604
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$87;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$87;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0643\u0628\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x56

    aput-object v1, v0, v3

    .line 605
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$88;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$88;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0635\u063a\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x57

    aput-object v1, v0, v3

    .line 607
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$89;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$89;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0638\u0647\u0631 \u0643\u0644 \u0627\u0644\u0627\u0648\u0627\u0645\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x58

    aput-object v1, v0, v3

    .line 608
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$90;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$90;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0642\u0648\u0644 \u0627\u064a\u0647"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x59

    aput-object v1, v0, v3

    .line 609
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$91;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$91;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0641\u062a\u062d \u0627\u0644\u0634\u0631\u062d"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x5a

    aput-object v1, v0, v3

    .line 610
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$92;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$92;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x5b

    aput-object v1, v0, v3

    .line 612
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$93;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$93;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0638\u0647\u0631 \u0643\u0644\u0645\u0647 \u0627\u0644\u0633\u0631"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x5c

    aput-object v1, v0, v3

    .line 618
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$94;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$94;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string v3, "\u0627\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x5d

    aput-object v1, v0, v3

    .line 619
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$95;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;->this$0:Lcom/ousha/voiceaccess/service/CommandRouter;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$raw$95;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    const-string p0, "\u0627\u0641\u062a\u062d"

    invoke-static {p0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    const/16 v1, 0x5e

    aput-object p0, v0, v1

    .line 463
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 622
    check-cast p0, Ljava/lang/Iterable;

    .line 718
    new-instance v0, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$invoke$$inlined$sortedByDescending$1;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2$invoke$$inlined$sortedByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 719
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 720
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 721
    check-cast v1, Lkotlin/Pair;

    .line 623
    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function1;

    sget-object v3, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v3, v2}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 721
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 722
    :cond_0
    check-cast v0, Ljava/util/List;

    return-object v0
.end method
