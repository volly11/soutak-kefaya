.class final Lcom/ousha/voiceaccess/service/ListeningService$clipPlayer$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ListeningService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/ListeningService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/ousha/voiceaccess/service/ClipPlayer;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lcom/ousha/voiceaccess/service/ClipPlayer;",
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/service/ListeningService;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService$clipPlayer$2;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/ousha/voiceaccess/service/ClipPlayer;
    .locals 1

    .line 197
    new-instance v0, Lcom/ousha/voiceaccess/service/ClipPlayer;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$clipPlayer$2;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    check-cast p0, Landroid/content/Context;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/service/ClipPlayer;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 197
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService$clipPlayer$2;->invoke()Lcom/ousha/voiceaccess/service/ClipPlayer;

    move-result-object p0

    return-object p0
.end method
