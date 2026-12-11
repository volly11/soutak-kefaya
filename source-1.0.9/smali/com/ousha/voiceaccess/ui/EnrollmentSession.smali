.class public final Lcom/ousha/voiceaccess/ui/EnrollmentSession;
.super Ljava/lang/Object;
.source "EnrollmentSession.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u00020\u0002:\u0001$B\u00a8\u0001\u0012D\u0010\u0003\u001a@\u0012\u0013\u0012\u00118\u0000\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u0007\u0012!\u0012\u001f\u0012\u0006\u0012\u0004\u0018\u00010\t\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u000b\u0012\u0004\u0012\u00020\n0\u0004\u0012!\u0010\u000c\u001a\u001d\u0012\u0013\u0012\u00118\u0000\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u0007\u0012\u0004\u0012\u00020\n0\u0008\u00128\u0010\u000b\u001a4\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u000e\u0012\u0015\u0012\u0013\u0018\u00010\t\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u000f\u0012\u0004\u0012\u00020\n0\u0004\u00a2\u0006\u0002\u0010\u0010J\u001e\u0010\u001e\u001a\u00020\u001f2\u0006\u0010\u000e\u001a\u00020\r2\u000e\u0010 \u001a\n\u0012\u0006\u0012\u0004\u0018\u00018\u00000!J\u0006\u0010\"\u001a\u00020\nJ\u000e\u0010#\u001a\u00020\u00182\u0006\u0010\u000e\u001a\u00020\rR\u0012\u0010\u0011\u001a\u0004\u0018\u00018\u0000X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0012R)\u0010\u000c\u001a\u001d\u0012\u0013\u0012\u00118\u0000\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u0007\u0012\u0004\u0012\u00020\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0011\u0010\u0017\u001a\u00020\u00188F\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0019R\u001e\u0010\u001a\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u0018@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0019R@\u0010\u000b\u001a4\u0012\u0013\u0012\u00110\r\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u000e\u0012\u0015\u0012\u0013\u0018\u00010\t\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u000f\u0012\u0004\u0012\u00020\n0\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u001b\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0016RL\u0010\u0003\u001a@\u0012\u0013\u0012\u00118\u0000\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u0007\u0012!\u0012\u001f\u0012\u0006\u0012\u0004\u0018\u00010\t\u0012\u0004\u0012\u00020\n0\u0008\u00a2\u0006\u000c\u0008\u0005\u0012\u0008\u0008\u0006\u0012\u0004\u0008\u0008(\u000b\u0012\u0004\u0012\u00020\n0\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001d\u001a\u0004\u0018\u00018\u0000X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0012\u00a8\u0006%"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/EnrollmentSession;",
        "R",
        "",
        "transcribe",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "recorder",
        "Lkotlin/Function1;",
        "",
        "",
        "onResult",
        "discard",
        "",
        "slot",
        "form",
        "(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V",
        "activeRecorder",
        "Ljava/lang/Object;",
        "<set-?>",
        "generation",
        "getGeneration",
        "()I",
        "isBusy",
        "",
        "()Z",
        "isTranscribing",
        "recordingSlot",
        "getRecordingSlot",
        "transcribingRecorder",
        "begin",
        "Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;",
        "create",
        "Lkotlin/Function0;",
        "cancelAll",
        "finish",
        "BeginResult",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private activeRecorder:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
        }
    .end annotation
.end field

.field private final discard:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "TR;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private generation:I

.field private isTranscribing:Z

.field private final onResult:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private recordingSlot:I

.field private final transcribe:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "TR;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private transcribingRecorder:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TR;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "-TR;-",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-TR;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "transcribe"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "discard"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onResult"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->transcribe:Lkotlin/jvm/functions/Function2;

    .line 34
    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->discard:Lkotlin/jvm/functions/Function1;

    .line 35
    iput-object p3, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->onResult:Lkotlin/jvm/functions/Function2;

    const/4 p1, -0x1

    .line 41
    iput p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    return-void
.end method

.method public static final synthetic access$getOnResult$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->onResult:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getTranscribingRecorder$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;)Ljava/lang/Object;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->transcribingRecorder:Ljava/lang/Object;

    return-object p0
.end method

.method public static final synthetic access$setTranscribing$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;Z)V
    .locals 0

    .line 32
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing:Z

    return-void
.end method

.method public static final synthetic access$setTranscribingRecorder$p(Lcom/ousha/voiceaccess/ui/EnrollmentSession;Ljava/lang/Object;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->transcribingRecorder:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final begin(ILkotlin/jvm/functions/Function0;)Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/jvm/functions/Function0<",
            "+TR;>;)",
            "Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;"
        }
    .end annotation

    const-string v0, "create"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isBusy()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;->BUSY:Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;

    return-object p0

    .line 65
    :cond_0
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_1

    sget-object p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;->FAILED:Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;

    return-object p0

    .line 66
    :cond_1
    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->activeRecorder:Ljava/lang/Object;

    .line 67
    iput p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    .line 68
    iget p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    .line 69
    sget-object p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;->STARTED:Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;

    return-object p0
.end method

.method public final cancelAll()V
    .locals 2

    .line 104
    iget v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    const/4 v0, -0x1

    .line 105
    iput v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    .line 106
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->activeRecorder:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 107
    iput-object v1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->activeRecorder:Ljava/lang/Object;

    .line 108
    iput-object v1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->transcribingRecorder:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 109
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing:Z

    if-eqz v0, :cond_0

    .line 112
    :try_start_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->discard:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public final finish(I)Z
    .locals 4

    .line 79
    iget v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    const/4 v1, 0x0

    if-eq v0, p1, :cond_0

    return v1

    :cond_0
    const/4 v0, -0x1

    .line 80
    iput v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    .line 81
    iget v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    .line 82
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->activeRecorder:Ljava/lang/Object;

    const/4 v3, 0x0

    .line 83
    iput-object v3, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->activeRecorder:Ljava/lang/Object;

    if-nez v0, :cond_1

    return v1

    .line 85
    :cond_1
    iput-boolean v2, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing:Z

    .line 86
    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->transcribingRecorder:Ljava/lang/Object;

    .line 87
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->transcribe:Lkotlin/jvm/functions/Function2;

    new-instance v3, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;

    invoke-direct {v3, p0, v0, p1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession$finish$1;-><init>(Lcom/ousha/voiceaccess/ui/EnrollmentSession;Ljava/lang/Object;I)V

    invoke-interface {v1, v0, v3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v2
.end method

.method public final getGeneration()I
    .locals 0

    .line 50
    iget p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->generation:I

    return p0
.end method

.method public final getRecordingSlot()I
    .locals 0

    .line 41
    iget p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    return p0
.end method

.method public final isBusy()Z
    .locals 1

    .line 53
    iget v0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->recordingSlot:I

    if-gez v0, :cond_1

    iget-boolean p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final isTranscribing()Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing:Z

    return p0
.end method
