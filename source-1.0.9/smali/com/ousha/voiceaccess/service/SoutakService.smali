.class public final Lcom/ousha/voiceaccess/service/SoutakService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "SoutakService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/service/SoutakService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0018\u0000 32\u00020\u0001:\u00013B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0008J\u0010\u0010\u001f\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0008H\u0002J\u0012\u0010 \u001a\u00020!2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0016J\u0008\u0010$\u001a\u00020!H\u0016J\u0008\u0010%\u001a\u00020!H\u0016J\u0008\u0010&\u001a\u00020!H\u0014J\u0010\u0010\'\u001a\u00020\u001d2\u0006\u0010(\u001a\u00020)H\u0002J\u0006\u0010*\u001a\u00020!J\u0008\u0010+\u001a\u00020!H\u0002J\u0008\u0010,\u001a\u00020!H\u0002J\u000e\u0010-\u001a\u00020!2\u0006\u0010.\u001a\u00020)J\u000e\u0010/\u001a\u00020!2\u0006\u00100\u001a\u00020\u001dJ\u000e\u00101\u001a\u00020!2\u0006\u0010.\u001a\u00020)J\u000e\u00102\u001a\u00020!2\u0006\u0010.\u001a\u00020)R\u001e\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0004@BX\u0086.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\"\u0010\t\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0003\u001a\u00020\u000e@BX\u0086.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0015\u001a\u00020\u00142\u0006\u0010\u0003\u001a\u00020\u0014@BX\u0086.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u001e\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0003\u001a\u00020\u0018@BX\u0086.\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\u00a8\u00064"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/SoutakService;",
        "Landroid/accessibilityservice/AccessibilityService;",
        "()V",
        "<set-?>",
        "Lcom/ousha/voiceaccess/service/ActionDispatcher;",
        "dispatcher",
        "getDispatcher",
        "()Lcom/ousha/voiceaccess/service/ActionDispatcher;",
        "Lcom/ousha/voiceaccess/service/ServiceAction;",
        "lastAction",
        "getLastAction",
        "()Lcom/ousha/voiceaccess/service/ServiceAction;",
        "mainHandler",
        "Landroid/os/Handler;",
        "Lcom/ousha/voiceaccess/service/OverlayManager;",
        "overlays",
        "getOverlays",
        "()Lcom/ousha/voiceaccess/service/OverlayManager;",
        "refreshRunnable",
        "Ljava/lang/Runnable;",
        "Lcom/ousha/voiceaccess/service/CommandRouter;",
        "router",
        "getRouter",
        "()Lcom/ousha/voiceaccess/service/CommandRouter;",
        "Lcom/ousha/voiceaccess/service/ScreenReader;",
        "screenReader",
        "getScreenReader",
        "()Lcom/ousha/voiceaccess/service/ScreenReader;",
        "dispatch",
        "",
        "action",
        "dispatchNow",
        "onAccessibilityEvent",
        "",
        "event",
        "Landroid/view/accessibility/AccessibilityEvent;",
        "onDestroy",
        "onInterrupt",
        "onServiceConnected",
        "openOurScreen",
        "className",
        "",
        "refreshScreenNow",
        "registerAccessibilityButtonCallback",
        "scheduleRefresh",
        "setHeard",
        "text",
        "setListening",
        "active",
        "showFeedback",
        "showHint",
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
.field public static final Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

.field private static volatile instance:Lcom/ousha/voiceaccess/service/SoutakService;


# instance fields
.field private dispatcher:Lcom/ousha/voiceaccess/service/ActionDispatcher;

.field private lastAction:Lcom/ousha/voiceaccess/service/ServiceAction;

.field private final mainHandler:Landroid/os/Handler;

.field private overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

.field private final refreshRunnable:Ljava/lang/Runnable;

.field private router:Lcom/ousha/voiceaccess/service/CommandRouter;

.field private screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;


