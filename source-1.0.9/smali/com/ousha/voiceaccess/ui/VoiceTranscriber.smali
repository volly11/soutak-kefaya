.class public final Lcom/ousha/voiceaccess/ui/VoiceTranscriber;
.super Ljava/lang/Object;
.source "VoiceSampleRecorder.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVoiceSampleRecorder.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VoiceSampleRecorder.kt\ncom/ousha/voiceaccess/ui/VoiceTranscriber\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,169:1\n1#2:170\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0017\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J$\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0014\u0010\r\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0004\u0012\u00020\n0\u000eJ\u0018\u0010\u0010\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/VoiceTranscriber;",
        "",
        "()V",
        "MIN_SAMPLES",
        "",
        "engine",
        "Lcom/ousha/voiceaccess/engine/MisbarEngine;",
        "mainHandler",
        "Landroid/os/Handler;",
        "stopAndTranscribe",
        "",
        "recorder",
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        "onResult",
        "Lkotlin/Function1;",
        "",
        "transcribe",
        "context",
        "Landroid/content/Context;",
        "samples",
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


# static fields
.field public static final INSTANCE:Lcom/ousha/voiceaccess/ui/VoiceTranscriber;

.field private static final MIN_SAMPLES:I = 0x2648

.field private static final engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

.field private static final mainHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$hS0QQokSX925i0MVGLMiwci5VcU(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->stopAndTranscribe$lambda$1(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tRyrFmObkObplt2Cyb8WTcm2Fb0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->stopAndTranscribe$lambda$1$lambda$0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->INSTANCE:Lcom/ousha/voiceaccess/ui/VoiceTranscriber;

    .line 134
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->mainHandler:Landroid/os/Handler;

    .line 138
    new-instance v0, Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/engine/MisbarEngine;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final stopAndTranscribe$lambda$1(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V
    .locals 2

    const-string v0, "$recorder"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$onResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->stop()[S

    move-result-object v0

    .line 148
    sget-object v1, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->INSTANCE:Lcom/ousha/voiceaccess/ui/VoiceTranscriber;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->transcribe(Landroid/content/Context;[S)Ljava/lang/String;

    move-result-object p0

    .line 149
    sget-object v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p0}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final stopAndTranscribe$lambda$1$lambda$0(Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 1

    const-string v0, "$onResult"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final stopAndTranscribe(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string p0, "recorder"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onResult"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    new-instance p0, Ljava/lang/Thread;

    .line 150
    new-instance v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1, p2}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;-><init>(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V

    .line 146
    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 150
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final transcribe(Landroid/content/Context;[S)Ljava/lang/String;
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "samples"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    array-length p0, p2

    const/16 v0, 0x2648

    const/4 v1, 0x0

    if-ge p0, v0, :cond_0

    return-object v1

    .line 157
    :cond_0
    :try_start_0
    sget-object p0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->load(Landroid/content/Context;)Z

    .line 158
    :cond_1
    invoke-virtual {p0, p2}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->transcribeOnce([S)Ljava/lang/String;

    move-result-object p0

    .line 159
    sget-object p1, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {p1, p0}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 160
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object p0, v1

    :cond_2
    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p0

    :catch_0
    return-object v1
.end method
