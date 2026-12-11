.class public final Lcom/ousha/voiceaccess/service/ActionDispatcher;
.super Ljava/lang/Object;
.source "ActionDispatcher.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;,
        Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;,
        Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;,
        Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActionDispatcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActionDispatcher.kt\ncom/ousha/voiceaccess/service/ActionDispatcher\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,820:1\n1#2:821\n2333#3,14:822\n766#3:836\n857#3,2:837\n1655#3,8:839\n1549#3:847\n1620#3,3:848\n*S KotlinDebug\n*F\n+ 1 ActionDispatcher.kt\ncom/ousha/voiceaccess/service/ActionDispatcher\n*L\n740#1:822,14\n741#1:836\n741#1:837,2\n742#1:839,8\n745#1:847\n745#1:848,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0007\n\u0002\u0008+\n\u0002\u0010\t\n\u0002\u0008\u000c\u0018\u00002\u00020\u0001:\u0006\u0087\u0001\u0088\u0001\u0089\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0013J\u0006\u0010\u0017\u001a\u00020\u0013J\u0008\u0010\u0018\u001a\u00020\u0019H\u0002J\u0006\u0010\u001a\u001a\u00020\u0013J\u000e\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\tJ\u0018\u0010\u001d\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 H\u0002J\u000e\u0010!\u001a\u00020\u00132\u0006\u0010\"\u001a\u00020\u0015J\u0006\u0010#\u001a\u00020\u0013J\u000e\u0010$\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010%\u001a\u00020\u0013J\u000e\u0010&\u001a\u00020\u00132\u0006\u0010\'\u001a\u00020\tJ\u0006\u0010(\u001a\u00020\u0013J\u000e\u0010)\u001a\u00020\u00132\u0006\u0010\'\u001a\u00020\tJ\u0006\u0010*\u001a\u00020\u0013J\u0006\u0010+\u001a\u00020\u0013J\u0006\u0010,\u001a\u00020\u0013J\u0006\u0010-\u001a\u00020\u0013J\u000e\u0010.\u001a\u00020\u00132\u0006\u0010/\u001a\u00020\u0015J\u000e\u00100\u001a\u00020\u00132\u0006\u00101\u001a\u00020\tJ\u000e\u00102\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0008\u00103\u001a\u000204H\u0002J!\u00105\u001a\u00020\u00132\u0006\u00106\u001a\u00020\u00152\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0002\u00a2\u0006\u0002\u00107J\u0006\u00108\u001a\u00020\u0013J\u000e\u00109\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0019\u0010:\u001a\u0004\u0018\u00010\u001e2\u0008\u00101\u001a\u0004\u0018\u00010\u0015H\u0002\u00a2\u0006\u0002\u0010;J\u0006\u0010<\u001a\u00020\u0013J\u001d\u0010=\u001a\u00020\u00132\u0006\u0010\'\u001a\u00020\t2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0002\u0010>J\u000e\u0010?\u001a\u00020\u00132\u0006\u0010@\u001a\u00020\tJ\u000e\u0010A\u001a\u00020B2\u0006\u0010\u001c\u001a\u00020\tJ\u000e\u0010C\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\tJ\u000e\u0010D\u001a\u00020\u00132\u0006\u0010\"\u001a\u00020\u0015J\u0016\u0010E\u001a\u00020\u00132\u0006\u0010F\u001a\u00020\u00152\u0006\u0010G\u001a\u00020\u0015J\n\u0010H\u001a\u0004\u0018\u00010IH\u0002J\u0006\u0010J\u001a\u00020\u0013J\u000e\u0010K\u001a\u00020\u00132\u0006\u0010L\u001a\u00020MJ\u0006\u0010N\u001a\u00020\u0013J\u0006\u0010O\u001a\u00020\u0013J\u0010\u0010P\u001a\u00020\u00132\u0006\u0010Q\u001a\u00020RH\u0002J\u0006\u0010S\u001a\u00020\u0013J\u0006\u0010T\u001a\u00020\u0013J\u001e\u0010U\u001a\u00020\u00132\u0006\u0010L\u001a\u00020M2\u0006\u0010/\u001a\u00020\u00152\u0006\u0010V\u001a\u00020\u0013J\u0006\u0010W\u001a\u00020\u0013J\u0006\u0010X\u001a\u00020\u0013J\u0010\u0010Y\u001a\u00020\u00132\u0006\u0010Z\u001a\u00020\u0015H\u0002J\u0006\u0010[\u001a\u00020\u0013J\u0018\u0010\\\u001a\u00020\u00152\u0006\u0010\'\u001a\u00020\t2\u0006\u0010Z\u001a\u00020\u0015H\u0002J\u0006\u0010]\u001a\u00020\u0013J\u0006\u0010^\u001a\u00020\u0013J\u0006\u0010_\u001a\u00020\u0013J\u0006\u0010`\u001a\u00020\u0013J\u0006\u0010a\u001a\u00020\u0013J\u000e\u0010b\u001a\u00020\u00132\u0006\u00106\u001a\u00020\u0015J1\u0010c\u001a\u00020\u00132\u0006\u0010d\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0008\u0010F\u001a\u0004\u0018\u00010\u00152\u0008\u0010G\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0002\u0010eJ\u0018\u0010f\u001a\u00020\u00152\u0006\u0010\'\u001a\u00020\t2\u0006\u0010Z\u001a\u00020\u0015H\u0002J\u0006\u0010g\u001a\u00020\u0013J%\u0010h\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010L\u001a\u00020M2\u0006\u0010i\u001a\u00020\u0013\u00a2\u0006\u0002\u0010jJ\u0006\u0010k\u001a\u00020\u0013J\u0010\u0010l\u001a\u00020\u00132\u0006\u0010m\u001a\u00020\u0015H\u0002J\u0006\u0010n\u001a\u00020\u0013J\u0006\u0010o\u001a\u00020\u0013J\u0016\u0010p\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\t2\u0006\u0010q\u001a\u00020\u0013J\u001d\u0010r\u001a\u00020\u00132\u0006\u0010\'\u001a\u00020\t2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0002\u0010>J\u0006\u0010s\u001a\u00020\u0013J%\u0010t\u001a\u00020\u00132\u0006\u0010L\u001a\u00020M2\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010u\u001a\u00020\u0013\u00a2\u0006\u0002\u0010vJ\u0018\u0010w\u001a\u00020\u00132\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010L\u001a\u00020MH\u0002J2\u0010x\u001a\u00020\u00132\u0006\u0010y\u001a\u00020\u00152\u0006\u0010z\u001a\u00020\u00152\u0006\u0010{\u001a\u00020\u00152\u0006\u0010|\u001a\u00020\u00152\u0008\u0008\u0002\u0010}\u001a\u00020~H\u0002J\u0016\u0010\u007f\u001a\u00020\u00132\u0006\u0010F\u001a\u00020\u00152\u0006\u0010G\u001a\u00020\u0015J\u0010\u0010\u0080\u0001\u001a\u00020\u00132\u0007\u0010\u0081\u0001\u001a\u00020\u0013J\u0010\u0010\u0082\u0001\u001a\u00020\u00132\u0007\u0010\u0081\u0001\u001a\u00020\u0013J\u0007\u0010\u0083\u0001\u001a\u00020\u0013J\u0007\u0010\u0084\u0001\u001a\u00020\u0013J\u0007\u0010\u0085\u0001\u001a\u00020\u0013J\u0007\u0010\u0086\u0001\u001a\u00020\u0013R*\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0010\u0010\r\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u008a\u0001"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/ActionDispatcher;",
        "",
        "service",
        "Lcom/ousha/voiceaccess/service/SoutakService;",
        "screenReader",
        "Lcom/ousha/voiceaccess/service/ScreenReader;",
        "(Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ScreenReader;)V",
        "<set-?>",
        "",
        "",
        "lastPhoneCandidates",
        "getLastPhoneCandidates",
        "()Ljava/util/List;",
        "lastTextBeforeSet",
        "lastUndoneText",
        "actionListForNode",
        "node",
        "Lcom/ousha/voiceaccess/service/ScreenNode;",
        "adjustSlider",
        "",
        "nodeNumber",
        "",
        "up",
        "answerCall",
        "audioManager",
        "Landroid/media/AudioManager;",
        "clearSelection",
        "clickLabel",
        "label",
        "clickNode",
        "Landroid/view/accessibility/AccessibilityNodeInfo;",
        "bounds",
        "Landroid/graphics/Rect;",
        "clickNumber",
        "n",
        "collapseFirstNotification",
        "collapseNode",
        "copy",
        "copyPhoneCandidate",
        "text",
        "copyPhoneNumber",
        "copyToClipboard",
        "cut",
        "deleteAll",
        "deleteOrBackspace",
        "deleteSelection",
        "deleteWords",
        "count",
        "dial",
        "number",
        "dismissNode",
        "displaySize",
        "Landroid/graphics/Point;",
        "editAction",
        "action",
        "(ILjava/lang/Integer;)Z",
        "expandFirstNotification",
        "expandNode",
        "focusedEditableNode",
        "(Ljava/lang/Integer;)Landroid/view/accessibility/AccessibilityNodeInfo;",
        "hideKeyboard",
        "insertText",
        "(Ljava/lang/String;Ljava/lang/Integer;)Z",
        "launchApp",
        "packageName",
        "launchAppByLabel",
        "Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;",
        "longClickLabel",
        "longClickNumber",
        "longPressPoint",
        "x",
        "y",
        "magnificationController",
        "Landroid/accessibilityservice/AccessibilityService$MagnificationController;",
        "magnifyIn",
        "magnifyMove",
        "direction",
        "Lcom/ousha/voiceaccess/service/Direction;",
        "magnifyOut",
        "magnifyStart",
        "magnifyStep",
        "delta",
        "",
        "magnifyStop",
        "mediaPlayPause",
        "moveCursor",
        "byWord",
        "moveCursorEnd",
        "moveCursorStart",
        "moveCursorTo",
        "pos",
        "mute",
        "nextWordStart",
        "openAppDrawer",
        "openCamera",
        "openStore",
        "openSystemSettings",
        "paste",
        "performGlobalAction",
        "pinch",
        "zoomIn",
        "(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)Z",
        "prevWordStart",
        "redo",
        "scroll",
        "toEnd",
        "(Ljava/lang/Integer;Lcom/ousha/voiceaccess/service/Direction;Z)Z",
        "selectAll",
        "selectTo",
        "edge",
        "selectToEnd",
        "selectToStart",
        "setCheckedByLabel",
        "checked",
        "setText",
        "showKeyboard",
        "swipe",
        "fromEdge",
        "(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)Z",
        "swipeOnRect",
        "swipePath",
        "fromX",
        "fromY",
        "toX",
        "toY",
        "durationMs",
        "",
        "tapPoint",
        "toggleBluetooth",
        "on",
        "toggleWifi",
        "undo",
        "unmute",
        "volumeDown",
        "volumeUp",
        "AppOption",
        "LaunchResult",
        "Quad",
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
.field private lastPhoneCandidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastTextBeforeSet:Ljava/lang/String;