# direct methods
.method public static synthetic $r8$lambda$W9pFQsr8cZ4aRO3oR10lyajccvM(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch$lambda$1(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XaulJgbxWI-XO5ppW92YZMuXW4M(Lcom/ousha/voiceaccess/service/SoutakService;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->refreshRunnable$lambda$0(Lcom/ousha/voiceaccess/service/SoutakService;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 129
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 138
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->mainHandler:Landroid/os/Handler;

    .line 153
    new-instance v0, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/service/SoutakService;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->refreshRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/ousha/voiceaccess/service/SoutakService;
    .locals 1

    .line 129
    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->instance:Lcom/ousha/voiceaccess/service/SoutakService;

    return-object v0
.end method

.method private static final dispatch$lambda$1(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    const-string v0, "$result"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$action"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$latch"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 264
    :try_start_0
    invoke-direct {p1, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchNow(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p1

    iput-boolean p1, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw p0
.end method

.method private final dispatchNow(Lcom/ousha/voiceaccess/service/ServiceAction;)Z
    .locals 6

    .line 275
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;->getNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->clickNumber(I)Z

    move-result v0

    goto/16 :goto_1

    .line 276
    :cond_0
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;->getNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->longClickNumber(I)Z

    move-result v0

    goto/16 :goto_1

    .line 277
    :cond_1
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$ClickLabel;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$ClickLabel;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickLabel;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->clickLabel(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 278
    :cond_2
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickLabel;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickLabel;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickLabel;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->longClickLabel(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 279
    :cond_3
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$TapPoint;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$TapPoint;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$TapPoint;->getX()I

    move-result v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$TapPoint;->getY()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->tapPoint(II)Z

    move-result v0

    goto/16 :goto_1

    .line 280
    :cond_4
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$LongPressPoint;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$LongPressPoint;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongPressPoint;->getX()I

    move-result v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongPressPoint;->getY()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->longPressPoint(II)Z

    move-result v0

    goto/16 :goto_1

    .line 281
    :cond_5
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;->getNodeNumber()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;->getDirection()Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;->getToEnd()Z

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->scroll(Ljava/lang/Integer;Lcom/ousha/voiceaccess/service/Direction;Z)Z

    move-result v0

    goto/16 :goto_1

    .line 282
    :cond_6
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;->getDirection()Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;->getNodeNumber()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;->getFromEdge()Z

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipe(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)Z

    move-result v0

    goto/16 :goto_1

    .line 283
    :cond_7
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->getZoomIn()Z

    move-result v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->getNodeNumber()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->getX()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->getY()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->pinch(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)Z

    move-result v0

    goto/16 :goto_1

    .line 284
    :cond_8
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->performGlobalAction(I)Z

    move-result v0

    goto/16 :goto_1

    .line 285
    :cond_9
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$SetText;

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$SetText;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$SetText;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$SetText;->getNodeNumber()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v0

    goto/16 :goto_1

    .line 286
    :cond_a
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;->getNodeNumber()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->insertText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v0

    goto/16 :goto_1

    .line 287
    :cond_b
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Copy;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Copy;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->copy()Z

    move-result v0

    goto/16 :goto_1

    .line 288
    :cond_c
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Cut;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Cut;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->cut()Z

    move-result v0

    goto/16 :goto_1

    .line 289
    :cond_d
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Paste;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Paste;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->paste()Z

    move-result v0

    goto/16 :goto_1

    .line 290
    :cond_e
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$SelectAll;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$SelectAll;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->selectAll()Z

    move-result v0

    goto/16 :goto_1

    .line 291
    :cond_f
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$ClearSelection;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ClearSelection;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->clearSelection()Z

    move-result v0

    goto/16 :goto_1

    .line 292
    :cond_10
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$SelectToStart;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$SelectToStart;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->selectToStart()Z

    move-result v0

    goto/16 :goto_1

    .line 293
    :cond_11
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$SelectToEnd;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$SelectToEnd;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->selectToEnd()Z

    move-result v0

    goto/16 :goto_1

    .line 294
    :cond_12
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteSelection;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$DeleteSelection;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->deleteSelection()Z

    move-result v0

    goto/16 :goto_1

    .line 295
    :cond_13
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteAll;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$DeleteAll;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->deleteAll()Z

    move-result v0

    goto/16 :goto_1

    .line 296
    :cond_14
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorStart;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorStart;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->moveCursorStart()Z

    move-result v0

    goto/16 :goto_1

    .line 297
    :cond_15
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorEnd;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursorEnd;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->moveCursorEnd()Z

    move-result v0

    goto/16 :goto_1

    .line 298
    :cond_16
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursor;

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursor;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursor;->getDirection()Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursor;->getCount()I

    move-result v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$MoveCursor;->getByWord()Z

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->moveCursor(Lcom/ousha/voiceaccess/service/Direction;IZ)Z

    move-result v0

    goto/16 :goto_1

    .line 299
    :cond_17
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteWords;

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteWords;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$DeleteWords;->getCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->deleteWords(I)Z

    move-result v0

    goto/16 :goto_1

    .line 300
    :cond_18
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Undo;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Undo;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->undo()Z

    move-result v0

    goto/16 :goto_1

    .line 301
    :cond_19
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Redo;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Redo;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->redo()Z

    move-result v0

    goto/16 :goto_1

    .line 302
    :cond_1a
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$ShowKeyboard;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowKeyboard;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->showKeyboard()Z

    move-result v0

    goto/16 :goto_1

    .line 303
    :cond_1b
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$HideKeyboard;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideKeyboard;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->hideKeyboard()Z

    move-result v0

    goto/16 :goto_1

    .line 304
    :cond_1c
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$CopyPhoneNumber;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$CopyPhoneNumber;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->copyPhoneNumber()Z

    move-result v0

    goto/16 :goto_1

    .line 305
    :cond_1d
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$ShowNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowNumbers;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1f

    .line 306
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->refresh()Ljava/util/List;

    move-result-object v0

    .line 307
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showNumbers(Ljava/util/List;)V

    :cond_1e
    :goto_0
    move v0, v1

    goto/16 :goto_1

    .line 310
    :cond_1f
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$HideNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideNumbers;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 311
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideNumbers()V

    goto :goto_0

    .line 314
    :cond_20
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$ShowLabels;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowLabels;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 315
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->refresh()Ljava/util/List;

    move-result-object v0

    .line 316
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showLabels(Ljava/util/List;)V

    goto :goto_0

    .line 319
    :cond_21
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$HideLabels;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideLabels;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 320
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideLabels()V

    goto :goto_0

    .line 323
    :cond_22
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$ShowGrid;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$ShowGrid;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 324
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showGrid()V

    goto :goto_0

    .line 327
    :cond_23
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$HideGrid;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$HideGrid;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 328
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideGrid()V

    goto :goto_0

    .line 331
    :cond_24
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$GridMore;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$GridMore;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->changeGridSize(I)Z

    move-result v0

    goto/16 :goto_1

    .line 332
    :cond_25
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$GridFewer;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$GridFewer;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->changeGridSize(I)Z

    move-result v0

    goto/16 :goto_1

    .line 333
    :cond_26
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$GridZoom;

    const/4 v2, 0x0

    if-eqz v0, :cond_27

    .line 335
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    move-object v3, p1

    check-cast v3, Lcom/ousha/voiceaccess/service/ServiceAction$GridZoom;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/ServiceAction$GridZoom;->getCell()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->zoomGrid(I)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 336
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/ServiceAction$GridZoom;->getCell()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->gridCellCenter(I)Landroid/graphics/Point;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 337
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v3

    iget v4, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v4, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->tapPoint(II)Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_0

    .line 340
    :cond_27
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$GridTap;

    if-eqz v0, :cond_29

    .line 341
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    move-object v3, p1

    check-cast v3, Lcom/ousha/voiceaccess/service/ServiceAction$GridTap;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/ServiceAction$GridTap;->getCell()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->gridCellCenter(I)Landroid/graphics/Point;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 342
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v3

    iget v4, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v4, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->tapPoint(II)Z

    move-result v0

    if-eqz v0, :cond_28

    goto/16 :goto_0

    :cond_28
    move v0, v2

    goto/16 :goto_1

    .line 344
    :cond_29
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$DescribeNumber;

    const-string v3, "\u0631\u0642\u0645 "

    if-eqz v0, :cond_2a

    .line 345
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v0

    move-object v4, p1

    check-cast v4, Lcom/ousha/voiceaccess/service/ServiceAction$DescribeNumber;

    invoke-virtual {v4}, Lcom/ousha/voiceaccess/service/ServiceAction$DescribeNumber;->getNumber()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 347
    invoke-virtual {v4}, Lcom/ousha/voiceaccess/service/ServiceAction$DescribeNumber;->getNumber()I

    move-result v2

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->describe()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 351
    :cond_2a
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$CommandsFor;

    if-eqz v0, :cond_2b

    .line 352
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v0

    move-object v4, p1

    check-cast v4, Lcom/ousha/voiceaccess/service/ServiceAction$CommandsFor;

    invoke-virtual {v4}, Lcom/ousha/voiceaccess/service/ServiceAction$CommandsFor;->getNumber()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 355
    invoke-virtual {v4}, Lcom/ousha/voiceaccess/service/ServiceAction$CommandsFor;->getNumber()I

    move-result v2

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->describe()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "): \u0627\u0636\u063a\u0637\u060c \u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627\u060c \u0645\u0631\u0651\u0631 \u0639\u0644\u064a\u0647\u060c \u0627\u0646\u0633\u062e\u060c \u062d\u062f\u0651\u062f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 354
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 361
    :cond_2b
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStart;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStart;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyStart()Z

    move-result v0

    goto/16 :goto_1

    .line 362
    :cond_2c
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStop;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyStop;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyStop()Z

    move-result v0

    goto/16 :goto_1

    .line 363
    :cond_2d
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyIn;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyIn;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyIn()Z

    move-result v0

    goto/16 :goto_1

    .line 364
    :cond_2e
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyOut;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyOut;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyOut()Z

    move-result v0

    goto/16 :goto_1

    .line 365
    :cond_2f
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;

    if-eqz v0, :cond_30

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$MagnifyMove;->getDirection()Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyMove(Lcom/ousha/voiceaccess/service/Direction;)Z

    move-result v0

    goto/16 :goto_1

    .line 366
    :cond_30
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchApp(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 367
    :cond_31
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppByLabel;

    if-eqz v0, :cond_32

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppByLabel;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppByLabel;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchAppByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    move-result-object v0

    .line 368
    instance-of v1, v0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    if-eqz v1, :cond_28

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v1

    check-cast v0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchApp(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 371
    :cond_32
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppDrawer;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppDrawer;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->openAppDrawer()Z

    move-result v0

    goto/16 :goto_1

    .line 372
    :cond_33
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenSystemSettings;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenSystemSettings;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->openSystemSettings()Z

    move-result v0

    goto/16 :goto_1

    .line 373
    :cond_34
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenSettings;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenSettings;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "com.ousha.voiceaccess.ui.SettingsActivity"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->openOurScreen(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 374
    :cond_35
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCommands;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCommands;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "com.ousha.voiceaccess.ui.CommandsActivity"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->openOurScreen(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 375
    :cond_36
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenTutorial;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenTutorial;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "com.ousha.voiceaccess.ui.SetupWizardActivity"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->openOurScreen(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 376
    :cond_37
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    const-string v0, "com.ousha.voiceaccess.ui.NotesActivity"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->openOurScreen(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 377
    :cond_38
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->openCamera()Z

    move-result v0

    goto/16 :goto_1

    .line 378
    :cond_39
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->openStore()Z

    move-result v0

    goto/16 :goto_1

    .line 379
    :cond_3a
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Dial;

    if-eqz v0, :cond_3b

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$Dial;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$Dial;->getNumber()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->dial(Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_1

    .line 380
    :cond_3b
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$AnswerCall;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$AnswerCall;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->answerCall()Z

    move-result v0

    goto/16 :goto_1

    .line 381
    :cond_3c
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$VolumeUp;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$VolumeUp;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->volumeUp()Z

    move-result v0

    goto/16 :goto_1

    .line 382
    :cond_3d
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$VolumeDown;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$VolumeDown;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->volumeDown()Z

    move-result v0

    goto/16 :goto_1

    .line 383
    :cond_3e
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Mute;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Mute;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->mute()Z

    move-result v0

    goto/16 :goto_1

    .line 384
    :cond_3f
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Unmute;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Unmute;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->unmute()Z

    move-result v0

    goto/16 :goto_1

    .line 385
    :cond_40
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$MediaPlayPause;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MediaPlayPause;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->mediaPlayPause()Z

    move-result v0

    goto/16 :goto_1

    .line 386
    :cond_41
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;

    if-eqz v0, :cond_42

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleBluetooth;->getOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->toggleBluetooth(Z)Z

    move-result v0

    goto/16 :goto_1

    .line 387
    :cond_42
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;

    if-eqz v0, :cond_43

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ToggleWifi;->getOn()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->toggleWifi(Z)Z

    move-result v0

    goto/16 :goto_1

    .line 388
    :cond_43
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$UnlockScreen;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$UnlockScreen;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 389
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->unlockScreen(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 392
    :cond_44
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$StopListening;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$StopListening;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 393
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->pause(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 396
    :cond_45
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$StartDictation;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$StartDictation;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 397
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/ListeningService;

    move-result-object v0

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ListeningService;->startDictation()V

    goto/16 :goto_0

    :cond_46
    move-object v0, p0

    check-cast v0, Lcom/ousha/voiceaccess/service/SoutakService;

    .line 398
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->startDictation(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 403
    :cond_47
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$StopDictation;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$StopDictation;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 404
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/ListeningService;

    move-result-object v0

    if-eqz v0, :cond_48

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ListeningService;->stopDictation()V

    goto/16 :goto_0

    :cond_48
    move-object v0, p0

    check-cast v0, Lcom/ousha/voiceaccess/service/SoutakService;

    .line 405
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v0, v2}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->stopDictation(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 410
    :cond_49
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$RepeatLast;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$RepeatLast;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 411
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->lastAction:Lcom/ousha/voiceaccess/service/ServiceAction;

    if-eqz v0, :cond_28

    .line 412
    instance-of v1, v0, Lcom/ousha/voiceaccess/service/ServiceAction$RepeatLast;

    if-nez v1, :cond_28

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchNow(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result v0

    goto :goto_1

    .line 414
    :cond_4a
    sget-object v0, Lcom/ousha/voiceaccess/service/ServiceAction$Cancel;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$Cancel;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 415
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->router:Lcom/ousha/voiceaccess/service/CommandRouter;

    if-eqz v0, :cond_4b

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getRouter()Lcom/ousha/voiceaccess/service/CommandRouter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/CommandRouter;->clearPending()V

    .line 416
    :cond_4b
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideHint()V

    .line 417
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideGrid()V

    goto/16 :goto_0

    :goto_1
    if-eqz v0, :cond_4c

    .line 421
    instance-of v1, p1, Lcom/ousha/voiceaccess/service/ServiceAction$RepeatLast;

    if-nez v1, :cond_4c

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/SoutakService;->lastAction:Lcom/ousha/voiceaccess/service/ServiceAction;

    :cond_4c
    return v0

    .line 418
    :cond_4d
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method

.method private final openOurScreen(Ljava/lang/String;)Z
    .locals 4

    .line 431
    const-string v0, "\u0627\u0644\u0634\u0627\u0634\u0629 \u062f\u064a \u0644\u0633\u0647 \u0628\u062a\u062a\u062c\u0647\u0632 \u0641\u064a \u0627\u0644\u0645\u0631\u062d\u0644\u0629 \u0627\u0644\u062c\u0627\u064a\u0629"

    .line 432
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 433
    new-instance v2, Landroid/content/ComponentName;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 434
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 436
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 437
    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 440
    :cond_0
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 444
    :catch_0
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static final refreshRunnable$lambda$0(Lcom/ousha/voiceaccess/service/SoutakService;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->refreshScreenNow()V

    return-void
.end method

.method private final registerAccessibilityButtonCallback()V
    .locals 2

    .line 193
    :try_start_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getAccessibilityButtonController()Landroid/accessibilityservice/AccessibilityButtonController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 194
    new-instance v1, Lcom/ousha/voiceaccess/service/SoutakService$registerAccessibilityButtonCallback$1;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/SoutakService$registerAccessibilityButtonCallback$1;-><init>(Lcom/ousha/voiceaccess/service/SoutakService;)V

    check-cast v1, Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;

    .line 193
    invoke-virtual {v0, v1}, Landroid/accessibilityservice/AccessibilityButtonController;->registerAccessibilityButtonCallback(Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private final scheduleRefresh()V
    .locals 3

    .line 243
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/SoutakService;->refreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 244
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->mainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->refreshRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public final dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z
    .locals 4

    const-string v0, "action"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchNow(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p0

    return p0

    .line 260
    :cond_0
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 261
    new-instance v1, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v1}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 262
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/SoutakService;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, p0, p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 p0, 0x3

    .line 269
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0, p1, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 270
    iget-boolean p0, v1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    return p0
.end method

.method public final getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->dispatcher:Lcom/ousha/voiceaccess/service/ActionDispatcher;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "dispatcher"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getLastAction()Lcom/ousha/voiceaccess/service/ServiceAction;
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->lastAction:Lcom/ousha/voiceaccess/service/ServiceAction;

    return-object p0
.end method

.method public final getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "overlays"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getRouter()Lcom/ousha/voiceaccess/service/CommandRouter;
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->router:Lcom/ousha/voiceaccess/service/CommandRouter;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "router"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "screenReader"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 214
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    goto :goto_1

    .line 215
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_2

    .line 217
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->scheduleRefresh()V

    goto :goto_2

    :cond_2
    :goto_1
    if-nez p1, :cond_3

    goto :goto_2

    .line 219
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0x800

    if-ne p1, v0, :cond_4

    .line 222
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideLabels()V

    .line 223
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->scheduleRefresh()V

    :cond_4
    :goto_2
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 233
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    .line 234
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/SoutakService;->refreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 235
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideAll()V

    .line 236
    sget-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->instance:Lcom/ousha/voiceaccess/service/SoutakService;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/ousha/voiceaccess/service/SoutakService;->instance:Lcom/ousha/voiceaccess/service/SoutakService;

    .line 239
    :cond_0
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->onAccessibilityDestroy(Landroid/content/Context;)V

    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .line 229
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideHint()V

    return-void
.end method

.method protected onServiceConnected()V
    .locals 5

    .line 156
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 157
    sput-object p0, Lcom/ousha/voiceaccess/service/SoutakService;->instance:Lcom/ousha/voiceaccess/service/SoutakService;

    .line 158
    new-instance v0, Lcom/ousha/voiceaccess/service/ScreenReader;

    move-object v1, p0

    check-cast v1, Landroid/accessibilityservice/AccessibilityService;

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/ScreenReader;-><init>(Landroid/accessibilityservice/AccessibilityService;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    .line 159
    new-instance v0, Lcom/ousha/voiceaccess/service/OverlayManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    .line 160
    new-instance v0, Lcom/ousha/voiceaccess/service/ActionDispatcher;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;-><init>(Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ScreenReader;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->dispatcher:Lcom/ousha/voiceaccess/service/ActionDispatcher;

    .line 164
    new-instance v0, Lcom/ousha/voiceaccess/data/TaughtStore;

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/data/TaughtStore;-><init>(Landroid/content/Context;)V

    .line 165
    new-instance v2, Lcom/ousha/voiceaccess/service/CommandRouter;

    new-instance v3, Lcom/ousha/voiceaccess/service/SoutakService$onServiceConnected$1;

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/service/SoutakService$onServiceConnected$1;-><init>(Lcom/ousha/voiceaccess/data/TaughtStore;)V

    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-direct {v2, p0, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;-><init>(Lcom/ousha/voiceaccess/service/SoutakService;Lkotlin/jvm/functions/Function1;)V

    iput-object v2, p0, Lcom/ousha/voiceaccess/service/SoutakService;->router:Lcom/ousha/voiceaccess/service/CommandRouter;

    .line 170
    sget-object v0, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 171
    const-string v2, "listening_enabled"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/BackgroundGuard;->isPaused(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x0

    .line 173
    :cond_0
    const-string v3, "listening_on_screen_wake"

    const-string v4, "last_state"

    .line 172
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "SoutakFix"

    const-string v4, "accessibility connected"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_2

    .line 175
    const-string v2, "never"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v2, "android.permission.RECORD_AUDIO"

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "SoutakFix"

    const-string v3, "auto-start skipped: RECORD_AUDIO not granted"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v3, "\u0627\u062f\u0651\u0649 \u0635\u0644\u0627\u062d\u064a\u0629 \u0627\u0644\u0645\u0627\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0645\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0627\u0644\u0623\u0648\u0644 \u0648\u0628\u0639\u062f\u064a\u0646 \u0634\u063a\u0651\u0644 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-virtual {p0, v3}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    goto :goto_0

    .line 176
    :cond_1
    sget-object v0, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->start(Landroid/content/Context;)V

    goto :goto_0

    .line 178
    :cond_2
    const-string v0, "SoutakFix"

    const-string v1, "auto-start skipped: listening_enabled=false or listen mode=never"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->registerAccessibilityButtonCallback()V

    return-void
.end method

.method public final refreshScreenNow()V
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    if-nez v0, :cond_0

    return-void

    .line 250
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->refresh()Ljava/util/List;

    move-result-object v0

    .line 251
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    if-eqz v1, :cond_2

    .line 252
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->getNumbersVisible()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showNumbers(Ljava/util/List;)V

    .line 253
    :cond_1
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->getLabelsVisible()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showLabels(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method public final setHeard(Ljava/lang/String;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 452
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setHeard(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final setListening(Z)V
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListening(Z)V

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFeedbackBar()V

    :cond_0
    return-void
.end method

.method public final showFeedback(Ljava/lang/String;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 456
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setResult(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final showHint(Ljava/lang/String;)V
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 460
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/SoutakService;->overlays:Lcom/ousha/voiceaccess/service/OverlayManager;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setHint(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
