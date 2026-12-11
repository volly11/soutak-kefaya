.class final Lcom/ousha/voiceaccess/service/SoutakService$onServiceConnected$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SoutakService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/SoutakService;->onServiceConnected()V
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
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\n\u0018\u00010\u0001j\u0004\u0018\u0001`\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
        "Lcom/ousha/voiceaccess/engine/LearnedEntry;",
        "form",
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
.field final synthetic $taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/data/TaughtStore;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/SoutakService$onServiceConnected$1;->$taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;
    .locals 1

    const-string v0, "form"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService$onServiceConnected$1;->$taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/data/TaughtStore;->findLearned(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 165
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService$onServiceConnected$1;->invoke(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    move-result-object p0

    return-object p0
.end method
