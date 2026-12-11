.class final Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;
.super Lkotlin/jvm/internal/Lambda;
.source "EnrollmentSession.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/EnrollmentSession;->finish(I)Z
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
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "R",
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
.field final synthetic $rec:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
        }
    .end annotation
.end field

.field final synthetic $slot:I

.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/EnrollmentSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ousha/voiceaccess/ui/EnrollmentSession<",
            "TR;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/ui/EnrollmentSession;Ljava/lang/Object;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/ui/EnrollmentSession<",
            "TR;>;TR;I)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->this$0:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->$rec:Ljava/lang/Object;

    iput p3, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->$slot:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 87
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->invoke(Ljava/lang/String;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->this$0:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->access$getTranscribingRecorder$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->$rec:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->this$0:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->access$setTranscribingRecorder$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;Ljava/lang/Object;)V

    .line 92
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->this$0:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->access$setTranscribing$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;Z)V

    .line 93
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->this$0:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->access$getOnResult$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;)Lkotlin/jvm/functions/Function2;

    move-result-object v0

    iget p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;->$slot:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