.field private lastUndoneText:Ljava/lang/String;

.field private final screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

.field private final service:Lcom/ousha/voiceaccess/service/SoutakService;


# direct methods
.method public constructor <init>(Lcom/ousha/voiceaccess/service/SoutakService;Lcom/ousha/voiceaccess/service/ScreenReader;)V
    .locals 1

    const-string v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenReader"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    .line 43
    iput-object p2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    .line 420
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastPhoneCandidates:Ljava/util/List;

    return-void
.end method

.method private final audioManager()Landroid/media/AudioManager;
    .locals 1

    .line 561
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.media.AudioManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private final clickNode(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)Z
    .locals 1

    const/16 v0, 0x10

    .line 84
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->tapPoint(II)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 87
    :catch_0
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->tapPoint(II)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final displaySize()Landroid/graphics/Point;
    .locals 3

    .line 110
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/WindowManager;

    .line 111
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 112
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 113
    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    const-string v1, "getBounds(...)"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/Point;->set(II)V

    goto :goto_0

    .line 117
    :cond_0
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    :goto_0
    return-object v0
.end method

.method private final editAction(ILjava/lang/Integer;)Z
    .locals 0

    .line 272
    invoke-direct {p0, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->focusedEditableNode(Ljava/lang/Integer;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 273
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p0

    return p0
.end method

.method static synthetic editAction$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;ILjava/lang/Integer;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 271
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->editAction(ILjava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method private final focusedEditableNode(Ljava/lang/Integer;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    if-eqz p1, :cond_0

    .line 238
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 239
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isEditable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    return-object p0

    .line 241
    :cond_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final magnificationController()Landroid/accessibilityservice/AccessibilityService$MagnificationController;
    .locals 0

    .line 502
    :try_start_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getMagnificationController()Landroid/accessibilityservice/AccessibilityService$MagnificationController;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final magnifyStep(F)Z
    .locals 3

    .line 531
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnificationController()Landroid/accessibilityservice/AccessibilityService$MagnificationController;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 533
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getScale()F

    move-result v1

    add-float/2addr v1, p1

    const/high16 p1, 0x3f800000    # 1.0f

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, p1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    const/4 v1, 0x1

    .line 534
    invoke-virtual {p0, p1, v1}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->setScale(FZ)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method private final moveCursorTo(I)Z
    .locals 2

    .line 355
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 356
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 357
    const-string v1, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 358
    const-string v1, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 360
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 p1, 0x20000

    invoke-virtual {p0, p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method private final nextWordStart(Ljava/lang/String;I)I
    .locals 1

    .line 385
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x20

    if-ge p2, p0, :cond_0

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-eq p0, v0, :cond_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 386
    :cond_0
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-ge p2, p0, :cond_1

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, v0, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    return p2
.end method

.method private final prevWordStart(Ljava/lang/String;I)I
    .locals 1

    :goto_0
    const/16 p0, 0x20

    if-lez p2, :cond_0

    add-int/lit8 v0, p2, -0x1

    .line 378
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p0, :cond_0

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-lez p2, :cond_1

    add-int/lit8 v0, p2, -0x1

    .line 379
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-eq v0, p0, :cond_1

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_1
    return p2
.end method

.method private final selectTo(I)Z
    .locals 4

    .line 307
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 308
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getTextSelectionStart()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ltz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    .line 309
    :cond_3
    :goto_1
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 310
    const-string v2, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 311
    const-string v2, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 313
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 p1, 0x20000

    invoke-virtual {p0, p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method private final swipeOnRect(Landroid/graphics/Rect;Lcom/ousha/voiceaccess/service/Direction;)Z
    .locals 9

    .line 194
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    .line 195
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v1

    .line 196
    sget-object v2, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result p2

    aget p2, v2, p2

    packed-switch p2, :pswitch_data_0

    .line 202
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :pswitch_0
    new-instance p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    add-int/lit8 v0, v0, 0xa

    iget p1, p1, Landroid/graphics/Rect;->right:I

    add-int/lit8 p1, p1, -0xa

    invoke-direct {p2, v0, v1, p1, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_0

    .line 201
    :pswitch_1
    new-instance p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v0, p1, Landroid/graphics/Rect;->right:I

    add-int/lit8 v0, v0, -0xa

    iget p1, p1, Landroid/graphics/Rect;->left:I

    add-int/lit8 p1, p1, 0xa

    invoke-direct {p2, v0, v1, p1, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_0

    .line 200
    :pswitch_2
    new-instance p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    add-int/lit8 v0, v0, 0xa

    iget p1, p1, Landroid/graphics/Rect;->right:I

    add-int/lit8 p1, p1, -0xa

    invoke-direct {p2, v0, v1, p1, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_0

    .line 199
    :pswitch_3
    new-instance p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v0, p1, Landroid/graphics/Rect;->right:I

    add-int/lit8 v0, v0, -0xa

    iget p1, p1, Landroid/graphics/Rect;->left:I

    add-int/lit8 p1, p1, 0xa

    invoke-direct {p2, v0, v1, p1, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_0

    .line 198
    :pswitch_4
    new-instance p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v1, p1, Landroid/graphics/Rect;->top:I

    add-int/lit8 v1, v1, 0xa

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 p1, p1, -0xa

    invoke-direct {p2, v0, v1, v0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_0

    .line 197
    :pswitch_5
    new-instance p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v1, v1, -0xa

    iget p1, p1, Landroid/graphics/Rect;->top:I

    add-int/lit8 p1, p1, 0xa

    invoke-direct {p2, v0, v1, v0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    .line 196
    :goto_0
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component1()I

    move-result v1

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component2()I

    move-result v2

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component3()I

    move-result v3

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component4()I

    move-result v4

    const/16 v7, 0x10

    const/4 v8, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    .line 204
    invoke-static/range {v0 .. v8}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipePath$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;IIIIJILjava/lang/Object;)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final swipePath(IIIIJ)Z
    .locals 6

    .line 123
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float p1, p1

    int-to-float p2, p2

    .line 124
    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    int-to-float p1, p3

    int-to-float p2, p4

    .line 125
    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 127
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 128
    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    move-object v0, p2

    move-wide v4, p5

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 129
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 130
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p0

    return p0
.end method

.method static synthetic swipePath$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;IIIIJILjava/lang/Object;)Z
    .locals 7

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_0

    const-wide/16 p5, 0x12c

    :cond_0
    move-wide v5, p5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 122
    invoke-direct/range {v0 .. v6}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipePath(IIIIJ)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final actionListForNode(Lcom/ousha/voiceaccess/service/ScreenNode;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/service/ScreenNode;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string p0, "node"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 811
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 812
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0627\u0636\u063a\u0637"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 813
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isLongClickable()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 814
    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isScrollable()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "\u0645\u0631\u0651\u0631"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 815
    :cond_2
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isEditable()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "\u0627\u0643\u062a\u0628"

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 816
    :cond_3
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isCheckable()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "\u0639\u0644\u0651\u0645"

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 817
    :cond_4
    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public final adjustSlider(IZ)Z
    .locals 2

    .line 453
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 454
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    .line 455
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getRangeInfo()Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object v0

    if-nez v0, :cond_1

    return p1

    .line 456
    :cond_1
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->getMax()F

    move-result p1

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->getMin()F

    move-result v1

    sub-float/2addr p1, v1

    const/high16 v1, 0x41a00000    # 20.0f

    div-float/2addr p1, v1

    .line 457
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->getCurrent()F

    move-result v1

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    neg-float p1, p1

    :goto_0
    add-float/2addr v1, p1

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->getMin()F

    move-result p1

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->getMax()F

    move-result p2

    invoke-static {v1, p1, p2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    .line 458
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 459
    const-string v0, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 464
    sget-object p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result p1

    .line 463
    invoke-virtual {p0, p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public final answerCall()Z
    .locals 2

    .line 663
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.ANSWER_PHONE_CALLS"

    .line 662
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 667
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "telecom"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.telecom.TelecomManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/telecom/TelecomManager;

    .line 668
    invoke-virtual {p0}, Landroid/telecom/TelecomManager;->acceptRingingCall()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    :catch_0
    return v1
.end method

.method public final clearSelection()Z
    .locals 3

    .line 291
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 292
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getTextSelectionStart()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ltz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    .line 293
    :cond_3
    :goto_1
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 294
    const-string v2, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 295
    const-string v2, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 297
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 v0, 0x20000

    invoke-virtual {p0, v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public final clickLabel(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->findByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 73
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->clickNode(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)Z

    move-result p0

    return p0
.end method

.method public final clickNumber(I)Z
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 62
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->clickNode(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)Z

    move-result p0

    return p0
.end method

.method public final collapseFirstNotification()Z
    .locals 1

    .line 481
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->firstCollapsibleNode()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 482
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 v0, 0x80000

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p0

    return p0
.end method

.method public final collapseNode(I)Z
    .locals 0

    .line 486
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 487
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 p1, 0x80000

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p0

    return p0
.end method

.method public final copy()Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/16 v2, 0x4000

    .line 276
    invoke-static {p0, v2, v0, v1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->editAction$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;ILjava/lang/Integer;ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final copyPhoneCandidate(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 440
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->copyToClipboard(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final copyPhoneNumber()Z
    .locals 3

    .line 424
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->phoneNumberCandidates()Ljava/util/List;

    move-result-object v0

    .line 425
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastPhoneCandidates:Ljava/util/List;

    .line 426
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 427
    :cond_0
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->copyToClipboard(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public final copyToClipboard(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 432
    :try_start_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/ClipboardManager;

    .line 433
    const-string v0, "soutak"

    check-cast v0, Ljava/lang/CharSequence;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final cut()Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/high16 v2, 0x10000

    .line 277
    invoke-static {p0, v2, v0, v1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->editAction$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;ILjava/lang/Integer;ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final deleteAll()Z
    .locals 2

    .line 331
    const-string v0, ""

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public final deleteOrBackspace()Z
    .locals 2

    .line 329
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->deleteSelection()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->deleteWords(I)Z

    move-result v1

    :goto_0
    return v1
.end method

.method public final deleteSelection()Z
    .locals 4

    .line 317
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 318
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 319
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getTextSelectionStart()I

    move-result v2

    .line 320
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getTextSelectionEnd()I

    move-result v3

    if-ltz v2, :cond_3

    if-ltz v3, :cond_3

    if-ne v2, v3, :cond_1

    goto :goto_0

    .line 322
    :cond_1
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 323
    :cond_2
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 324
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 325
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->removeRange(Ljava/lang/CharSequence;II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public final deleteWords(I)Z
    .locals 5

    .line 334
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 335
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_3

    .line 336
    :cond_1
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 337
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_2

    return v1

    .line 338
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    :goto_0
    if-lez p1, :cond_5

    if-lez v2, :cond_5

    :goto_1
    const/16 v3, 0x20

    if-lez v2, :cond_3

    add-int/lit8 v4, v2, -0x1

    .line 341
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v3, :cond_3

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_3
    :goto_2
    if-lez v2, :cond_4

    add-int/lit8 v4, v2, -0x1

    .line 342
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v3, :cond_4

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_4
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 345
    :cond_5
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result p0

    return p0

    :cond_6
    :goto_3
    return v1
.end method

.method public final dial(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "number"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 677
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.CALL_PHONE"

    .line 676
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 679
    const-string v1, "tel:"

    if-nez v0, :cond_0

    .line 680
    new-instance v0, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.CALL"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    .line 683
    :cond_0
    new-instance v0, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "android.intent.action.DIAL"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    :goto_0
    const/high16 p1, 0x10000000

    .line 686
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 687
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_1

    :catch_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final dismissNode(I)Z
    .locals 2

    .line 491
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 492
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const/high16 v1, 0x100000

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 494
    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    sget-object v0, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-direct {p0, p1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipeOnRect(Landroid/graphics/Rect;Lcom/ousha/voiceaccess/service/Direction;)Z

    move-result p0

    return p0
.end method

.method public final expandFirstNotification()Z
    .locals 1

    .line 475
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->firstExpandableNode()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 476
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 v0, 0x40000

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p0

    return p0
.end method

.method public final expandNode(I)Z
    .locals 0

    .line 469
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 470
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 p1, 0x40000

    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p0

    return p0
.end method

.method public final getLastPhoneCandidates()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 420
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastPhoneCandidates:Ljava/util/List;

    return-object p0
.end method

.method public final hideKeyboard()Z
    .locals 2

    .line 414
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 415
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    .line 416
    :cond_1
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->performGlobalAction(I)Z

    move-result p0

    return p0
.end method

.method public final insertText(Ljava/lang/String;Ljava/lang/Integer;)Z
    .locals 2

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    invoke-direct {p0, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->focusedEditableNode(Ljava/lang/Integer;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 267
    :cond_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_1
    const-string v0, ""

    .line 268
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public final launchApp(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 698
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/high16 v1, 0x10000000

    .line 700
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 701
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    return v0
.end method

.method public final launchAppByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;
    .locals 11

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 714
    sget-object v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 715
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    sget-object p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$None;->INSTANCE:Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$None;

    check-cast p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    return-object p0

    .line 716
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "addCategory(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 717
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    const/4 v4, 0x0

    if-lt v2, v3, :cond_1

    .line 718
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-wide/16 v5, 0x0

    .line 719
    invoke-static {v5, v6}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v3

    .line 718
    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    move-result-object v1

    goto :goto_0

    .line 723
    :cond_1
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 717
    :goto_0
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 726
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 727
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 728
    iget-object v7, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v7}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_3

    goto :goto_1

    .line 729
    :cond_3
    sget-object v8, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v8, v7}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 730
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {v8, p1}, Lcom/ousha/voiceaccess/fix/AppLabelRank;->rank(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_2

    new-instance v6, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v6, v7, v3, v5}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 739
    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$None;->INSTANCE:Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$None;

    check-cast p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    return-object p0

    .line 740
    :cond_5
    check-cast v2, Ljava/lang/Iterable;

    .line 822
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 823
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    .line 824
    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 825
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_2

    .line 826
    :cond_7
    move-object p1, v6

    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    .line 740
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getRank()I

    move-result p1

    .line 828
    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 829
    move-object v1, v0

    check-cast v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    .line 740
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getRank()I

    move-result v1

    if-le p1, v1, :cond_9

    move-object v6, v0

    move p1, v1

    .line 834
    :cond_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_8

    .line 835
    :goto_2
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    .line 740
    invoke-virtual {v6}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getRank()I

    move-result p0

    .line 836
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 837
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    .line 741
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getRank()I

    move-result v2

    if-ne v2, p0, :cond_a

    .line 837
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 838
    :cond_b
    check-cast p1, Ljava/util/List;

    .line 836
    check-cast p1, Ljava/lang/Iterable;

    .line 839
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 840
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 841
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 842
    move-object v2, v1

    check-cast v2, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    .line 742
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getPkg()Ljava/lang/String;

    move-result-object v2

    .line 843
    invoke-virtual {p0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 844
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 846
    :cond_d
    check-cast v0, Ljava/util/List;

    .line 744
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-ne p0, v5, :cond_e

    new-instance p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getPkg()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getLabelText()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    goto :goto_6

    .line 745
    :cond_e
    check-cast v0, Ljava/lang/Iterable;

    .line 847
    new-instance p0, Ljava/util/ArrayList;

    const/16 p1, 0xa

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p0, Ljava/util/Collection;

    .line 848
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 849
    check-cast v0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    .line 745
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getLabelText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->getPkg()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 849
    invoke-interface {p0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 850
    :cond_f
    check-cast p0, Ljava/util/List;

    .line 745
    new-instance p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    invoke-direct {p1, p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;-><init>(Ljava/util/List;)V

    move-object p0, p1

    check-cast p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    :goto_6
    return-object p0
.end method

.method public final longClickLabel(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->findByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 78
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 79
    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->longPressPoint(II)Z

    move-result p0

    return p0
.end method

.method public final longClickNumber(I)Z
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 67
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 68
    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->longPressPoint(II)Z

    move-result p0

    return p0
.end method

.method public final longPressPoint(II)Z
    .locals 6

    .line 102
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 103
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 104
    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x320

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 105
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 106
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p0

    return p0
.end method

.method public final magnifyIn()Z
    .locals 1

    const/high16 v0, 0x3f000000    # 0.5f

    .line 527
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyStep(F)Z

    move-result p0

    return p0
.end method

.method public final magnifyMove(Lcom/ousha/voiceaccess/service/Direction;)Z
    .locals 3

    const-string v0, "direction"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 541
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnificationController()Landroid/accessibilityservice/AccessibilityService$MagnificationController;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 544
    :cond_0
    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    packed-switch p1, :pswitch_data_0

    .line 550
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    goto/16 :goto_1

    :pswitch_0
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterX()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterY()F

    move-result v2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_0

    .line 549
    :pswitch_1
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterX()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterY()F

    move-result v2

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_0

    .line 548
    :pswitch_2
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterX()F

    move-result p1

    add-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_0

    .line 547
    :pswitch_3
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterX()F

    move-result p1

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_0

    .line 546
    :pswitch_4
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterX()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterY()F

    move-result v2

    add-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_0

    .line 545
    :pswitch_5
    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterX()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->getCenterY()F

    move-result v2

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 544
    :goto_0
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/4 v2, 0x1

    .line 552
    invoke-virtual {p0, v1, p1, v2}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->setCenter(FFZ)Z

    move-result v0

    goto :goto_2

    .line 550
    :goto_1
    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final magnifyOut()Z
    .locals 1

    const/high16 v0, -0x41000000    # -0.5f

    .line 528
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnifyStep(F)Z

    move-result p0

    return p0
.end method

.method public final magnifyStart()Z
    .locals 5

    .line 509
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnificationController()Landroid/accessibilityservice/AccessibilityService$MagnificationController;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 510
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->displaySize()Landroid/graphics/Point;

    move-result-object p0

    .line 512
    :try_start_0
    iget v2, p0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget p0, p0, Landroid/graphics/Point;->y:I

    int-to-float p0, p0

    div-float/2addr p0, v3

    const/4 v4, 0x1

    invoke-virtual {v0, v2, p0, v4}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->setCenter(FFZ)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v0, v3, v4}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->setScale(FZ)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    move v1, v4

    :catch_0
    :cond_1
    return v1
.end method

.method public final magnifyStop()Z
    .locals 2

    .line 519
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->magnificationController()Landroid/accessibilityservice/AccessibilityService$MagnificationController;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 521
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/accessibilityservice/AccessibilityService$MagnificationController;->reset(Z)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method public final mediaPlayPause()Z
    .locals 5

    const/4 v0, 0x0

    .line 601
    :try_start_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->audioManager()Landroid/media/AudioManager;

    move-result-object p0

    .line 602
    new-instance v1, Landroid/view/KeyEvent;

    const/16 v2, 0x55

    invoke-direct {v1, v0, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 603
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 604
    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 605
    invoke-virtual {p0, v3}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v4

    :catch_0
    return v0
.end method

.method public final moveCursor(Lcom/ousha/voiceaccess/service/Direction;IZ)Z
    .locals 6

    const-string v0, "direction"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 364
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 365
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    .line 366
    :cond_1
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getTextSelectionStart()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ltz v3, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    :goto_1
    move v3, v1

    :goto_2
    if-ge v3, p2, :cond_7

    .line 368
    sget-object v4, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v5, 0x3

    if-eq v4, v5, :cond_5

    const/4 v5, 0x6

    if-eq v4, v5, :cond_5

    if-eqz p3, :cond_4

    .line 370
    invoke-direct {p0, v2, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->nextWordStart(Ljava/lang/String;I)I

    move-result v0

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v0, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v0

    goto :goto_3

    :cond_5
    if-eqz p3, :cond_6

    .line 369
    invoke-direct {p0, v2, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->prevWordStart(Ljava/lang/String;I)I

    move-result v0

    goto :goto_3

    :cond_6
    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 373
    :cond_7
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->moveCursorTo(I)Z

    move-result p0

    return p0
.end method

.method public final moveCursorEnd()Z
    .locals 2

    .line 350
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 351
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    :cond_1
    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->moveCursorTo(I)Z

    move-result p0

    return p0
.end method

.method public final moveCursorStart()Z
    .locals 1

    const/4 v0, 0x0

    .line 348
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->moveCursorTo(I)Z

    move-result p0

    return p0
.end method

.method public final mute()Z
    .locals 2

    .line 583
    :try_start_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->audioManager()Landroid/media/AudioManager;

    move-result-object p0

    const/16 v0, -0x64

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/media/AudioManager;->adjustVolume(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final openAppDrawer()Z
    .locals 2

    .line 804
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->performGlobalAction(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 805
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v1, "\u0627\u0641\u062a\u062d \u062f\u0631\u062c \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0628\u0627\u0644\u0633\u062d\u0628 \u0644\u0641\u0648\u0642 \u0645\u0646 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    :cond_0
    return v0
.end method

.method public final openCamera()Z
    .locals 3

    const/4 v0, 0x0

    .line 752
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 753
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 755
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v2

    if-nez v2, :cond_1

    .line 757
    const-string v1, "\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchAppByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    move-result-object v1

    .line 758
    instance-of v2, v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchApp(Ljava/lang/String;)Z

    move-result v0

    :cond_0
    return v0

    .line 762
    :cond_1
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :catch_0
    return v0
.end method

.method public final openStore()Z
    .locals 4

    .line 771
    const-string v0, "com.android.vending"

    .line 772
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    const-string v3, "market://"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v2, 0x10000000

    .line 773
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 775
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 776
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    goto :goto_0

    .line 779
    :cond_0
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchApp(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 782
    :catch_0
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchApp(Ljava/lang/String;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public final openSystemSettings()Z
    .locals 2

    .line 788
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 789
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 791
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final paste()Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x2

    const v2, 0x8000

    .line 278
    invoke-static {p0, v2, v0, v1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->editAction$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;ILjava/lang/Integer;ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final performGlobalAction(I)Z
    .locals 0

    .line 232
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->performGlobalAction(I)Z

    move-result p0

    return p0
.end method

.method public final pinch(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)Z
    .locals 10

    .line 209
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->displaySize()Landroid/graphics/Point;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 210
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v2, p2}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v1

    :goto_0
    if-eqz p3, :cond_1

    .line 211
    :goto_1
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    goto :goto_3

    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p3

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerX()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    goto :goto_2

    :cond_2
    move-object p3, v1

    :goto_2
    if-eqz p3, :cond_3

    goto :goto_1

    :cond_3
    iget p3, v0, Landroid/graphics/Point;->x:I

    div-int/lit8 p3, p3, 0x2

    :goto_3
    if-eqz p4, :cond_4

    .line 212
    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_5

    :cond_4
    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_4

    :cond_5
    move-object p2, v1

    :goto_4
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_5

    :cond_6
    iget p2, v0, Landroid/graphics/Point;->y:I

    div-int/lit8 p2, p2, 0x2

    :goto_5
    if-eqz p1, :cond_7

    .line 216
    new-instance p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    add-int/lit8 p4, p3, -0x50

    add-int/lit16 v0, p3, -0x104

    invoke-direct {p1, p4, p2, v0, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    new-instance p4, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    add-int/lit8 v0, p3, 0x50

    add-int/lit16 p3, p3, 0x104

    invoke-direct {p4, v0, p2, p3, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    invoke-static {p1, p4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_6

    .line 218
    :cond_7
    new-instance p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    add-int/lit16 p4, p3, -0x104

    add-int/lit8 v0, p3, -0x50

    invoke-direct {p1, p4, p2, v0, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    new-instance p4, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    add-int/lit16 v0, p3, 0x104

    add-int/lit8 p3, p3, 0x50

    invoke-direct {p4, v0, p2, p3, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    invoke-static {p1, p4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 215
    :goto_6
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    .line 220
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getA()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getB()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {v3, p3, p4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getC()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getD()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v3, p3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 221
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getA()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getB()I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p2, p3, p4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getC()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->getD()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p3, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 222
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 223
    new-instance p3, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1f4

    move-object v2, p3

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p1, p3}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 224
    new-instance p3, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x1f4

    move-object v4, p3

    move-object v5, p2

    invoke-direct/range {v4 .. v9}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p1, p3}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 225
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 226
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, p1, v1, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p0

    return p0
.end method

.method public final redo()Z
    .locals 2

    .line 401
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastUndoneText:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v1, 0x0

    .line 402
    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastUndoneText:Ljava/lang/String;

    .line 403
    invoke-virtual {p0, v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public final scroll(Ljava/lang/Integer;Lcom/ousha/voiceaccess/service/Direction;Z)Z
    .locals 4

    const-string v0, "direction"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 134
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v1, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 139
    sget-object v0, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/16 v2, 0x1000

    const/16 v3, 0x2000

    packed-switch v0, :pswitch_data_0

    .line 145
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 143
    :pswitch_0
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_RIGHT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v2

    goto :goto_1

    .line 142
    :pswitch_1
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_LEFT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v2

    goto :goto_1

    :pswitch_2
    move v2, v3

    .line 147
    :goto_1
    :pswitch_3
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz p3, :cond_2

    :goto_2
    const/4 p3, 0x5

    if-ge v1, p3, :cond_2

    .line 153
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p3

    if-eqz p3, :cond_1

    move v0, v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    if-eqz v0, :cond_3

    return v3

    .line 159
    :cond_3
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipeOnRect(Landroid/graphics/Rect;Lcom/ousha/voiceaccess/service/Direction;)Z

    move-result p0

    return p0

    .line 162
    :cond_4
    invoke-virtual {p0, p2, v0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipe(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public final selectAll()Z
    .locals 4

    .line 281
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 282
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 283
    :goto_0
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 284
    const-string v3, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 285
    const-string v0, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {v2, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 287
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/high16 v0, 0x20000

    invoke-virtual {p0, v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public final selectToEnd()Z
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 303
    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    :cond_1
    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->selectTo(I)Z

    move-result p0

    return p0
.end method

.method public final selectToStart()Z
    .locals 1

    const/4 v0, 0x0

    .line 300
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->selectTo(I)Z

    move-result p0

    return p0
.end method

.method public final setCheckedByLabel(Ljava/lang/String;Z)Z
    .locals 2

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 445
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->findByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 446
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isCheckable()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 447
    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->isChecked()Z

    move-result v0

    if-eq v0, p2, :cond_2

    .line 448
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p2

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->clickNode(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;)Z

    move-result p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public final setText(Ljava/lang/String;Ljava/lang/Integer;)Z
    .locals 3

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 245
    invoke-direct {p0, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->focusedEditableNode(Ljava/lang/Integer;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return p0

    .line 246
    :cond_0
    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastTextBeforeSet:Ljava/lang/String;

    .line 247
    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastUndoneText:Ljava/lang/String;

    .line 248
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 250
    const-string v0, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    .line 249
    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    const/high16 v0, 0x200000

    .line 253
    invoke-virtual {p2, v0, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 256
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 257
    const-string v1, "ACTION_ARGUMENT_SELECTION_START_INT"

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 258
    const-string v1, "ACTION_ARGUMENT_SELECTION_END_INT"

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/high16 p1, 0x20000

    .line 260
    invoke-virtual {p2, p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    :cond_2
    return p0
.end method

.method public final showKeyboard()Z
    .locals 1

    .line 409
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 410
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNode()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result p0

    return p0
.end method

.method public final swipe(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;Z)Z
    .locals 11

    const-string v2, "direction"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->displaySize()Landroid/graphics/Point;

    move-result-object v2

    if-eqz p2, :cond_0

    .line 167
    move-object v3, p2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iget-object v4, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v4, v3}, Lcom/ousha/voiceaccess/service/ScreenReader;->nodeByNumber(I)Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    .line 168
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipeOnRect(Landroid/graphics/Rect;Lcom/ousha/voiceaccess/service/Direction;)Z

    move-result v0

    return v0

    .line 169
    :cond_1
    sget-object v3, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x4

    const/4 v8, 0x2

    packed-switch v3, :pswitch_data_0

    .line 175
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :pswitch_0
    new-array v3, v7, [I

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v7

    aput v9, v3, v5

    iget v9, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v9, v8

    aput v9, v3, v4

    iget v9, v2, Landroid/graphics/Point;->x:I

    mul-int/2addr v9, v6

    div-int/2addr v9, v7

    aput v9, v3, v8

    iget v7, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v7, v8

    aput v7, v3, v6

    goto/16 :goto_1

    .line 174
    :pswitch_1
    new-array v3, v7, [I

    iget v9, v2, Landroid/graphics/Point;->x:I

    mul-int/2addr v9, v6

    div-int/2addr v9, v7

    aput v9, v3, v5

    iget v9, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v9, v8

    aput v9, v3, v4

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v7

    aput v9, v3, v8

    iget v7, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v7, v8

    aput v7, v3, v6

    goto :goto_1

    .line 173
    :pswitch_2
    new-array v3, v7, [I

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v7

    aput v9, v3, v5

    iget v9, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v9, v8

    aput v9, v3, v4

    iget v9, v2, Landroid/graphics/Point;->x:I

    mul-int/2addr v9, v6

    div-int/2addr v9, v7

    aput v9, v3, v8

    iget v7, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v7, v8

    aput v7, v3, v6

    goto :goto_1

    .line 172
    :pswitch_3
    new-array v3, v7, [I

    iget v9, v2, Landroid/graphics/Point;->x:I

    mul-int/2addr v9, v6

    div-int/2addr v9, v7

    aput v9, v3, v5

    iget v9, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v9, v8

    aput v9, v3, v4

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v7

    aput v9, v3, v8

    iget v7, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v7, v8

    aput v7, v3, v6

    goto :goto_1

    .line 171
    :pswitch_4
    new-array v3, v7, [I

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v8

    aput v9, v3, v5

    iget v9, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v9, v7

    aput v9, v3, v4

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v8

    aput v9, v3, v8

    iget v9, v2, Landroid/graphics/Point;->y:I

    mul-int/2addr v9, v6

    div-int/2addr v9, v7

    aput v9, v3, v6

    goto :goto_1

    .line 170
    :pswitch_5
    new-array v3, v7, [I

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v8

    aput v9, v3, v5

    iget v9, v2, Landroid/graphics/Point;->y:I

    mul-int/2addr v9, v6

    div-int/2addr v9, v7

    aput v9, v3, v4

    iget v9, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v9, v8

    aput v9, v3, v8

    iget v9, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v9, v7

    aput v9, v3, v6

    .line 176
    :goto_1
    new-instance v7, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    aget v5, v3, v5

    aget v4, v3, v4

    aget v9, v3, v8

    aget v3, v3, v6

    invoke-direct {v7, v5, v4, v9, v3}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    invoke-virtual {v7}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component1()I

    move-result v3

    .line 169
    invoke-virtual {v7}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component2()I

    move-result v4

    invoke-virtual {v7}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component3()I

    move-result v5

    invoke-virtual {v7}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component4()I

    move-result v6

    if-eqz p3, :cond_2

    .line 178
    sget-object v3, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    aget v1, v3, v1

    const/16 v3, 0xa

    packed-switch v1, :pswitch_data_1

    .line 184
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :pswitch_6
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v4, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v4, v8

    iget v5, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v5, v8

    iget v2, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v2, v8

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_2

    .line 183
    :pswitch_7
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v4, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v3

    iget v3, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v3, v8

    iget v5, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v5, v8

    iget v2, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v2, v8

    invoke-direct {v1, v4, v3, v5, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_2

    .line 182
    :pswitch_8
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v4, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v4, v8

    iget v5, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v5, v8

    iget v2, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v2, v8

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_2

    .line 181
    :pswitch_9
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v4, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v3

    iget v3, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v3, v8

    iget v5, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v5, v8

    iget v2, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v2, v8

    invoke-direct {v1, v4, v3, v5, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_2

    .line 180
    :pswitch_a
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v4, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v4, v8

    iget v5, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v5, v8

    iget v2, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v2, v8

    invoke-direct {v1, v4, v3, v5, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    goto :goto_2

    .line 179
    :pswitch_b
    new-instance v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;

    iget v4, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v4, v8

    iget v5, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v5, v3

    iget v3, v2, Landroid/graphics/Point;->x:I

    div-int/2addr v3, v8

    iget v2, v2, Landroid/graphics/Point;->y:I

    div-int/2addr v2, v8

    invoke-direct {v1, v4, v5, v3, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;-><init>(IIII)V

    .line 178
    :goto_2
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component1()I

    move-result v2

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component2()I

    move-result v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component3()I

    move-result v4

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$Quad;->component4()I

    move-result v5

    const/16 v7, 0x10

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    move-object v0, p0

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move-wide v5, v9

    .line 186
    invoke-static/range {v0 .. v8}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipePath$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;IIIIJILjava/lang/Object;)Z

    move-result v0

    return v0

    :cond_2
    const/16 v7, 0x10

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    move-object v0, p0

    move v1, v3

    move v2, v4

    move v3, v5

    move v4, v6

    move-wide v5, v9

    .line 188
    invoke-static/range {v0 .. v8}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->swipePath$default(Lcom/ousha/voiceaccess/service/ActionDispatcher;IIIIJILjava/lang/Object;)Z

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method

.method public final tapPoint(II)Z
    .locals 6

    .line 94
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 95
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 96
    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x50

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 98
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, p2}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p0

    return p0
.end method

.method public final toggleBluetooth(Z)Z
    .locals 3

    .line 613
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 615
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    check-cast v0, Landroid/content/Context;

    const-string v1, "android.permission.BLUETOOTH_CONNECT"

    .line 614
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 620
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "bluetooth"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.bluetooth.BluetoothManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/bluetooth/BluetoothManager;

    .line 621
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    if-eqz p1, :cond_2

    .line 622
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v2, p0

    :catch_0
    return v2
.end method

.method public final toggleWifi(Z)Z
    .locals 1

    .line 644
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.panel.action.WIFI"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x10000000

    .line 645
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 647
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public final undo()Z
    .locals 3

    .line 391
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastTextBeforeSet:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 392
    :cond_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->screenReader:Lcom/ousha/voiceaccess/service/ScreenReader;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenReader;->focusedEditable()Lcom/ousha/voiceaccess/service/ScreenNode;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getText()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    :cond_1
    const-string v1, ""

    :cond_2
    const/4 v2, 0x0

    .line 393
    iput-object v2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastTextBeforeSet:Ljava/lang/String;

    .line 394
    invoke-virtual {p0, v0, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setText(Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 396
    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher;->lastUndoneText:Ljava/lang/String;

    :cond_3
    return v0
.end method

.method public final unmute()Z
    .locals 2

    .line 592
    :try_start_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->audioManager()Landroid/media/AudioManager;

    move-result-object p0

    const/16 v0, 0x64

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/media/AudioManager;->adjustVolume(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final volumeDown()Z
    .locals 2

    .line 574
    :try_start_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->audioManager()Landroid/media/AudioManager;

    move-result-object p0

    const/4 v0, -0x1

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/media/AudioManager;->adjustVolume(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final volumeUp()Z
    .locals 1

    .line 565
    :try_start_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->audioManager()Landroid/media/AudioManager;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v0}, Landroid/media/AudioManager;->adjustVolume(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
