.class public final synthetic Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$1:Lcom/ousha/voiceaccess/service/SoutakService;

.field public final synthetic f$2:Lcom/ousha/voiceaccess/service/ServiceAction;

.field public final synthetic f$3:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$1:Lcom/ousha/voiceaccess/service/SoutakService;

    iput-object p3, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$2:Lcom/ousha/voiceaccess/service/ServiceAction;

    iput-object p4, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$3:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$1:Lcom/ousha/voiceaccess/service/SoutakService;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$2:Lcom/ousha/voiceaccess/service/ServiceAction;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;->f$3:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1, v2, p0}, Lcom/ousha/voiceaccess/service/SoutakService;->$r8$lambda$W9pFQsr8cZ4aRO3oR10lyajccvM(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
