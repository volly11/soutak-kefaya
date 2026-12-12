.class public final Lcom/ousha/voiceaccess/service/ListeningService;
.super Landroid/app/Service;
.source "ListeningService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/service/ListeningService$Companion;,
        Lcom/ousha/voiceaccess/service/ListeningService$Mode;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nListeningService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ListeningService.kt\ncom/ousha/voiceaccess/service/ListeningService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,877:1\n1#2:878\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00c2\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\n\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0005\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0017\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\t*\u0002(-\u0018\u0000 i2\u00020\u0001:\u0002ijB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010@\u001a\u00020AH\u0002J\u0008\u0010B\u001a\u000200H\u0002J\u0008\u0010C\u001a\u00020\u0012H\u0002J\u0010\u0010D\u001a\u00020E2\u0006\u0010F\u001a\u00020\nH\u0002J\u0008\u0010G\u001a\u00020AH\u0002J\u0008\u0010H\u001a\u00020AH\u0002J\u0008\u0010I\u001a\u00020AH\u0002J \u0010J\u001a\u00020A2\u0006\u0010K\u001a\u00020L2\u0006\u0010M\u001a\u0002002\u0006\u0010N\u001a\u00020\u0014H\u0002J\u0010\u0010O\u001a\u00020A2\u0006\u0010N\u001a\u00020\u0014H\u0002J\u0018\u0010P\u001a\u00020A2\u0006\u0010Q\u001a\u00020\u00182\u0006\u0010N\u001a\u00020\u0014H\u0002J\u0018\u0010R\u001a\u00020A2\u0006\u0010S\u001a\u00020L2\u0006\u0010M\u001a\u000200H\u0002J\u0008\u0010T\u001a\u00020AH\u0002J\u0014\u0010U\u001a\u0004\u0018\u00010V2\u0008\u0010W\u001a\u0004\u0018\u00010XH\u0016J\u0008\u0010Y\u001a\u00020AH\u0016J\u0008\u0010Z\u001a\u00020AH\u0016J\"\u0010[\u001a\u0002002\u0008\u0010W\u001a\u0004\u0018\u00010X2\u0006\u0010\\\u001a\u0002002\u0006\u0010]\u001a\u000200H\u0016J\u0006\u0010^\u001a\u00020AJ\u0008\u0010_\u001a\u00020AH\u0002J\u0006\u0010`\u001a\u00020AJ\u0010\u0010a\u001a\u00020b2\u0006\u0010c\u001a\u00020\u0018H\u0002J\u0006\u0010d\u001a\u00020AJ\u0010\u0010e\u001a\u00020A2\u0006\u0010F\u001a\u00020\nH\u0002J\u0006\u0010f\u001a\u00020AJ\u0006\u0010g\u001a\u00020AJ\u0010\u0010h\u001a\u00020A2\u0006\u0010F\u001a\u00020\nH\u0002R\u001b\u0010\u0003\u001a\u00020\u00048BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0007\u0010\u0008\u001a\u0004\u0008\u0005\u0010\u0006R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020!X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\n\n\u0002\u0010*\u0012\u0004\u0008)\u0010\u0002R\u000e\u0010+\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u00020-X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010.R\u000e\u0010/\u001a\u000200X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082.\u00a2\u0006\u0002\n\u0000R\u001e\u00108\u001a\u0012\u0012\u0004\u0012\u00020\u001009j\u0008\u0012\u0004\u0012\u00020\u0010`:X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010<\u001a\u0008\u0018\u00010=R\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006k"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/ListeningService;",
        "Landroid/app/Service;",
        "()V",
        "clipPlayer",
        "Lcom/ousha/voiceaccess/service/ClipPlayer;",
        "getClipPlayer",
        "()Lcom/ousha/voiceaccess/service/ClipPlayer;",
        "clipPlayer$delegate",
        "Lkotlin/Lazy;",
        "dictationActive",
        "",
        "engine",
        "Lcom/ousha/voiceaccess/engine/TinyAsrEngine;",
        "gate",
        "Lcom/ousha/voiceaccess/engine/EnergyGate;",
        "hpPrevX",
        "",
        "hpPrevY",
        "",
        "idleMs",
        "",
        "lastHeardMs",
        "lastPolledAt",
        "lastPolledText",
        "",
        "lastSpeechMs",
        "listenedMs",
        "listening",
        "loopThread",
        "Ljava/lang/Thread;",
        "mainHandler",
        "Landroid/os/Handler;",
        "matcher",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher;",
        "mode",
        "Lcom/ousha/voiceaccess/service/ListeningService$Mode;",
        "arabicDictation",
        "Lcom/ousha/voiceaccess/fix/ArabicDictation;",
        "pausedByUser",
        "phoneListener",
        "com/ousha/voiceaccess/service/ListeningService$phoneListener$1",
        "getPhoneListener$annotations",
        "Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;",
        "repeatPromptPlayed",
        "screenReceiver",
        "com/ousha/voiceaccess/service/ListeningService$screenReceiver$1",
        "Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;",
        "sessionBatteryStartPct",
        "",
        "sessionLoadTimeMs",
        "sessionStartMs",
        "sessionTempPeakC",
        "sessionTempStartC",
        "stoppedByTimeout",
        "taughtStore",
        "Lcom/ousha/voiceaccess/data/TaughtStore;",
        "utterance",
        "Ljava/util/ArrayList;",
        "Lkotlin/collections/ArrayList;",
        "utteranceSpeechMs",
        "wakeLock",
        "Landroid/os/PowerManager$WakeLock;",
        "Landroid/os/PowerManager;",
        "wasInCall",
        "acquireWakeLock",
        "",
        "batteryPct",
        "batteryTempC",
        "buildNotification",
        "Landroid/app/Notification;",
        "running",
        "createNotificationChannel",
        "endSession",
        "flushUtterance",
        "handleDictationChunk",
        "chunk",
        "",
        "count",
        "now",
        "handleDictationSilence",
        "handleRecognized",
        "text",
        "highPassFilter",
        "samples",
        "listenLoop",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "onDestroy",
        "onStartCommand",
        "flags",
        "startId",
        "pauseListening",
        "releaseWakeLock",
        "resumeListening",
        "servicePendingIntent",
        "Landroid/app/PendingIntent;",
        "action",
        "startDictation",
        "startForegroundNotification",
        "stopDictation",
        "stopListening",
        "updateNotification",
        "Companion",
        "Mode",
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
.field public static final ACTION_PAUSE:Ljava/lang/String; = "com.ousha.voiceaccess.action.PAUSE"

