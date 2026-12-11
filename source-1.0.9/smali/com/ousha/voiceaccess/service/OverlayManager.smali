.class public final Lcom/ousha/voiceaccess/service/OverlayManager;
.super Ljava/lang/Object;
.source "OverlayManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/service/OverlayManager$Companion;,
        Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;,
        Lcom/ousha/voiceaccess/service/OverlayManager$TriangleView;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOverlayManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OverlayManager.kt\ncom/ousha/voiceaccess/service/OverlayManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,638:1\n1#2:639\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a3\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0007*\u0001\u000e\u0018\u0000 q2\u00020\u0001:\u0003qrsB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J0\u00102\u001a\u0002032\u0006\u00104\u001a\u00020\u00072\u0006\u00105\u001a\u00020\u00112\u0006\u00106\u001a\u00020\u00112\u0006\u00107\u001a\u00020\u00112\u0006\u00108\u001a\u00020\u0011H\u0002J\u0018\u00109\u001a\u00020\u00072\u0006\u0010:\u001a\u00020\u00112\u0006\u0010;\u001a\u00020\u0011H\u0002J\u000e\u0010<\u001a\u00020\u000c2\u0006\u0010=\u001a\u00020\u0011J\u0010\u0010>\u001a\u00020\u00112\u0006\u0010?\u001a\u00020\u0011H\u0002J\u0008\u0010@\u001a\u000203H\u0002J\u0010\u0010A\u001a\u0004\u0018\u00010B2\u0006\u0010C\u001a\u00020\u0011J\u0006\u0010D\u001a\u000203J\u0006\u0010E\u001a\u000203J\u0006\u0010F\u001a\u000203J\u0008\u0010G\u001a\u000203H\u0002J\u0006\u0010H\u001a\u000203J\u0008\u0010I\u001a\u000203H\u0002J\u0006\u0010J\u001a\u000203J\u0006\u0010K\u001a\u000203J\u0008\u0010L\u001a\u000203H\u0002J\u0006\u0010M\u001a\u000203J\u0008\u0010N\u001a\u000203H\u0002J\u0010\u0010O\u001a\u00020\u00072\u0006\u0010P\u001a\u00020\u001aH\u0002J\u0010\u0010Q\u001a\u00020\u00072\u0006\u0010R\u001a\u00020\u0011H\u0002J(\u0010S\u001a\u00020T2\u0006\u00105\u001a\u00020\u00112\u0006\u00106\u001a\u00020\u00112\u0006\u00107\u001a\u00020\u00112\u0006\u00108\u001a\u00020\u0011H\u0002J\u0010\u0010U\u001a\n W*\u0004\u0018\u00010V0VH\u0002J\u0010\u0010X\u001a\u0002032\u0006\u00104\u001a\u00020\u0007H\u0002J\u001a\u0010Y\u001a\u00020Z2\u0006\u0010[\u001a\u00020\u00112\u0008\u0008\u0002\u0010\\\u001a\u00020\u0011H\u0002J\u000e\u0010]\u001a\u0002032\u0006\u0010^\u001a\u00020\u001aJ\u000e\u0010_\u001a\u0002032\u0006\u0010^\u001a\u00020\u001aJ\u000e\u0010`\u001a\u0002032\u0006\u0010a\u001a\u00020\u000cJ\u0010\u0010b\u001a\u0002032\u0006\u0010a\u001a\u00020\u000cH\u0002J\u000e\u0010c\u001a\u0002032\u0006\u0010d\u001a\u00020\u000cJ\u000e\u0010e\u001a\u0002032\u0006\u0010^\u001a\u00020\u001aJ\u0008\u0010f\u001a\u000203H\u0002J\u000e\u0010g\u001a\u0002032\u0006\u0010h\u001a\u00020iJ\u0006\u0010j\u001a\u000203J\u0014\u0010k\u001a\u0002032\u000c\u0010l\u001a\u0008\u0012\u0004\u0012\u00020i0mJ\u0014\u0010n\u001a\u0002032\u000c\u0010l\u001a\u0008\u0012\u0004\u0012\u00020i0mJ\u0010\u0010o\u001a\u00020\n2\u0006\u0010?\u001a\u00020\nH\u0002J\u000e\u0010p\u001a\u00020\u000c2\u0006\u0010C\u001a\u00020\u0011R\u001e\u0010\u0005\u001a\u0012\u0012\u0004\u0012\u00020\u00070\u0006j\u0008\u0012\u0004\u0012\u00020\u0007`\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u0008\u0018\u00010\u001cR\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u001d\u001a\u00020\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001fR\u0010\u0010 \u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010#\u001a\u0012\u0012\u0004\u0012\u00020\u00070\u0006j\u0008\u0012\u0004\u0012\u00020\u0007`\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010%\u001a\u00020\u000c2\u0006\u0010$\u001a\u00020\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\u001fR\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010)\u001a\u0012\u0012\u0004\u0012\u00020\u00070\u0006j\u0008\u0012\u0004\u0012\u00020\u0007`\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010*\u001a\u00020\u000c2\u0006\u0010$\u001a\u00020\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010\u001fR\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006t"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/OverlayManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "borderViews",
        "Ljava/util/ArrayList;",
        "Landroid/view/View;",
        "Lkotlin/collections/ArrayList;",
        "density",
        "",
        "dotsOn",
        "",
        "dotsRunnable",
        "com/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1",
        "Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;",
        "dotsStep",
        "",
        "dotsView",
        "Landroid/widget/TextView;",
        "feedbackAdded",
        "feedbackRoot",
        "Landroid/widget/LinearLayout;",
        "focusFrameView",
        "gridAdded",
        "gridSizeName",
        "",
        "gridView",
        "Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;",
        "gridVisible",
        "getGridVisible",
        "()Z",
        "heardView",
        "hintContainer",
        "hintView",
        "labelViews",
        "<set-?>",
        "labelsVisible",
        "getLabelsVisible",
        "mainHandler",
        "Landroid/os/Handler;",
        "numberViews",
        "numbersVisible",
        "getNumbersVisible",
        "progressView",
        "Landroid/widget/ProgressBar;",
        "resultView",
        "scaledDensity",
        "windowManager",
        "Landroid/view/WindowManager;",
        "add",
        "",
        "view",
        "x",
        "y",
        "w",
        "h",
        "borderView",
        "width",
        "height",
        "changeGridSize",
        "delta",
        "dp",
        "v",
        "ensureFeedbackBar",
        "gridCellCenter",
        "Landroid/graphics/Point;",
        "n",
        "hideAll",
        "hideFeedbackBar",
        "hideFocusFrame",
        "hideFocusFrameLocked",
        "hideGrid",
        "hideGridLocked",
        "hideHint",
        "hideLabels",
        "hideLabelsLocked",
        "hideNumbers",
        "hideNumbersLocked",
        "nameLabelView",
        "name",
        "numberLabelView",
        "number",
        "overlayParams",
        "Landroid/view/WindowManager$LayoutParams;",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "remove",
        "roundedBg",
        "Landroid/graphics/drawable/GradientDrawable;",
        "color",
        "radiusDp",
        "setHeard",
        "text",
        "setHint",
        "setListening",
        "active",
        "setListeningLocked",
        "setProgress",
        "show",
        "setResult",
        "showFeedbackBarLocked",
        "showFocusFrame",
        "node",
        "Lcom/ousha/voiceaccess/service/ScreenNode;",
        "showGrid",
        "showLabels",
        "nodes",
        "",
        "showNumbers",
        "sp",
        "zoomGrid",
        "Companion",
        "GridOverlayView",
        "TriangleView",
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
.field public static final Companion:Lcom/ousha/voiceaccess/service/OverlayManager$Companion;

