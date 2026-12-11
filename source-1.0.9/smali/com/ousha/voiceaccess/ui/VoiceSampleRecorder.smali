.class public final Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;
.super Ljava/lang/Object;
.source "VoiceSampleRecorder.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVoiceSampleRecorder.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VoiceSampleRecorder.kt\ncom/ousha/voiceaccess/ui/VoiceSampleRecorder\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,169:1\n1#2:170\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010!\n\u0002\u0010\u0017\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0018\u0000 \u00182\u00020\u0001:\u0001\u0018B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u0012\u001a\u00020\u0013J\u0010\u0010\u0014\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0016J\u0006\u0010\u0017\u001a\u00020\u0007R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u001e\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "chunks",
        "",
        "",
        "getContext",
        "()Landroid/content/Context;",
        "<set-?>",
        "",
        "isRecording",
        "()Z",
        "recorder",
        "Landroid/media/AudioRecord;",
        "worker",
        "Ljava/lang/Thread;",
        "release",
        "",
        "start",
        "maxSeconds",
        "",
        "stop",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$Companion;

.field public static final MAX_SECONDS:I = 0x4

.field public static final SAMPLE_RATE:I = 0x3e80


# instance fields
.field private final chunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[S>;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private volatile isRecording:Z

.field private recorder:Landroid/media/AudioRecord;

.field private worker:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$k2RcIuWdHrD12RW-UsU9Y5qzHrQ(Landroid/media/AudioRecord;Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->start$lambda$0(Landroid/media/AudioRecord;Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->Companion:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->context:Landroid/content/Context;

    .line 30
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->chunks:Ljava/util/List;

    return-void
.end method

.method public static synthetic start$default(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;IILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x4

    .line 33
    :cond_0
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->start(I)Z

    move-result p0

    return p0
.end method

.method private static final start$lambda$0(Landroid/media/AudioRecord;Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;I)V
    .locals 8

    const-string v0, "$record"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x400

    .line 60
    new-array v1, v0, [S

    .line 62
    invoke-virtual {p0}, Landroid/media/AudioRecord;->startRecording()V

    const/4 v2, 0x0

    move v3, v2

    .line 63
    :cond_0
    :goto_0
    iget-boolean v4, p1, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    if-eqz v4, :cond_2

    if-ge v3, p2, :cond_2

    .line 64
    invoke-virtual {p0, v1, v2, v0}, Landroid/media/AudioRecord;->read([SII)I

    move-result v4

    if-lez v4, :cond_1

    .line 66
    iget-object v5, p1, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->chunks:Ljava/util/List;

    check-cast v5, Ljava/util/Collection;

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([SI)[S

    move-result-object v6

    const-string v7, "copyOf(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/2addr v3, v4

    goto :goto_0

    :cond_1
    if-gez v4, :cond_0

    .line 73
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Landroid/media/AudioRecord;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    :catch_0
    invoke-virtual {p0}, Landroid/media/AudioRecord;->release()V

    .line 77
    iput-boolean v2, p1, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final isRecording()Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    return p0
.end method

.method public final release()V
    .locals 3

    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->recorder:Landroid/media/AudioRecord;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    :cond_1
    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->recorder:Landroid/media/AudioRecord;

    .line 114
    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->worker:Ljava/lang/Thread;

    return-void
.end method

.method public final start(I)Z
    .locals 12

    .line 34
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->context:Landroid/content/Context;

    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    const/16 v0, 0x10

    const/16 v3, 0x3e80

    const/4 v4, 0x2

    .line 38
    invoke-static {v3, v0, v4}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    if-gtz v0, :cond_2

    return v2

    .line 44
    :cond_2
    new-instance v11, Landroid/media/AudioRecord;

    const/4 v9, 0x2

    mul-int/lit8 v10, v0, 0x2

    const/4 v6, 0x6

    const/16 v7, 0x3e80

    const/16 v8, 0x10

    move-object v5, v11

    invoke-direct/range {v5 .. v10}, Landroid/media/AudioRecord;-><init>(IIIII)V

    .line 51
    invoke-virtual {v11}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    if-eq v0, v1, :cond_3

    .line 52
    invoke-virtual {v11}, Landroid/media/AudioRecord;->release()V

    return v2

    .line 55
    :cond_3
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 56
    iput-object v11, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->recorder:Landroid/media/AudioRecord;

    .line 57
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    mul-int/2addr p1, v3

    .line 59
    new-instance v0, Ljava/lang/Thread;

    .line 78
    new-instance v2, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v11, p0, p1}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;-><init>(Landroid/media/AudioRecord;Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;I)V

    .line 59
    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 78
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 59
    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->worker:Ljava/lang/Thread;

    return v1
.end method

.method public final stop()[S
    .locals 11

    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->isRecording:Z

    .line 89
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->worker:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v1, 0x0

    .line 92
    iput-object v1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->worker:Ljava/lang/Thread;

    .line 93
    iput-object v1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->recorder:Landroid/media/AudioRecord;

    .line 95
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [S

    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 96
    :cond_1
    new-array v1, v2, [S

    .line 98
    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->chunks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, [S

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v10

    move-object v4, v1

    move v5, v0

    .line 99
    invoke-static/range {v3 .. v9}, Lkotlin/collections/ArraysKt;->copyInto$default([S[SIIIILjava/lang/Object;)[S

    .line 100
    array-length v3, v10

    add-int/2addr v0, v3

    goto :goto_1

    .line 102
    :cond_2
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->chunks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-object v1
.end method
