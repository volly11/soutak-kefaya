.class public final Lcom/ousha/voiceaccess/service/ClipPlayer;
.super Ljava/lang/Object;
.source "CommandRouter.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/ClipPlayer;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "mainHandler",
        "Landroid/os/Handler;",
        "play",
        "",
        "name",
        "",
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
.field private final context:Landroid/content/Context;

.field private final mainHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$1qY-l4-cY5NejosIBA6HuIjV7WI(Lcom/ousha/voiceaccess/service/ClipPlayer;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play$lambda$2(Lcom/ousha/voiceaccess/service/ClipPlayer;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$53T6bT7ekcvOxDIWSxdweFWlc5k(Landroid/media/MediaPlayer;II)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play$lambda$2$lambda$1(Landroid/media/MediaPlayer;II)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$zujlT6KL8vljq98BOQX1rg4EGtk(Landroid/media/MediaPlayer;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play$lambda$2$lambda$0(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ClipPlayer;->context:Landroid/content/Context;

    .line 61
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ClipPlayer;->mainHandler:Landroid/os/Handler;

    return-void
.end method

.method private static final play$lambda$2(Lcom/ousha/voiceaccess/service/ClipPlayer;Ljava/lang/String;)V
    .locals 6

    const-string v0, "clips/"

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$name"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ClipPlayer;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->duckForClip(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ClipPlayer;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".mp3"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    const-string p1, "openFd(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    .line 69
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 70
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 71
    new-instance p0, Lcom/ousha/voiceaccess/service/ClipPlayer$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ClipPlayer$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 72
    new-instance p0, Lcom/ousha/voiceaccess/service/ClipPlayer$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ClipPlayer$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 73
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/EchoGuard;->clipStarted(I)V

    .line 74
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-static {}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->releaseDuck()V

    :goto_0
    return-void
.end method

.method private static final play$lambda$2$lambda$0(Landroid/media/MediaPlayer;)V
    .locals 0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->clipFinished()V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->releaseDuck()V

    .line 71
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V

    return-void
.end method

.method private static final play$lambda$2$lambda$1(Landroid/media/MediaPlayer;II)Z
    .locals 0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->clipFinished()V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->releaseDuck()V

    .line 72
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final play(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->clipRequested()V

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ClipPlayer;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/ClipPlayer$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer$$ExternalSyntheticLambda2;-><init>(Lcom/ousha/voiceaccess/service/ClipPlayer;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