.field public static final GRID_MAX_DEPTH:I = 0x3

.field private static final GRID_SIZES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final borderViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final density:F

.field private dotsOn:Z

.field private final dotsRunnable:Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;

.field private dotsStep:I

.field private dotsView:Landroid/widget/TextView;

.field private feedbackAdded:Z

.field private feedbackRoot:Landroid/widget/LinearLayout;

.field private focusFrameView:Landroid/view/View;

.field private gridAdded:Z

.field private gridSizeName:Ljava/lang/String;

.field private gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

.field private heardView:Landroid/widget/TextView;

.field private hintContainer:Landroid/widget/LinearLayout;

.field private hintView:Landroid/widget/TextView;

.field private final labelViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private labelsVisible:Z

.field private final mainHandler:Landroid/os/Handler;

.field private final numberViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private numbersVisible:Z

.field private progressView:Landroid/widget/ProgressBar;

.field private resultView:Landroid/widget/TextView;

.field private final scaledDensity:F

.field private final windowManager:Landroid/view/WindowManager;


# direct methods
.method public static synthetic $r8$lambda$0Tu5HDJFuRjx6PrFOzQOg4v5oHE(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setHeard$lambda$26(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4Eg1mVQr0OfFCLMwLdXZAaqPljw(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideLabels$lambda$15(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6Ei1xU5C4J3ZUColNNXVeujHfb0(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setResult$lambda$27(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8CN7ZlysI0O2K0c5vU9y9v2ovvQ(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListening$lambda$28(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$E_9cCJD5wWwitapmI_rA1bSQXC4(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setProgress$lambda$29(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$MBuJAEkHtOPmZr1A7Rwk2qqpGuk(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideGrid$lambda$41(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RbvzBTsnjWn4CI45bwdd1AsE3f4(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideNumbers$lambda$13(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UHh6n7RainzB3l-5eEsLrtOCpXE(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setHint$lambda$30(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_svAdRslUMKGGr_6qEROtDCgVoQ(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showGrid$lambda$40(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bMRNIdgciufQ3cdJ4JUbdEcNnPI(Lcom/ousha/voiceaccess/service/OverlayManager;Lcom/ousha/voiceaccess/service/ScreenNode;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFocusFrame$lambda$36(Lcom/ousha/voiceaccess/service/OverlayManager;Lcom/ousha/voiceaccess/service/ScreenNode;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dQr2CodDsMYGIN3ZMe7Pe2AblFE(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideAll$lambda$46(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hp01jV1RJ_DoPLJ0yFHweQz1BC0(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFeedbackBar$lambda$33(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l8iEu5dpotSLl_II9mspvZ2kNxk(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->showNumbers$lambda$12(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rxxaV_-JNMuu3wjgSl-477KVDOE(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->showLabels$lambda$14(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ufG-bWpeHsM1vdSjABMCBox1KDU(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideHint$lambda$31(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zanPnO8RllOzMeBw6R3KfmkISAo(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 0

    invoke-static {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFocusFrame$lambda$37(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/ousha/voiceaccess/service/OverlayManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/service/OverlayManager;->Companion:Lcom/ousha/voiceaccess/service/OverlayManager$Companion;

    const/4 v0, 0x5

    .line 51
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "smallest"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "small"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "medium"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "large"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "largest"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/service/OverlayManager;->GRID_SIZES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    .line 66
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->windowManager:Landroid/view/WindowManager;

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->density:F

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iput p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->scaledDensity:F

    .line 79
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numberViews:Ljava/util/ArrayList;

    .line 80
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelViews:Ljava/util/ArrayList;

    .line 81
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->borderViews:Ljava/util/ArrayList;

    .line 254
    new-instance p1, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;

    invoke-direct {p1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsRunnable:Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;

    .line 466
    const-string p1, "medium"

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridSizeName:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getDotsOn$p(Lcom/ousha/voiceaccess/service/OverlayManager;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsOn:Z

    return p0
.end method

.method public static final synthetic access$getDotsStep$p(Lcom/ousha/voiceaccess/service/OverlayManager;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsStep:I

    return p0
.end method

.method public static final synthetic access$getDotsView$p(Lcom/ousha/voiceaccess/service/OverlayManager;)Landroid/widget/TextView;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsView:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$getGRID_SIZES$cp()Ljava/util/List;
    .locals 1

    .line 47
    sget-object v0, Lcom/ousha/voiceaccess/service/OverlayManager;->GRID_SIZES:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getMainHandler$p(Lcom/ousha/voiceaccess/service/OverlayManager;)Landroid/os/Handler;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$setDotsStep$p(Lcom/ousha/voiceaccess/service/OverlayManager;I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsStep:I

    return-void
.end method

.method public static final synthetic access$sp(Lcom/ousha/voiceaccess/service/OverlayManager;F)F
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result p0

    return p0
.end method

.method private final add(Landroid/view/View;IIII)V
    .locals 1

    .line 104
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->windowManager:Landroid/view/WindowManager;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/ousha/voiceaccess/service/OverlayManager;->overlayParams(IIII)Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, p1, p0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private final borderView(II)Landroid/view/View;
    .locals 4

    .line 178
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 179
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x0

    .line 180
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v3, 0x1

    .line 181
    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result p0

    const-string v3, "#80FFFFFF"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, p0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 182
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 179
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 184
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private final dp(I)I
    .locals 0

    int-to-float p1, p1

    .line 71
    iget p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private final ensureFeedbackBar()V
    .locals 14

    .line 264
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    return-void

    .line 265
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 266
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xe6

    const/16 v3, 0x14

    .line 267
    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v2, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0x8

    .line 268
    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 270
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 271
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 272
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 275
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 276
    const-string v8, "\u25cf\u25cb\u25cb"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41400000    # 12.0f

    .line 277
    invoke-direct {p0, v8}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result v8

    invoke-virtual {v7, v5, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 278
    const-string v8, "#FFB300"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 279
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x24

    invoke-direct {p0, v9}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v9

    const/16 v10, 0x12

    invoke-direct {p0, v10}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    iput-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsView:Landroid/widget/TextView;

    .line 282
    new-instance v7, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    const-string v8, ""

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v9, 0x41900000    # 18.0f

    .line 284
    invoke-direct {p0, v9}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result v9

    invoke-virtual {v7, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v9, -0x1

    .line 285
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 286
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 287
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    iput-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->heardView:Landroid/widget/TextView;

    .line 291
    iget-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsView:Landroid/widget/TextView;

    check-cast v7, Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    iget-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->heardView:Landroid/widget/TextView;

    check-cast v7, Landroid/view/View;

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 294
    new-instance v7, Landroid/widget/TextView;

    iget-object v10, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 295
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41800000    # 16.0f

    .line 296
    invoke-direct {p0, v10}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result v11

    invoke-virtual {v7, v5, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 297
    const-string v11, "#BDBDBD"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 298
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 294
    iput-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->resultView:Landroid/widget/TextView;

    .line 300
    new-instance v7, Landroid/widget/ProgressBar;

    iget-object v11, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    const/4 v12, 0x0

    const v13, 0x1010078

    invoke-direct {v7, v11, v12, v13}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 301
    invoke-virtual {v7, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 302
    invoke-virtual {v7, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 303
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x4

    .line 304
    invoke-direct {p0, v12}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v12

    .line 303
    invoke-direct {v11, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v11}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    iput-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->progressView:Landroid/widget/ProgressBar;

    .line 308
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v11, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v7, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 310
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 308
    iput-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    .line 312
    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$TriangleView;

    iget-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v1, v7}, Lcom/ousha/voiceaccess/service/OverlayManager$TriangleView;-><init>(Landroid/content/Context;)V

    .line 313
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v11

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v12

    invoke-direct {v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 314
    invoke-direct {p0, v6}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 313
    check-cast v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v7}, Lcom/ousha/voiceaccess/service/OverlayManager$TriangleView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 318
    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    invoke-direct {p0, v10}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result v7

    invoke-virtual {v6, v5, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 320
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 321
    const-string v5, "#37474F"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-direct {p0, v5, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0xa

    .line 322
    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v3

    invoke-virtual {v6, v5, v7, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 317
    iput-object v6, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintView:Landroid/widget/TextView;

    .line 324
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 325
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintView:Landroid/widget/TextView;

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    check-cast v4, Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->resultView:Landroid/widget/TextView;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 328
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->progressView:Landroid/widget/ProgressBar;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->heardView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->resultView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintView:Landroid/widget/TextView;

    invoke-static {v0, v4, v1, v2, v3}, Lcom/ousha/voiceaccess/fix/RtlBanner;->apply(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 330
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    return-void
.end method

.method private static final hideAll$lambda$46(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 627
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideNumbersLocked()V

    .line 628
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideLabelsLocked()V

    .line 629
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideGridLocked()V

    .line 630
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFocusFrameLocked()V

    const/4 v0, 0x0

    .line 631
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListeningLocked(Z)V

    .line 632
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    check-cast v1, Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->remove(Landroid/view/View;)V

    .line 633
    :cond_0
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackAdded:Z

    const/4 v0, 0x0

    .line 634
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    return-void
.end method

.method private static final hideFeedbackBar$lambda$33(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 420
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListeningLocked(Z)V

    .line 421
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    check-cast v1, Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->remove(Landroid/view/View;)V

    .line 422
    :cond_0
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackAdded:Z

    const/4 v0, 0x0

    .line 423
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    .line 424
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsView:Landroid/widget/TextView;

    .line 425
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->heardView:Landroid/widget/TextView;

    .line 426
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->resultView:Landroid/widget/TextView;

    .line 427
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->progressView:Landroid/widget/ProgressBar;

    .line 428
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    .line 429
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintView:Landroid/widget/TextView;

    return-void
.end method

.method private static final hideFocusFrame$lambda$37(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 454
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFocusFrameLocked()V

    return-void
.end method

.method private final hideFocusFrameLocked()V
    .locals 1

    .line 458
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->focusFrameView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->remove(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 459
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->focusFrameView:Landroid/view/View;

    return-void
.end method

.method private static final hideGrid$lambda$41(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 568
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideGridLocked()V

    return-void
.end method

.method private final hideGridLocked()V
    .locals 2

    .line 572
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    if-eqz v0, :cond_0

    .line 574
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->windowManager:Landroid/view/WindowManager;

    check-cast v0, Landroid/view/View;

    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 579
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    const/4 v0, 0x0

    .line 580
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridAdded:Z

    return-void
.end method

.method private static final hideHint$lambda$31(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 415
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private static final hideLabels$lambda$15(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideLabelsLocked()V

    return-void
.end method

.method private final hideLabelsLocked()V
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->remove(Landroid/view/View;)V

    goto :goto_0

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 238
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelsVisible:Z

    return-void
.end method

.method private static final hideNumbers$lambda$13(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideNumbersLocked()V

    return-void
.end method

.method private final hideNumbersLocked()V
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numberViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->remove(Landroid/view/View;)V

    goto :goto_0

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numberViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 212
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->borderViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->remove(Landroid/view/View;)V

    goto :goto_1

    .line 213
    :cond_1
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->borderViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numbersVisible:Z

    return-void
.end method

.method private final nameLabelView(Ljava/lang/String;)Landroid/view/View;
    .locals 9

    .line 153
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 154
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 155
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x96

    const/16 v3, 0xf3

    const/16 v4, 0xd2

    const/16 v5, 0x21

    .line 156
    invoke-static {v4, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v3, 0x3

    invoke-direct {p0, v2, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    .line 157
    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v3

    const/4 v4, 0x2

    invoke-direct {p0, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v1, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 159
    new-instance v3, Landroid/view/View;

    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v5, -0x1

    .line 160
    invoke-direct {p0, v5, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x14

    invoke-direct {p0, v7}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v7

    const/16 v8, 0x9

    invoke-direct {p0, v8}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 164
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result p1

    invoke-virtual {v6, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 166
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 168
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 171
    invoke-direct {p0, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    .line 168
    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    check-cast v6, Landroid/view/View;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final numberLabelView(I)Landroid/view/View;
    .locals 7

    .line 127
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 128
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 129
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xd2

    .line 130
    invoke-static {v2, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v3, 0x3

    invoke-direct {p0, v2, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x1

    .line 131
    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 134
    const-string v3, "#FFB300"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    invoke-direct {p0, v3, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 135
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v5

    const/16 v6, 0x9

    invoke-direct {p0, v6}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 138
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x40c00000    # 6.0f

    .line 139
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->sp(F)F

    move-result p1

    invoke-virtual {v3, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, -0x1

    .line 140
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 141
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 144
    invoke-direct {p0, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    .line 141
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private final overlayParams(IIII)Landroid/view/WindowManager$LayoutParams;
    .locals 6

    .line 89
    new-instance p0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x118

    const/4 v5, -0x3

    const/16 v3, 0x7f0

    move-object v0, p0

    move v1, p3

    move v2, p4

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const p3, 0x800033

    .line 97
    iput p3, p0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 98
    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 99
    iput p2, p0, Landroid/view/WindowManager$LayoutParams;->y:I

    return-object p0
.end method

.method private final prefs()Landroid/content/SharedPreferences;
    .locals 2

    .line 75
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    const-string v0, "soutak_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private final remove(Landroid/view/View;)V
    .locals 0

    .line 112
    :try_start_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->windowManager:Landroid/view/WindowManager;

    invoke-interface {p0, p1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private final roundedBg(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 119
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 120
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 121
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 122
    invoke-direct {p0, p2}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method static synthetic roundedBg$default(Lcom/ousha/voiceaccess/service/OverlayManager;IIILjava/lang/Object;)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x4

    .line 118
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/OverlayManager;->roundedBg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static final setHeard$lambda$26(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 370
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFeedbackBarLocked()V

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/RtlBanner;->heard(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 371
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->heardView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p1, 0x1

    .line 372
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListeningLocked(Z)V

    return-void
.end method

.method private static final setHint$lambda$30(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 408
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFeedbackBarLocked()V

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/RtlBanner;->hint(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 409
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 410
    :goto_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->hintContainer:Landroid/widget/LinearLayout;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private static final setListening$lambda$28(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 384
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager;->setListeningLocked(Z)V

    return-void
.end method

.method private final setListeningLocked(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 389
    iget-boolean p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsOn:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    .line 390
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsOn:Z

    .line 391
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsRunnable:Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;

    check-cast p0, Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 394
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsOn:Z

    .line 395
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsRunnable:Lcom/ousha/voiceaccess/service/OverlayManager$dotsRunnable$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 396
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->dotsView:Landroid/widget/TextView;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "\u25cb\u25cb\u25cb"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static final setProgress$lambda$29(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 402
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->progressView:Landroid/widget/ProgressBar;

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private static final setResult$lambda$27(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 378
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->showFeedbackBarLocked()V

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/RtlBanner;->result(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 379
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->resultView:Landroid/widget/TextView;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private final showFeedbackBarLocked()V
    .locals 8

    .line 357
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->ensureFeedbackBar()V

    .line 358
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackAdded:Z

    if-nez v0, :cond_0

    .line 359
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 361
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackRoot:Landroid/widget/LinearLayout;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v1

    check-cast v3, Landroid/view/View;

    .line 362
    iget v6, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/4 v7, -0x2

    const/4 v4, 0x0

    const/16 v5, 0x1e

    invoke-direct {p0, v5}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v5

    move-object v2, p0

    .line 360
    invoke-direct/range {v2 .. v7}, Lcom/ousha/voiceaccess/service/OverlayManager;->add(Landroid/view/View;IIII)V

    const/4 v0, 0x1

    .line 364
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->feedbackAdded:Z

    :cond_0
    return-void
.end method

.method private static final showFocusFrame$lambda$36(Lcom/ousha/voiceaccess/service/OverlayManager;Lcom/ousha/voiceaccess/service/ScreenNode;)V
    .locals 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 440
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideFocusFrameLocked()V

    .line 441
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 442
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, 0x0

    .line 443
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v3, 0x3

    .line 444
    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->dp(I)I

    move-result v3

    const-string v4, "#2196F3"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 445
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 442
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 448
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v3, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v4, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v6

    move-object v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/ousha/voiceaccess/service/OverlayManager;->add(Landroid/view/View;IIII)V

    .line 449
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->focusFrameView:Landroid/view/View;

    return-void
.end method

.method private static final showGrid$lambda$40(Lcom/ousha/voiceaccess/service/OverlayManager;)V
    .locals 10

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 536
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridAdded:Z

    if-eqz v0, :cond_0

    return-void

    .line 537
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "grid_size"

    const-string v2, "medium"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, v0

    :goto_0
    iput-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridSizeName:Ljava/lang/String;

    .line 538
    sget-object v0, Lcom/ousha/voiceaccess/service/OverlayManager;->Companion:Lcom/ousha/voiceaccess/service/OverlayManager$Companion;

    invoke-virtual {v0, v2}, Lcom/ousha/voiceaccess/service/OverlayManager$Companion;->gridCellsFor(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 539
    iget-object v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 540
    new-instance v3, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    iget-object v4, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-direct {v3, p0, v4}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Landroid/content/Context;)V

    .line 541
    invoke-virtual {v3, v1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setCols(I)V

    .line 542
    invoke-virtual {v3, v0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setRows(I)V

    .line 543
    new-instance v0, Landroid/graphics/RectF;

    iget v1, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-direct {v0, v4, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setOrigin(Landroid/graphics/RectF;)V

    const/4 v0, 0x0

    .line 544
    invoke-virtual {v3, v0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setDepth(I)V

    .line 546
    iput-object v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    .line 548
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->windowManager:Landroid/view/WindowManager;

    .line 549
    check-cast v3, Landroid/view/View;

    .line 550
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x118

    const/4 v9, -0x3

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/16 v7, 0x7f0

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 548
    invoke-interface {v0, v3, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 560
    iput-boolean v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridAdded:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static final showLabels$lambda$14(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V
    .locals 9

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$nodes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideLabelsLocked()V

    .line 220
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/service/ScreenNode;

    .line 221
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->label()Ljava/lang/String;

    move-result-object v1

    .line 222
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 223
    :cond_0
    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/OverlayManager;->nameLabelView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 224
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v5, v2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/4 v7, -0x2

    const/4 v8, -0x2

    move-object v3, p0

    move-object v4, v1

    invoke-direct/range {v3 .. v8}, Lcom/ousha/voiceaccess/service/OverlayManager;->add(Landroid/view/View;IIII)V

    .line 225
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelViews:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 227
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelsVisible:Z

    return-void
.end method

.method private static final showNumbers$lambda$12(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V
    .locals 11

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$nodes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->hideNumbersLocked()V

    .line 190
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "show_borders"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 191
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/service/ScreenNode;

    .line 192
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNumber()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/ousha/voiceaccess/service/OverlayManager;->numberLabelView(I)Landroid/view/View;

    move-result-object v3

    .line 193
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v6, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->top:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v8, -0x2

    const/4 v9, -0x2

    move-object v4, p0

    move-object v5, v3

    invoke-direct/range {v4 .. v9}, Lcom/ousha/voiceaccess/service/OverlayManager;->add(Landroid/view/View;IIII)V

    .line 194
    iget-object v4, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numberViews:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/ousha/voiceaccess/service/OverlayManager;->borderView(II)Landroid/view/View;

    move-result-object v3

    .line 197
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v7, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v8, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ScreenNode;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v10

    move-object v5, p0

    move-object v6, v3

    invoke-direct/range {v5 .. v10}, Lcom/ousha/voiceaccess/service/OverlayManager;->add(Landroid/view/View;IIII)V

    .line 198
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->borderViews:Ljava/util/ArrayList;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 201
    iput-boolean p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numbersVisible:Z

    return-void
.end method

.method private final sp(F)F
    .locals 0

    .line 72
    iget p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->scaledDensity:F

    mul-float/2addr p1, p0

    return p1
.end method


# virtual methods
.method public final changeGridSize(I)Z
    .locals 5

    .line 585
    sget-object v0, Lcom/ousha/voiceaccess/service/OverlayManager;->GRID_SIZES:Ljava/util/List;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridSizeName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ltz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    :goto_1
    add-int/2addr p1, v1

    .line 586
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {p1, v4, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    if-ne p1, v1, :cond_2

    .line 587
    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridAdded:Z

    if-eqz v1, :cond_2

    return v4

    .line 588
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridSizeName:Ljava/lang/String;

    .line 589
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/OverlayManager;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "grid_size"

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridSizeName:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 590
    iget-boolean p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridAdded:Z

    if-eqz p1, :cond_3

    .line 591
    sget-object p1, Lcom/ousha/voiceaccess/service/OverlayManager;->Companion:Lcom/ousha/voiceaccess/service/OverlayManager$Companion;

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridSizeName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/OverlayManager$Companion;->gridCellsFor(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object p1

    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 592
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    if-eqz v1, :cond_3

    .line 593
    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setCols(I)V

    .line 594
    invoke-virtual {v1, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setRows(I)V

    .line 595
    new-instance p1, Landroid/graphics/RectF;

    .line 597
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    .line 598
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p0, p0

    const/4 v2, 0x0

    .line 595
    invoke-direct {p1, v2, v2, v0, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setOrigin(Landroid/graphics/RectF;)V

    .line 600
    invoke-virtual {v1, v4}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setDepth(I)V

    .line 601
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->postInvalidate()V

    :cond_3
    return v3
.end method

.method public final getGridVisible()Z
    .locals 0

    .line 469
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridAdded:Z

    return p0
.end method

.method public final getLabelsVisible()Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->labelsVisible:Z

    return p0
.end method

.method public final getNumbersVisible()Z
    .locals 0

    .line 83
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->numbersVisible:Z

    return p0
.end method

.method public final gridCellCenter(I)Landroid/graphics/Point;
    .locals 1

    .line 619
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 620
    :cond_0
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cellRect(I)Landroid/graphics/RectF;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 621
    :cond_1
    new-instance p1, Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    float-to-int p0, p0

    invoke-direct {p1, v0, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method public final hideAll()V
    .locals 2

    .line 626
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda12;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final hideFeedbackBar()V
    .locals 2

    .line 419
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda15;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final hideFocusFrame()V
    .locals 2

    .line 454
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final hideGrid()V
    .locals 2

    .line 568
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda10;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final hideHint()V
    .locals 2

    .line 415
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda11;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final hideLabels()V
    .locals 2

    .line 232
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda9;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final hideNumbers()V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda13;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setHeard(Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 369
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda3;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setHint(Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 407
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda8;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setListening(Z)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->hideNow(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    .line 384
    :goto_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda6;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setProgress(Z)V
    .locals 2

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    .line 401
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda7;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setResult(Ljava/lang/String;)V
    .locals 2

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FeedbackTimer;->schedule(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 377
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda1;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final showFocusFrame(Lcom/ousha/voiceaccess/service/ScreenNode;)V
    .locals 2

    const-string v0, "node"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda5;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Lcom/ousha/voiceaccess/service/ScreenNode;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final showGrid()V
    .locals 2

    .line 535
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda2;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final showLabels(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ScreenNode;",
            ">;)V"
        }
    .end annotation

    const-string v0, "nodes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda14;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final showNumbers(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ScreenNode;",
            ">;)V"
        }
    .end annotation

    const-string v0, "nodes"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$$ExternalSyntheticLambda4;-><init>(Lcom/ousha/voiceaccess/service/OverlayManager;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final zoomGrid(I)Z
    .locals 3

    .line 609
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager;->gridView:Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 610
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->getDepth()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    return v0

    .line 611
    :cond_1
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cellRect(I)Landroid/graphics/RectF;

    move-result-object p1

    if-nez p1, :cond_2

    return v0

    .line 612
    :cond_2
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setOrigin(Landroid/graphics/RectF;)V

    .line 613
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->getDepth()I

    move-result p1

    const/4 v0, 0x1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->setDepth(I)V

    .line 614
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->postInvalidate()V

    return v0
.end method