.field public static final ACTION_RESUME:Ljava/lang/String; = "com.ousha.voiceaccess.action.RESUME"

.field public static final ACTION_START:Ljava/lang/String; = "com.ousha.voiceaccess.action.START"

.field public static final ACTION_START_DICTATION:Ljava/lang/String; = "com.ousha.voiceaccess.action.START_DICTATION"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.ousha.voiceaccess.action.STOP"

.field public static final ACTION_STOP_DICTATION:Ljava/lang/String; = "com.ousha.voiceaccess.action.STOP_DICTATION"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "com.ousha.voiceaccess.action.TOGGLE"

.field private static final CHANNEL_ID:Ljava/lang/String; = "soutak_listening"

.field public static final Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

.field private static final NOTIFICATION_ID:I = 0x3e9

.field private static volatile instance:Lcom/ousha/voiceaccess/service/ListeningService;


# instance fields
.field private arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;

.field private final clipPlayer$delegate:Lkotlin/Lazy;

.field private volatile dictationActive:Z

.field private final engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

.field private fixLastReadCount:I

.field private fixLastResetMs:J

.field private final gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

.field private hpPrevX:S

.field private hpPrevY:F

.field private idleMs:J

.field private lastHeardMs:J

.field private lastPolledAt:J

.field private lastPolledText:Ljava/lang/String;

.field private lastSpeechMs:J

.field private listenedMs:J

.field private volatile listening:Z

.field private loopThread:Ljava/lang/Thread;

.field private final mainHandler:Landroid/os/Handler;

.field private matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

.field private volatile mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

.field private volatile pausedByUser:Z

.field private final phoneListener:Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;

.field private repeatPromptPlayed:Z

.field private final screenReceiver:Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;

.field private sessionBatteryStartPct:I

.field private sessionLoadTimeMs:J

.field private sessionStartMs:J

.field private sessionTempPeakC:F

.field private sessionTempStartC:F

.field private volatile stoppedByTimeout:Z

.field private taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

.field private final utterance:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation
.end field

.field private utteranceSpeechMs:J

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private wasInCall:Z


# direct methods
.method public static synthetic $r8$lambda$GE015mu7nW0-tjc-jDGRaZjPYNw()V
    .locals 0

    invoke-static {}, Lcom/ousha/voiceaccess/service/ListeningService;->startDictation$lambda$5$lambda$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$PxHednU93t9d0FPsY8W7gl7TP0k(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopDictation$lambda$6(Lcom/ousha/voiceaccess/service/ListeningService;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_DiRc4tixE-JrqKjot1wzNWz2Yo(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->startDictation$lambda$5(Lcom/ousha/voiceaccess/service/ListeningService;)V

    return-void
.end method

.method public static synthetic $r8$lambda$b8GIF98WCQdBHOwTKEbna3yCkLk(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening$lambda$1(Lcom/ousha/voiceaccess/service/ListeningService;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pu-D1ZMEbjht-frLsFnrB4tXDC4(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->listenLoop$lambda$3(Lcom/ousha/voiceaccess/service/ListeningService;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 80
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 189
    new-instance v0, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;-><init>()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    .line 190
    new-instance v0, Lcom/ousha/voiceaccess/engine/EnergyGate;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Lcom/ousha/voiceaccess/engine/EnergyGate;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    .line 197
    new-instance v0, Lcom/ousha/voiceaccess/service/ListeningService$clipPlayer$2;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/service/ListeningService$clipPlayer$2;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->clipPlayer$delegate:Lkotlin/Lazy;

    .line 199
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mainHandler:Landroid/os/Handler;

    .line 204
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    const/4 v0, -0x1

    .line 227
    iput v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionBatteryStartPct:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 228
    iput v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempStartC:F

    .line 229
    iput v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempPeakC:F

    .line 237
    const-string v0, ""

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    .line 246
    new-instance v0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->screenReceiver:Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;

    .line 270
    new-instance v0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->phoneListener:Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/ousha/voiceaccess/service/ListeningService;
    .locals 1

    .line 80
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->instance:Lcom/ousha/voiceaccess/service/ListeningService;

    return-object v0
.end method

.method public static final synthetic access$getPausedByUser$p(Lcom/ousha/voiceaccess/service/ListeningService;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    return p0
.end method

.method public static final synthetic access$getWasInCall$p(Lcom/ousha/voiceaccess/service/ListeningService;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->wasInCall:Z

    return p0
.end method

.method public static final synthetic access$setWasInCall$p(Lcom/ousha/voiceaccess/service/ListeningService;Z)V
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->wasInCall:Z

    return-void
.end method

.method private final acquireWakeLock()V
    .locals 3

    .line 785
    :try_start_0
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/os/PowerManager;

    .line 787
    const-string v1, "soutak:listening"

    const/4 v2, 0x1

    .line 786
    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    const/4 v1, 0x0

    .line 789
    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 790
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 791
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->wakeLock:Landroid/os/PowerManager$WakeLock;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 793
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    :goto_0
    return-void
.end method

.method private final batteryPct()I
    .locals 1

    .line 733
    :try_start_0
    const-string v0, "batterymanager"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.os.BatteryManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/os/BatteryManager;

    const/4 v0, 0x4

    .line 734
    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method private final batteryTempC()F
    .locals 3

    const/high16 v0, -0x40800000    # -1.0f

    .line 743
    :try_start_0
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    const/4 v1, -0x1

    if-eqz p0, :cond_0

    .line 744
    const-string v2, "temperature"

    invoke-virtual {p0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    if-gez v1, :cond_1

    goto :goto_0

    :cond_1
    int-to-float p0, v1

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p0, v0

    move v0, p0

    :catch_0
    :goto_0
    return v0
.end method

.method private final buildNotification(Z)Landroid/app/Notification;
    .locals 4

    .line 825
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    .line 826
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/ousha/voiceaccess/MainActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0xc000000

    const/4 v3, 0x0

    .line 824
    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 829
    new-instance v2, Landroidx/core/app/NotificationCompat$Builder;

    const-string v3, "soutak_listening"

    invoke-direct {v2, v0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v0, 0x10800a4

    .line 830
    invoke-virtual {v2, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 831
    const-string v2, "\u0635\u0648\u062a\u0643 \u0643\u0641\u0627\u064a\u0647"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 832
    const-string v2, "\u0628\u0633\u0645\u0639\u2026 \u0642\u0648\u0644 \u00ab\u064a\u0627 \u0628\u0637\u0644\u00bb"

    goto :goto_0

    :cond_0
    const-string v2, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0648\u0627\u0642\u0641"

    :goto_0
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 833
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 834
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 835
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSilent(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const-string v1, "setSilent(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 838
    const-string p1, "\u0625\u064a\u0642\u0627\u0641 \u0645\u0624\u0642\u062a"

    check-cast p1, Ljava/lang/CharSequence;

    .line 839
    const-string v1, "com.ousha.voiceaccess.action.PAUSE"

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->servicePendingIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    const v2, 0x1080023

    .line 837
    invoke-virtual {v0, v2, p1, v1}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    goto :goto_1

    .line 843
    :cond_1
    const-string p1, "\u062a\u0634\u063a\u064a\u0644"

    check-cast p1, Ljava/lang/CharSequence;

    .line 844
    const-string v1, "com.ousha.voiceaccess.action.RESUME"

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->servicePendingIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    const v2, 0x1080024

    .line 842
    invoke-virtual {v0, v2, p1, v1}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    .line 848
    :goto_1
    const-string p1, "\u0625\u064a\u0642\u0627\u0641"

    check-cast p1, Ljava/lang/CharSequence;

    .line 849
    const-string v1, "com.ousha.voiceaccess.action.STOP"

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->servicePendingIntent(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    const v1, 0x1080038

    .line 847
    invoke-virtual {v0, v1, p1, p0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    .line 851
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string p1, "build(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final createNotificationChannel()V
    .locals 4

    .line 810
    new-instance v0, Landroid/app/NotificationChannel;

    .line 811
    const-string v1, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0627\u0644\u0635\u0648\u062a\u064a"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    .line 810
    const-string v3, "soutak_listening"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 812
    const-string v1, "\u0625\u0634\u0639\u0627\u0631 \u062f\u0627\u0626\u0645 \u0644\u0644\u062a\u062d\u0643\u0645 \u0641\u064a \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 813
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v1, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/app/NotificationManager;

    .line 814
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method private final endSession()V
    .locals 20

    move-object/from16 v0, p0

    .line 757
    iget-wide v1, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionStartMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    return-void

    .line 758
    :cond_0
    new-instance v1, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;

    .line 759
    iget-wide v6, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionStartMs:J

    .line 760
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 761
    iget v10, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionBatteryStartPct:I

    .line 762
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->batteryPct()I

    move-result v11

    .line 763
    iget v12, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempStartC:F

    .line 764
    iget v13, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempPeakC:F

    .line 765
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->batteryTempC()F

    move-result v14

    .line 766
    iget-wide v3, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionLoadTimeMs:J

    move-wide v15, v3

    .line 768
    iget-wide v2, v0, Lcom/ousha/voiceaccess/service/ListeningService;->listenedMs:J

    long-to-float v2, v2

    const v3, 0x476a6000    # 60000.0f

    div-float v18, v2, v3

    .line 769
    iget-wide v4, v0, Lcom/ousha/voiceaccess/service/ListeningService;->idleMs:J

    long-to-float v2, v4

    div-float v19, v2, v3

    const/16 v17, 0x2

    move-object v5, v1

    .line 758
    invoke-direct/range {v5 .. v19}, Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;-><init>(JJIIFFFJIFF)V

    .line 772
    :try_start_0
    sget-object v2, Lcom/ousha/voiceaccess/data/SessionLog;->INSTANCE:Lcom/ousha/voiceaccess/data/SessionLog;

    invoke-virtual/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3, v1}, Lcom/ousha/voiceaccess/data/SessionLog;->appendSession(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/EngineStats$SessionStats;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-wide/16 v1, 0x0

    .line 778
    iput-wide v1, v0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionStartMs:J

    return-void
.end method

.method private final fixBufferAppend([SI)V
    .locals 6

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const v1, 0x75300

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-short v1, p1, v0

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v3, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    const/4 v4, 0x1

    :cond_1
    iget-boolean v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-eqz v2, :cond_2

    const/4 v4, 0x2

    :cond_2
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Aligner109;->isCallActive(Landroid/content/Context;)Z

    move-result v3

    sput-boolean v3, Lcom/ousha/voiceaccess/fix/Aligner109;->callActive:Z

    invoke-static {v0, v1, v4, p1, p2}, Lcom/ousha/voiceaccess/fix/StreamAligner;->onAudio(Lcom/ousha/voiceaccess/engine/TinyAsrEngine;Lcom/ousha/voiceaccess/engine/RegistryMatcher;I[SI)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const-string v1, "\u0000LATCH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    sget-object v3, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    const/4 v4, 0x0

    sput-object v4, Lcom/ousha/voiceaccess/fix/Aligner109;->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private final fixBufferAppendIfStarted([S)V
    .locals 2

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastReadCount:I

    invoke-direct {p0, p1, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V

    :cond_0
    return-void
.end method

.method private final fixCheckRecorder(Landroid/media/AudioRecord;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v1

    const-string v2, "SoutakFix"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AudioRecord state="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " recordingState="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v0, "\u0627\u0644\u0645\u0627\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0645\u0627 \u0627\u0634\u062a\u063a\u0644\u0634 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0645\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private final fixClearEchoState()V
    .locals 1

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/EnergyGate;->reset()V

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void
.end method

.method private final fixFeedback(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final fixMaybeFlushUtterance(J)V
    .locals 9

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastSpeechMs:J

    sub-long v2, p1, v0

    const-wide/16 v4, 0x2bc

    cmp-long v0, v2, v4

    if-ltz v0, :cond_2

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v0, v1, :flush_ok

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x190

    cmp-long v0, v0, v2

    if-gez v0, :flush_ok

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void

    :flush_ok
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S

    move-result-object v0

    move-object v8, v0

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    array-length v1, v0

    const/16 v2, 0x1f40

    if-ge v1, v2, :cond_0

    const-string v1, "SoutakFix"

    const-string v2, "utterance too short, dropped"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    invoke-static {v1, v8, v2}, Lcom/ousha/voiceaccess/fix/TinyAsrFallback;->transcribeBest(Lcom/ousha/voiceaccess/engine/TinyAsrEngine;[SLcom/ousha/voiceaccess/engine/RegistryMatcher;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoutakFix"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "utterance decoded: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v1, v2, :cond_1

    invoke-static {v0}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->adapt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    if-eqz v2, :cond_1

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixWakeMatch(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WAKE_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    invoke-direct {p0, v0, p1, p2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WAKE_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/SoutakService;->getRouter()Lcom/ousha/voiceaccess/service/CommandRouter;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fix112_noclear2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/Fix112;->noteRouted(Ljava/lang/String;)V

    :fix112_noclear2

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void

    :cond_1
    const/4 v3, 0x0

    invoke-direct {p0, v0, p1, p2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V

    :cond_2
    return-void
.end method

.method private final fixMaybeResetStream()V
    .locals 6

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/EnergyGate;->getWasFeeding()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastResetMs:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastResetMs:J

    return-void

    :cond_0
    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    :cond_1
    return-void
.end method

.method private final fixOnForegroundFailed(Ljava/lang/Exception;)V
    .locals 3

    const-string v0, "SoutakFix"

    const-string v1, "startForeground REFUSED"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->updateNotification(Z)V

    sget-object v1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->setListening(Z)V

    const-string v2, "\u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0645\u0627 \u0628\u062f\u0623\u0634 \u2014 \u0627\u0641\u062a\u062d \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0648\u062f\u0648\u0633 \u00ab\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639\u00bb"

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_0
    const-string v1, "SoutakFix"

    const-string v2, "stopSelf after foreground failure"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->markRefused()V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void
.end method

.method private final fixResetStream()V
    .locals 2

    invoke-static {}, Lcom/ousha/voiceaccess/fix/StreamAligner;->reset()V

    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->startStream()Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastResetMs:J

    const-string v0, "SoutakFix"

    const-string v1, "recognizer stream reset"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "SoutakFix"

    const-string p0, "stream reset failed"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final fixStartForeground(Z)Z
    .locals 3

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const-string v1, "SoutakFix"

    const-string v2, "foreground refused: RECORD_AUDIO not granted"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "\u0627\u062f\u0651\u0649 \u0635\u0644\u0627\u062d\u064a\u0629 \u0627\u0644\u0645\u0627\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0645\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0627\u0644\u0623\u0648\u0644 \u0648\u0628\u0639\u062f\u064a\u0646 \u0634\u063a\u0651\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->markRefused()V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    const/4 v0, 0x0

    return v0

    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/ListeningService;->buildNotification(Z)Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x3e9

    const/16 v2, 0x80

    invoke-virtual {p0, v1, v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->startForeground(ILandroid/app/Notification;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "SoutakFix"

    const-string v1, "startForeground OK (microphone FGS)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixOnForegroundFailed(Ljava/lang/Exception;)V

    const/4 v0, 0x0

    return v0
.end method

.method private final fixWakeMatch(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 6

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->matchAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WAKE_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    invoke-static {p1, v0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->wakeMatch(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v0

    return-object v0
.end method

.method private final fixWriteListeningEnabled(Z)V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "listening_enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "SoutakFix"

    const-string v1, "listening_enabled written"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "SoutakFix"

    const-string v2, "listening_enabled write failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final flushUtterance()V
    .locals 6

    .line 709
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 710
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S

    move-result-object v0

    .line 711
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 712
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;

    if-nez v1, :cond_1

    return-void

    .line 714
    :cond_1
    :try_start_0
    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/fix/ArabicDictation;->transcribe([S)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 716
    :catch_0
    const-string v0, ""

    .line 718
    :goto_0
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 719
    :cond_2
    sget-object v1, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 722
    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "\u0648\u0642\u0641 \u0627\u0644\u0643\u062a\u0627\u0628"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 723
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopDictation()V

    return-void

    .line 726
    :cond_3
    sget-object p0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p0

    if-eqz p0, :cond_4

    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v5, v4, v5}, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;-><init>(Ljava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    :cond_4
    return-void
.end method

.method private final getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->clipPlayer$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ousha/voiceaccess/service/ClipPlayer;

    return-object p0
.end method

.method private static synthetic getPhoneListener$annotations()V
    .locals 0

    return-void
.end method

.method private final handleDictationChunk([SIJ)V
    .locals 3

    .line 696
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const v1, 0x75300

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 697
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    aget-short v2, p1, v0

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 699
    :cond_0
    iput-wide p3, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utteranceSpeechMs:J

    return-void
.end method

.method private final handleDictationSilence(J)V
    .locals 2

    .line 703
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utteranceSpeechMs:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x3e8

    cmp-long p1, p1, v0

    if-lez p1, :cond_0

    .line 704
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->flushUtterance()V

    :cond_0
    return-void
.end method

.method private final handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V
    .locals 5

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/EchoGuard;->isEchoOnly(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 579
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledAt:J

    sub-long v0, p2, v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    return-void

    .line 580
    :cond_1
    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    .line 581
    iput-wide p2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledAt:J

    .line 582
    iput-wide p2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastHeardMs:J

    .line 584
    invoke-static {p1}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->adapt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 585
    sget-object p3, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p3}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p3

    if-eqz p3, :cond_2

    invoke-virtual {p3, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->setHeard(Ljava/lang/String;)V

    .line 586
    :cond_2
    if-eqz p4, :cond_2b

    move-object p1, p4

    const-string v0, "ma_fahemtesh"

    const/4 p3, 0x0

    goto/16 :cond_a

    :cond_2b
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    const/4 p3, 0x0

    if-nez p1, :cond_3

    const-string p1, "matcher"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, p3

    :cond_3
    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p1

    .line 587
    const-string v0, "ma_fahemtesh"

    if-nez p1, :cond_a

    .line 588
    move-object v1, p2

    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object p2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne p1, p2, :cond_9

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/EchoGuard;->isEchoOnly(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->onCommandMiss()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_6

    sget-object p1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string p2, "\u0639\u064a\u062f \u062a\u0627\u0646\u064a\u061f"

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_4
    sget-object p1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->hintText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    :cond_5
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void

    :cond_6
    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V

    .line 589
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 590
    sget-object p1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    if-eqz p1, :cond_7

    const-string p2, "\u0645\u0627 \u0641\u0647\u0645\u062a\u0634"

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 591
    :cond_7
    sget-object p1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->hintText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    .line 592
    :cond_8
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    :cond_9
    return-void

    .line 600
    :cond_a
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WAKE_"

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v1, v2, v4, v3, p3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 601
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    if-nez v1, :cond_b

    const-string v1, "taughtStore"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, p3

    :cond_b
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/data/TaughtStore;->findLearned(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object p3

    :cond_c
    const-string v1, "WAKE_BATAL"

    invoke-static {p3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_0

    .line 609
    :cond_d
    iget-object p3, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-eq p3, v1, :cond_e

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/Fix112;->allowInWake(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    return-void

    .line 614
    :cond_e
    sget-object p3, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p3}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p3

    if-nez p3, :cond_f

    .line 616
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 617
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void

    .line 620
    :cond_f
    invoke-virtual {p3}, Lcom/ousha/voiceaccess/service/SoutakService;->getRouter()Lcom/ousha/voiceaccess/service/CommandRouter;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :fix112_noclear

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/Fix112;->noteRouted(Ljava/lang/String;)V

    :fix112_noclear

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V

    .line 621
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void

    .line 603
    :cond_10
    :goto_0
    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->onWake()V

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;

    move-result-object p1

    const-string p2, "jahez"

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 604
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    .line 605
    iput-boolean v4, p0, Lcom/ousha/voiceaccess/service/ListeningService;->repeatPromptPlayed:Z

    .line 606
    sget-object p0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p0

    if-eqz p0, :cond_11

    const-string p1, "\u062c\u0627\u0647\u0632"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method private final highPassFilter([SI)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 567
    aget-short v1, p1, v0

    .line 568
    iget-short v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->hpPrevX:S

    sub-int v2, v1, v2

    int-to-float v2, v2

    const v3, 0x3f7ae148    # 0.98f

    iget v4, p0, Lcom/ousha/voiceaccess/service/ListeningService;->hpPrevY:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    float-to-int v2, v2

    const/16 v3, -0x8000

    const/16 v4, 0x7fff

    .line 569
    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    int-to-short v2, v2

    .line 570
    iput-short v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->hpPrevX:S

    int-to-float v1, v2

    .line 571
    iput v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->hpPrevY:F

    .line 572
    aput-short v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final listenLoop()V
    .locals 20

    move-object/from16 v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 429
    :try_start_0
    sget-object v0, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v0, v4}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 430
    const-string v4, "focus_mode"

    const/4 v5, 0x1

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 431
    const-string v6, "high_pass_300hz"

    invoke-interface {v0, v6, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v4, :cond_0

    const/4 v4, 0x6

    goto :goto_0

    :cond_0
    const/4 v4, 0x7

    :goto_0
    move v8, v4

    .line 435
    iget-object v4, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v4}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded()Z

    move-result v4

    if-nez v4, :cond_4

    .line 436
    iget-object v4, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    const-string v9, "getApplicationContext(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->load(Landroid/content/Context;)Z

    move-result v4

    .line 437
    iget-object v7, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v7}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->getLoadTimeMs()J

    move-result-wide v9

    iput-wide v9, v1, Lcom/ousha/voiceaccess/service/ListeningService;->sessionLoadTimeMs:J

    if-nez v4, :cond_4

    .line 439
    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v4, "\u0646\u0645\u0648\u0630\u062c \u0627\u0644\u0633\u0645\u0639 \u0645\u0634 \u0631\u0627\u0636\u064a \u064a\u062a\u062d\u0645\u0651\u0644"

    invoke-virtual {v0, v4}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_c
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 540
    :cond_1
    :try_start_1
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 545
    :catch_0
    :try_start_2
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 549
    :catch_1
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->releaseWakeLock()V

    .line 550
    iget-boolean v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-nez v0, :cond_2

    iget-boolean v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    if-eqz v0, :cond_3

    .line 553
    :cond_2
    iput-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    .line 554
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void

    .line 443
    :cond_4
    :try_start_3
    iget-object v4, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v4}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->startStream()Z

    const/16 v4, 0x10

    const/4 v7, 0x2

    const/16 v9, 0x3e80

    .line 445
    invoke-static {v9, v4, v7}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v4

    .line 448
    new-instance v13, Landroid/media/AudioRecord;

    .line 450
    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/16 v9, 0x3e80

    const/16 v10, 0x10

    const/4 v11, 0x2

    move-object v7, v13

    .line 448
    invoke-direct/range {v7 .. v12}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_c
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 452
    :try_start_4
    invoke-virtual {v13}, Landroid/media/AudioRecord;->startRecording()V

    invoke-static {v13}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->attachEffects(Landroid/media/AudioRecord;)V

    invoke-direct {v1, v13}, Lcom/ousha/voiceaccess/service/ListeningService;->fixCheckRecorder(Landroid/media/AudioRecord;)Z

    move-result v14

    if-nez v14, :cond_5

    new-instance v14, Ljava/lang/IllegalStateException;

    const-string v15, "AudioRecord not recording after startRecording"

    invoke-direct {v14, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v14

    .line 453
    :cond_5
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->acquireWakeLock()V

    const/16 v3, 0x640

    .line 455
    new-array v4, v3, [S

    .line 457
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    move v9, v5

    .line 458
    :cond_6
    :goto_1
    iget-boolean v10, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v10, :cond_18

    .line 459
    invoke-virtual {v13, v4, v2, v3}, Landroid/media/AudioRecord;->read([SII)I

    move-result v10

    if-lez v10, :cond_6

    iput v10, v1, Lcom/ousha/voiceaccess/service/ListeningService;->fixLastReadCount:I

    if-eqz v6, :cond_7

    .line 461
    invoke-direct {v1, v4, v10}, Lcom/ousha/voiceaccess/service/ListeningService;->highPassFilter([SI)V

    .line 464
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long v14, v11, v7

    const-wide/16 v16, 0x7530

    cmp-long v14, v14, v16

    if-lez v14, :cond_a

    .line 467
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->batteryTempC()F

    move-result v7

    const/4 v8, 0x0

    cmpl-float v14, v7, v8

    if-lez v14, :cond_9

    .line 468
    iget v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempPeakC:F

    cmpg-float v8, v14, v8

    if-ltz v8, :cond_8

    cmpl-float v8, v7, v14

    if-lez v8, :cond_9

    .line 469
    :cond_8
    iput v7, v1, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempPeakC:F

    :cond_9
    move-wide v7, v11

    .line 473
    :cond_a
    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->isMuted()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->noteMutedFrame()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixClearEchoState()V

    :cond_b
    move v9, v5

    goto :goto_4

    :cond_c
    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->consumeUnmute()Z

    move-result v14

    if-eqz v14, :cond_d

    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixClearEchoState()V

    move v9, v5

    :cond_d
    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeResetStream()V

    iget-object v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    invoke-virtual {v14, v4, v10}, Lcom/ousha/voiceaccess/engine/EnergyGate;->process([SI)Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;

    move-result-object v14

    .line 474
    sget-object v15, Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;->FEED:Lcom/ousha/voiceaccess/engine/EnergyGate$GateDecision;

    const/16 v3, 0x64

    if-ne v14, v15, :cond_12

    .line 475
    iget-wide v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listenedMs:J

    int-to-long v2, v3

    add-long/2addr v14, v2

    iput-wide v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listenedMs:J

    .line 476
    iput-wide v11, v1, Lcom/ousha/voiceaccess/service/ListeningService;->lastSpeechMs:J

    if-eqz v9, :cond_10

    .line 480
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->gate:Lcom/ousha/voiceaccess/engine/EnergyGate;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/EnergyGate;->drainPreRoll()[S

    move-result-object v2

    .line 481
    array-length v3, v2

    if-nez v3, :cond_e

    move v3, v5

    goto :goto_2

    :cond_e
    const/4 v3, 0x0

    :goto_2
    xor-int/2addr v3, v5

    if-eqz v3, :cond_f

    array-length v9, v2

    invoke-direct {v1, v2, v9}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V

    :cond_f
    const/4 v9, 0x0

    .line 484
    :cond_10
    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-eqz v2, :cond_11

    .line 485
    invoke-direct {v1, v4, v10, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->handleDictationChunk([SIJ)V

    goto :goto_4

    .line 486
    :cond_11
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded()Z

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v2, :cond_14

    .line 491
    :try_start_5
    invoke-direct {v1, v4, v10}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_4

    .line 499
    :cond_12
    :try_start_6
    iget-wide v9, v1, Lcom/ousha/voiceaccess/service/ListeningService;->idleMs:J

    int-to-long v2, v3

    add-long/2addr v9, v2

    iput-wide v9, v1, Lcom/ousha/voiceaccess/service/ListeningService;->idleMs:J

    .line 501
    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-eqz v2, :cond_13

    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->handleDictationSilence(J)V

    goto :goto_3

    :cond_13
    invoke-direct {v1, v4}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppendIfStarted([S)V

    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeFlushUtterance(J)V

    :goto_3
    move v9, v5

    .line 505
    :catch_2
    :cond_14
    :goto_4
    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-nez v2, :cond_16

    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v3, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->COMMAND:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v2, v3, :cond_16

    .line 506
    iget-wide v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->lastHeardMs:J

    sub-long v14, v11, v2

    const-wide/16 v18, 0x2710

    cmp-long v10, v14, v18

    if-lez v10, :cond_15

    .line 507
    sget-object v2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-static {}, Lcom/ousha/voiceaccess/fix/EchoGuard;->resetCommand()V

    invoke-direct {v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    goto :goto_5

    :cond_15
    sub-long v2, v11, v2

    const-wide/16 v14, 0x1770

    cmp-long v2, v2, v14

    if-lez v2, :cond_16

    .line 508
    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->repeatPromptPlayed:Z

    if-nez v2, :cond_16

    .line 509
    iput-boolean v5, v1, Lcom/ousha/voiceaccess/service/ListeningService;->repeatPromptPlayed:Z

    .line 510
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getClipPlayer()Lcom/ousha/voiceaccess/service/ClipPlayer;

    move-result-object v2

    const-string v3, "eid_tani"

    invoke-virtual {v2, v3}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 511
    sget-object v2, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v2

    if-eqz v2, :cond_16

    const-string v3, "\u0639\u064a\u062f \u062a\u0627\u0646\u064a\u061f"

    invoke-virtual {v2, v3}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 515
    :cond_16
    :goto_5
    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-nez v2, :cond_17

    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v3, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v2, v3, :cond_17

    .line 516
    const-string v2, "timeout_after_no_speech"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 517
    iget-wide v14, v1, Lcom/ousha/voiceaccess/service/ListeningService;->lastSpeechMs:J

    sub-long/2addr v11, v14

    cmp-long v2, v11, v16

    if-lez v2, :cond_17

    .line 519
    iput-boolean v5, v1, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    .line 520
    iput-boolean v3, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    .line 521
    iput-boolean v5, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_6

    :cond_17
    const/4 v2, 0x0

    const/16 v3, 0x640

    goto/16 :goto_1

    .line 530
    :cond_18
    :goto_6
    :try_start_7
    invoke-virtual {v13}, Landroid/media/AudioRecord;->stop()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 535
    :catch_3
    :try_start_8
    invoke-virtual {v13}, Landroid/media/AudioRecord;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    .line 540
    :catch_4
    :try_start_9
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    .line 545
    :catch_5
    :try_start_a
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->release()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    .line 549
    :catch_6
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->releaseWakeLock()V

    .line 550
    iget-boolean v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-nez v0, :cond_19

    iget-boolean v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    if-eqz v0, :cond_21

    :cond_19
    const/4 v2, 0x0

    .line 553
    iput-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    .line 554
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    :goto_7
    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a

    :catchall_0
    move-exception v0

    move-object v3, v13

    goto :goto_8

    :catch_7
    move-object v3, v13

    goto :goto_9

    :catchall_1
    move-exception v0

    :goto_8
    if-eqz v3, :cond_1a

    .line 530
    :try_start_b
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8

    :catch_8
    :cond_1a
    if-eqz v3, :cond_1b

    .line 535
    :try_start_c
    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    .line 540
    :catch_9
    :cond_1b
    :try_start_d
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_a

    .line 545
    :catch_a
    :try_start_e
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->release()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_b

    .line 549
    :catch_b
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->releaseWakeLock()V

    .line 550
    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-nez v2, :cond_1c

    iget-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    if-eqz v2, :cond_1d

    :cond_1c
    const/4 v2, 0x0

    .line 553
    iput-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    .line 554
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;

    invoke-direct {v3, v1}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1d
    throw v0

    :catch_c
    :goto_9
    if-eqz v3, :cond_1e

    .line 530
    :try_start_f
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_d

    :catch_d
    :cond_1e
    if-eqz v3, :cond_1f

    .line 535
    :try_start_10
    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_e

    .line 540
    :catch_e
    :cond_1f
    :try_start_11
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_f

    .line 545
    :catch_f
    :try_start_12
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->release()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_10

    .line 549
    :catch_10
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/ListeningService;->releaseWakeLock()V

    .line 550
    iget-boolean v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-nez v0, :cond_20

    iget-boolean v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    if-eqz v0, :cond_21

    :cond_20
    const/4 v2, 0x0

    .line 553
    iput-boolean v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->stoppedByTimeout:Z

    .line 554
    iget-object v0, v1, Lcom/ousha/voiceaccess/service/ListeningService;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda4;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    goto :goto_7

    :cond_21
    :goto_a
    return-void
.end method

.method private static final listenLoop$lambda$3(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 555
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    .line 556
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->updateNotification(Z)V

    .line 557
    sget-object p0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->setListening(Z)V

    :cond_0
    return-void
.end method

.method private final releaseWakeLock()V
    .locals 1

    .line 799
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 803
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    return-void
.end method

.method private static final resumeListening$lambda$1(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 400
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->listenLoop()V

    return-void
.end method

.method private final servicePendingIntent(Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 2

    .line 818
    new-instance v0, Landroid/content/Intent;

    check-cast p0, Landroid/content/Context;

    const-class v1, Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "setAction(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v1, 0xc000000

    .line 820
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    const-string p1, "getService(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private static final startDictation$lambda$5(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 646
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->stopStream()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 651
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 656
    :catch_1
    :try_start_2
    new-instance v0, Lcom/ousha/voiceaccess/fix/ArabicDictation;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/fix/ArabicDictation;-><init>()V

    .line 657
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/fix/ArabicDictation;->load(Landroid/content/Context;)Z

    .line 658
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    :catch_2
    const/4 v0, 0x0

    .line 660
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;

    const/4 v0, 0x0

    .line 661
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    .line 662
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private static final startDictation$lambda$5$lambda$4()V
    .locals 2

    .line 663
    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "\u0627\u0644\u0625\u0645\u0644\u0627\u0621 \u0645\u0634 \u0631\u0627\u0636\u064a \u064a\u062a\u062d\u0645\u0651\u0644"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private final startForegroundNotification(Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixStartForeground(Z)Z

    return-void
.end method

.method private static final stopDictation$lambda$6(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 677
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/fix/ArabicDictation;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 681
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;

    .line 683
    :try_start_1
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_1

    .line 684
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->load(Landroid/content/Context;)Z

    .line 685
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->getLoadTimeMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionLoadTimeMs:J

    .line 686
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->startStream()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method private final updateNotification(Z)V
    .locals 2

    .line 869
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/NotificationManager;

    .line 870
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/ListeningService;->buildNotification(Z)Landroid/app/Notification;

    move-result-object p0

    const/16 p1, 0x3e9

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()V
    .locals 7

    .line 295
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 296
    sput-object p0, Lcom/ousha/voiceaccess/service/ListeningService;->instance:Lcom/ousha/voiceaccess/service/ListeningService;

    .line 297
    new-instance v0, Lcom/ousha/voiceaccess/data/TaughtStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/data/TaughtStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    .line 302
    sget-object v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->Companion:Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    const/4 v3, 0x0

    const-string v4, "taughtStore"

    if-nez v2, :cond_0

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_0
    check-cast v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

    invoke-virtual {v0, v1, v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;->fromAssets(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    move-result-object v0

    if-nez v0, :cond_2

    .line 303
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    .line 304
    new-instance v2, Ljava/io/ByteArrayInputStream;

    const-string v5, "{\"proven\":[]}"

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    const-string v6, "getBytes(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v2, Ljava/io/InputStream;

    .line 305
    iget-object v5, p0, Lcom/ousha/voiceaccess/service/ListeningService;->taughtStore:Lcom/ousha/voiceaccess/data/TaughtStore;

    if-nez v5, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v3, v5

    :goto_0
    check-cast v3, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

    .line 303
    invoke-direct {v0, v2, v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;-><init>(Ljava/io/InputStream;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)V

    .line 302
    :cond_2
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    .line 307
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->createNotificationChannel()V

    .line 308
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->screenReceiver:Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;

    check-cast v0, Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 309
    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 310
    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 311
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 308
    invoke-virtual {p0, v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 312
    const-string v0, "android.permission.READ_PHONE_STATE"

    invoke-static {v1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    .line 316
    :try_start_0
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.telephony.TelephonyManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 318
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->phoneListener:Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;

    check-cast p0, Landroid/telephony/PhoneStateListener;

    const/16 v1, 0x20

    invoke-virtual {v0, p0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 354
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->onServiceDestroy(Landroid/content/Context;Z)V

    .line 356
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->screenReceiver:Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;

    check-cast v0, Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    .line 361
    :try_start_1
    const-string v1, "phone"

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.telephony.TelephonyManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 363
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->phoneListener:Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;

    check-cast v2, Landroid/telephony/PhoneStateListener;

    invoke-virtual {v1, v2, v0}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 367
    :catch_1
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    .line 368
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->loopThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V

    .line 369
    :cond_0
    iget-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->endSession()V

    .line 370
    :cond_1
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->instance:Lcom/ousha/voiceaccess/service/ListeningService;

    if-ne v0, p0, :cond_2

    const/4 p0, 0x0

    sput-object p0, Lcom/ousha/voiceaccess/service/ListeningService;->instance:Lcom/ousha/voiceaccess/service/ListeningService;

    :cond_2
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "SoutakFix"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onStartCommand action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "com.ousha.voiceaccess.action.STOP"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->cancelRestart(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopListening()V

    const/4 v0, 0x2

    return v0

    :cond_1
    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixStartForeground(Z)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v0, 0x2

    return v0

    :cond_2
    const-string v1, "com.ousha.voiceaccess.action.START_DICTATION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->startDictation()V

    goto :goto_1

    :cond_3
    const-string v1, "com.ousha.voiceaccess.action.STOP_DICTATION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopDictation()V

    goto :goto_1

    :cond_4
    const-string v1, "com.ousha.voiceaccess.action.PAUSE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V

    goto :goto_1

    :cond_5
    const-string v1, "com.ousha.voiceaccess.action.TOGGLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v1, :cond_6

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V

    goto :goto_1

    :cond_6
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->setPaused(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V

    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->pausedByUser:Z

    invoke-static {p0, v0, v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->onTaskRemoved(Landroid/content/Context;ZZ)V

    return-void
.end method

.method public final pauseListening()V
    .locals 4

    const-string v1, "SoutakFix"

    const-string v2, "pauseListening"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 405
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    .line 406
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->loopThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V

    :cond_0
    const/4 v1, 0x0

    .line 407
    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->loopThread:Ljava/lang/Thread;

    .line 408
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->updateNotification(Z)V

    .line 409
    sget-object p0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->setListening(Z)V

    :cond_1
    return-void
.end method

.method public final resumeListening()V
    .locals 4

    .line 377
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-eqz v0, :cond_0

    const-string v1, "SoutakFix"

    const-string v2, "resume refused: already listening"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->startForegroundNotification(Z)V

    return-void

    .line 378
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    const-string v1, "SoutakFix"

    const-string v2, "resume refused: RECORD_AUDIO not granted"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "\u0627\u062f\u0651\u0649 \u0635\u0644\u0627\u062d\u064a\u0629 \u0627\u0644\u0645\u0627\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0645\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0627\u0644\u0623\u0648\u0644 \u0648\u0628\u0639\u062f\u064a\u0646 \u0634\u063a\u0651\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixFeedback(Ljava/lang/String;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->markRefused()V

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void

    .line 383
    :cond_1
    iget-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionStartMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 384
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionStartMs:J

    .line 385
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->batteryPct()I

    move-result v0

    iput v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionBatteryStartPct:I

    .line 386
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->batteryTempC()F

    move-result v0

    iput v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempStartC:F

    .line 387
    iput v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->sessionTempPeakC:F

    .line 388
    iput-wide v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listenedMs:J

    .line 389
    iput-wide v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->idleMs:J

    :cond_2
    const/4 v0, 0x1

    .line 391
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    .line 392
    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    .line 393
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastSpeechMs:J

    .line 394
    iput-wide v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastHeardMs:J

    const/4 v1, 0x0

    .line 395
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->repeatPromptPlayed:Z

    .line 396
    iput-short v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->hpPrevX:S

    const/4 v1, 0x0

    .line 397
    iput v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->hpPrevY:F

    .line 398
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->startForegroundNotification(Z)V

    iget-boolean v3, p0, Lcom/ousha/voiceaccess/service/ListeningService;->listening:Z

    if-nez v3, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixWriteListeningEnabled(Z)V

    .line 399
    sget-object v1, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->setListening(Z)V

    .line 400
    :cond_4
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda1;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    const-string v2, "soutak-listen"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->loopThread:Ljava/lang/Thread;

    return-void
.end method

.method public final startDictation()V
    .locals 2

    .line 632
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-eqz v0, :cond_0

    return-void

    .line 633
    :cond_0
    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 634
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_4

    if-eqz v0, :cond_2

    .line 636
    const-string p0, "\u0645\u0641\u064a\u0634 \u062e\u0627\u0646\u0629 \u0643\u062a\u0627\u0628\u0629 \u0645\u0641\u062a\u0648\u062d\u0629"

    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_2
    if-eqz v0, :cond_3

    .line 637
    const-string p0, "\u062f\u0648\u0633 \u0639\u0644\u0649 \u062e\u0627\u0646\u0629 \u0627\u0644\u0643\u062a\u0627\u0628\u0629 \u0627\u0644\u0623\u0648\u0644 \u0648\u0628\u0639\u062f\u064a\u0646 \u0642\u0648\u0644 \u00ab\u0627\u0628\u062f\u0623 \u0627\u0644\u0643\u062a\u0627\u0628\u0629\u00bb"

    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    :cond_3
    return-void

    .line 640
    :cond_4
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFocusFrame(Lcom/ousha/voiceaccess/service/ScreenNode;)V

    const/4 v0, 0x1

    .line 641
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    .line 642
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const-wide/16 v0, 0x0

    .line 643
    iput-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utteranceSpeechMs:J

    .line 644
    new-instance v0, Ljava/lang/Thread;

    .line 666
    new-instance v1, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda3;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    const-string p0, "soutak-dictation-load"

    .line 644
    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 666
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final stopDictation()V
    .locals 2

    .line 671
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->arabicDictation:Lcom/ousha/voiceaccess/fix/ArabicDictation;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 672
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->dictationActive:Z

    .line 673
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->flushUtterance()V

    .line 674
    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFocusFrame()V

    .line 675
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    .line 691
    new-instance v1, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/ListeningService$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/service/ListeningService;)V

    const-string p0, "soutak-dictation-unload"

    .line 675
    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 691
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final stopListening()V
    .locals 2

    const-string v0, "SoutakFix"

    const-string v1, "stopListening (user intent: listening_enabled=false)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixWriteListeningEnabled(Z)V

    .line 414
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V

    .line 415
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->endSession()V

    const/4 v0, 0x1

    .line 417
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopForeground(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 421
    :catch_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopSelf()V

    return-void
.end method
