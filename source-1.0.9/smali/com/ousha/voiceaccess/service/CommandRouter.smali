.class public final Lcom/ousha/voiceaccess/service/CommandRouter;
.super Ljava/lang/Object;
.source "CommandRouter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCommandRouter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CommandRouter.kt\ncom/ousha/voiceaccess/service/CommandRouter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,717:1\n1559#2:718\n1590#2,4:719\n1549#2:723\n1620#2,3:724\n1549#2:727\n1620#2,3:728\n1549#2:732\n1620#2,3:733\n1549#2:736\n1620#2,3:737\n1#3:731\n*S KotlinDebug\n*F\n+ 1 CommandRouter.kt\ncom/ousha/voiceaccess/service/CommandRouter\n*L\n215#1:718\n215#1:719,4\n265#1:723\n265#1:724,3\n327#1:727\n327#1:728,3\n453#1:732\n453#1:733,3\n701#1:736\n701#1:737,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0080\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0018\u00002\u00020\u0001:\u0001MB-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u001e\u0008\u0002\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\u0006\u0012\u000c\u0012\n\u0018\u00010\u0007j\u0004\u0018\u0001`\u0008\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\tJ\u001a\u0010#\u001a\u0004\u0018\u00010\u00062\u000e\u0010$\u001a\n\u0018\u00010\u0007j\u0004\u0018\u0001`\u0008H\u0002J\u0016\u0010%\u001a\u00020\u001a2\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0015H\u0002J \u0010\'\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u00062\u0006\u0010)\u001a\u00020\u00062\u0006\u0010*\u001a\u00020\u001aH\u0002J\u0006\u0010+\u001a\u00020,J \u0010-\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u00062\u0006\u0010.\u001a\u00020\u00062\u0006\u0010/\u001a\u00020\u001aH\u0002J\u0008\u00100\u001a\u00020\u001aH\u0002J\u0012\u00101\u001a\u0004\u0018\u0001022\u0006\u0010(\u001a\u00020\u0006H\u0002J\u0010\u00103\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u0006H\u0002J\u001a\u00104\u001a\u00020\u001a2\u0006\u00105\u001a\u0002062\u0008\u0008\u0002\u00107\u001a\u00020\u0006H\u0002J\u0010\u00108\u001a\u00020\u001a2\u0006\u00105\u001a\u000206H\u0002J\u0018\u00109\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u00062\u0006\u0010:\u001a\u00020\u0006H\u0002J\u0010\u0010;\u001a\u00020\u001a2\u0006\u0010<\u001a\u00020\u0006H\u0002J\u001f\u0010=\u001a\u0004\u0018\u00010>2\u0006\u0010?\u001a\u00020@2\u0006\u0010(\u001a\u00020\u0006H\u0002\u00a2\u0006\u0002\u0010AJ\u0010\u0010B\u001a\u00020\u001a2\u0006\u0010C\u001a\u00020\u0006H\u0002J\u0018\u0010D\u001a\u00020\u00062\u0006\u0010(\u001a\u00020\u00062\u0006\u0010.\u001a\u00020\u0006H\u0002J\u0016\u0010E\u001a\u00020\u001a2\u0006\u0010?\u001a\u00020@2\u0006\u0010F\u001a\u00020\u0006J\u0010\u0010G\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u0006H\u0002J\u0018\u0010H\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u00062\u0006\u0010I\u001a\u000202H\u0002J\u0018\u0010J\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u00062\u0006\u0010K\u001a\u00020\u001aH\u0002J\u0010\u0010L\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020\u0006H\u0002R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\r8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\u000fR$\u0010\u0004\u001a\u0018\u0012\u0004\u0012\u00020\u0006\u0012\u000c\u0012\n\u0018\u00010\u0007j\u0004\u0018\u0001`\u0008\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u00020\u00118BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0017\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R9\u0010\u0018\u001a \u0012\u001c\u0012\u001a\u0012\u0004\u0012\u00020\u0006\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u001a0\u00050\u00190\u00158BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001d\u0010\u001e\u001a\u0004\u0008\u001b\u0010\u001cR\u0014\u0010\u001f\u001a\u00020 8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008!\u0010\"R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006N"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/CommandRouter;",
        "",
        "service",
        "Lcom/ousha/voiceaccess/service/SoutakService;",
        "learnedLookup",
        "Lkotlin/Function1;",
        "",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
        "Lcom/ousha/voiceaccess/engine/LearnedEntry;",
        "(Lcom/ousha/voiceaccess/service/SoutakService;Lkotlin/jvm/functions/Function1;)V",
        "clipPlayer",
        "Lcom/ousha/voiceaccess/service/ClipPlayer;",
        "dispatcher",
        "Lcom/ousha/voiceaccess/service/ActionDispatcher;",
        "getDispatcher",
        "()Lcom/ousha/voiceaccess/service/ActionDispatcher;",
        "overlays",
        "Lcom/ousha/voiceaccess/service/OverlayManager;",
        "getOverlays",
        "()Lcom/ousha/voiceaccess/service/OverlayManager;",
        "pendingOptions",
        "",
        "Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;",
        "pendingPhoneCandidates",
        "phraseTable",
        "Lkotlin/Pair;",
        "",
        "getPhraseTable",
        "()Ljava/util/List;",
        "phraseTable$delegate",
        "Lkotlin/Lazy;",
        "screenReader",
        "Lcom/ousha/voiceaccess/service/ScreenReader;",
        "getScreenReader",
        "()Lcom/ousha/voiceaccess/service/ScreenReader;",
        "appPackageOf",
        "entry",
        "askWhich",
        "options",
        "checkByRemainder",
        "text",
        "verb",
        "checked",
        "clearPending",
        "",
        "clickByRemainder",
        "matchedForm",
        "longClick",
        "copyPhoneNumber",
        "directionIn",
        "Lcom/ousha/voiceaccess/service/Direction;",
        "dismissOrDelete",
        "exec",
        "action",
        "Lcom/ousha/voiceaccess/service/ServiceAction;",
        "clip",
        "execSilent",
        "insertPunctuation",
        "mark",
        "notUnderstood",
        "hint",
        "numberFromMatch",
        "",
        "match",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;",
        "(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Ljava/lang/Integer;",
        "openAppFlow",
        "name",
        "remainderAfter",
        "route",
        "rawNormalized",
        "routeByArabicPhrase",
        "scrollWithNode",
        "direction",
        "sliderByRemainder",
        "up",
        "switchByRemainder",
        "PendingOption",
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
.field private final clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

.field private final learnedLookup:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;"
        }
    .end annotation
.end field

.field private pendingOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;",
            ">;"
        }
    .end annotation
.end field

.field private pendingPhoneCandidates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final phraseTable$delegate:Lkotlin/Lazy;

.field private final service:Lcom/ousha/voiceaccess/service/SoutakService;


# direct methods
.method public constructor <init>(Lcom/ousha/voiceaccess/service/SoutakService;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/service/SoutakService;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;)V"
        }
    .end annotation

    const-string v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    .line 170
    iput-object p2, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->learnedLookup:Lkotlin/jvm/functions/Function1;

    .line 172
    new-instance p2, Lcom/ousha/voiceaccess/service/ClipPlayer;

    check-cast p1, Landroid/content/Context;

    invoke-direct {p2, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    .line 462
    new-instance p1, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;

    invoke-direct {p1, p0}, Lcom/ousha/voiceaccess/service/CommandRouter$phraseTable$2;-><init>(Lcom/ousha/voiceaccess/service/CommandRouter;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->phraseTable$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ousha/voiceaccess/service/SoutakService;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 165
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;-><init>(Lcom/ousha/voiceaccess/service/SoutakService;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final synthetic access$checkByRemainder(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/service/CommandRouter;->checkByRemainder(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$clickByRemainder(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/service/CommandRouter;->clickByRemainder(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$copyPhoneNumber(Lcom/ousha/voiceaccess/service/CommandRouter;)Z
    .locals 0

    .line 165
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->copyPhoneNumber()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$directionIn(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Lcom/ousha/voiceaccess/service/Direction;
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->directionIn(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/Direction;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$dismissOrDelete(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->dismissOrDelete(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$execSilent(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->execSilent(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getClipPlayer$p(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/ClipPlayer;
    .locals 0

    .line 165
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    return-object p0
.end method

.method public static final synthetic access$getDispatcher(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/ActionDispatcher;
    .locals 0

    .line 165
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getService$p(Lcom/ousha/voiceaccess/service/CommandRouter;)Lcom/ousha/voiceaccess/service/SoutakService;
    .locals 0

    .line 165
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    return-object p0
.end method

.method public static final synthetic access$insertPunctuation(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->insertPunctuation(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$notUnderstood(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$openAppFlow(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->openAppFlow(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$remainderAfter(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 165
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->remainderAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$scrollWithNode(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Lcom/ousha/voiceaccess/service/Direction;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->scrollWithNode(Ljava/lang/String;Lcom/ousha/voiceaccess/service/Direction;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$sliderByRemainder(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;Z)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->sliderByRemainder(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$switchByRemainder(Lcom/ousha/voiceaccess/service/CommandRouter;Ljava/lang/String;)Z
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->switchByRemainder(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final appPackageOf(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Ljava/lang/String;
    .locals 4

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return-object p0

    .line 286
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WAKE_BATAL"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    .line 287
    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const-string v3, "NUMBER:"

    invoke-static {v0, v3, v1, v2, p0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object p0

    .line 288
    :cond_2
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final askWhich(Ljava/util/List;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;",
            ">;)Z"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingOptions:Ljava/util/List;

    .line 214
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string v1, "ayy_wahed"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 215
    check-cast p1, Ljava/lang/Iterable;

    .line 718
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 720
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    if-gez v1, :cond_0

    .line 721
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    check-cast v2, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;

    .line 215
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;->getLabel()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 721
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v1, v3

    goto :goto_0

    .line 722
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 718
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .line 215
    const-string p1, "\u060c "

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v8, 0x3e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 216
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v1, "\u0623\u064a \u0648\u0627\u062d\u062f\u061f"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 217
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private final checkByRemainder(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    .line 639
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->remainderAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 640
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_0

    const-string p1, "\u0642\u0648\u0644 \u0627\u0633\u0645 \u0627\u0644\u062d\u0627\u062c\u0629 \u2014 \u0645\u062b\u0627\u0644: \u0639\u0644\u0651\u0645 \u0627\u0644\u0645\u0631\u0628\u0639 \u062f\u0647"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 641
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setCheckedByLabel(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 643
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string p1, "tam"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    const/4 p0, 0x1

    goto :goto_0

    .line 645
    :cond_1
    const-string p1, "\u0645\u0634 \u0644\u0627\u0642\u064a \u0635\u0646\u062f\u0648\u0642 \u0628\u0627\u0644\u0627\u0633\u0645 \u062f\u0647 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final clickByRemainder(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 4

    .line 253
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->remainderAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 254
    sget-object p2, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {p2, p1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    .line 256
    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p1, p2}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;-><init>(I)V

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p1, p2}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;-><init>(I)V

    :goto_0
    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {p0, p1, v1, v0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p0

    return p0

    .line 258
    :cond_1
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_7

    .line 259
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ousha/voiceaccess/service/ScreenReader;->findByLabelAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 261
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p1, "\u0645\u0634 \u0644\u0627\u0642\u064a \u062d\u0627\u062c\u0629 \u0628\u0627\u0644\u0627\u0633\u0645 \u062f\u0647 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    goto :goto_4

    .line 262
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4

    if-eqz p3, :cond_3

    .line 263
    new-instance p2, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickLabel;

    invoke-direct {p2, p1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickLabel;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    new-instance p2, Lcom/ousha/voiceaccess/service/ServiceAction$ClickLabel;

    invoke-direct {p2, p1}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickLabel;-><init>(Ljava/lang/String;)V

    :goto_1
    check-cast p2, Lcom/ousha/voiceaccess/service/ServiceAction;

    .line 262
    invoke-static {p0, p2, v1, v0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p0

    goto :goto_4

    .line 265
    :cond_4
    check-cast p2, Ljava/lang/Iterable;

    .line 723
    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p2, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 724
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 725
    check-cast v0, Lcom/ousha/voiceaccess/service/ScreenNode;

    .line 266
    new-instance v1, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;

    .line 267
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->label()Ljava/lang/String;

    move-result-object v2

    if-eqz p3, :cond_5

    .line 268
    new-instance v3, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNumber()I

    move-result v0

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;-><init>(I)V

    check-cast v3, Lcom/ousha/voiceaccess/service/ServiceAction;

    goto :goto_3

    .line 269
    :cond_5
    new-instance v3, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ScreenNode;->getNumber()I

    move-result v0

    invoke-direct {v3, v0}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;-><init>(I)V

    check-cast v3, Lcom/ousha/voiceaccess/service/ServiceAction;

    .line 266
    :goto_3
    invoke-direct {v1, v2, v3}, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;-><init>(Ljava/lang/String;Lcom/ousha/voiceaccess/service/ServiceAction;)V

    .line 725
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 726
    :cond_6
    check-cast p1, Ljava/util/List;

    .line 265
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->askWhich(Ljava/util/List;)Z

    move-result p0

    :goto_4
    return p0

    .line 274
    :cond_7
    const-string p1, "\u0642\u0648\u0644 \u0627\u0644\u0631\u0642\u0645 \u0623\u0648 \u0627\u0644\u0627\u0633\u0645 \u2014 \u0645\u062b\u0627\u0644: \u0627\u0636\u063a\u0637 7"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final copyPhoneNumber()Z
    .locals 5

    .line 688
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->copyPhoneNumber()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 690
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string v2, "tam"

    invoke-virtual {v0, v2}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 691
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "\u0646\u0633\u062e\u062a \u0631\u0642\u0645 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    return v1

    .line 694
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->getLastPhoneCandidates()Ljava/util/List;

    move-result-object v0

    .line 695
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_2

    .line 699
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingPhoneCandidates:Ljava/util/List;

    .line 701
    check-cast v0, Ljava/lang/Iterable;

    .line 736
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 737
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 738
    check-cast v2, Ljava/lang/String;

    .line 701
    new-instance v3, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;

    sget-object v4, Lcom/ousha/voiceaccess/service/ServiceAction$CopyPhoneNumber;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$CopyPhoneNumber;

    check-cast v4, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v3, v2, v4}, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;-><init>(Ljava/lang/String;Lcom/ousha/voiceaccess/service/ServiceAction;)V

    .line 738
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 739
    :cond_1
    check-cast v1, Ljava/util/List;

    .line 700
    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->askWhich(Ljava/util/List;)Z

    move-result p0

    return p0

    .line 704
    :cond_2
    const-string v0, "\u0645\u0641\u064a\u0634 \u0631\u0642\u0645 \u062a\u0644\u064a\u0641\u0648\u0646 \u0638\u0627\u0647\u0631 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629 \u062f\u064a"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final directionIn(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/Direction;
    .locals 3

    .line 239
    sget-object p0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 241
    check-cast p0, Ljava/lang/CharSequence;

    const-string p1, "\u0641\u0648\u0642"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    goto :goto_0

    .line 242
    :cond_0
    const-string p1, "\u062a\u062d\u062a"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    goto :goto_0

    .line 243
    :cond_1
    const-string p1, "\u064a\u0645\u064a\u0646"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    goto :goto_0

    .line 244
    :cond_2
    const-string p1, "\u0634\u0645\u0627\u0644"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    goto :goto_0

    .line 245
    :cond_3
    const-string p1, "\u0644\u0642\u062f\u0627\u0645"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    goto :goto_0

    .line 246
    :cond_4
    const-string p1, "\u0644\u0648\u0631\u0627"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1, v0, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->BACK:Lcom/ousha/voiceaccess/service/Direction;

    :cond_5
    :goto_0
    return-object v2
.end method

.method private final dismissOrDelete(Ljava/lang/String;)Z
    .locals 3

    .line 672
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    .line 673
    const-string v1, "tam"

    if-eqz p1, :cond_1

    .line 674
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->dismissNode(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 676
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    goto :goto_0

    .line 678
    :cond_0
    const-string p1, "\u0645\u0634 \u0644\u0627\u0642\u064a \u0625\u0634\u0639\u0627\u0631 \u0628\u0627\u0644\u0631\u0642\u0645 \u062f\u0647"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    .line 680
    :cond_1
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->deleteOrBackspace()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 682
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    goto :goto_1

    .line 684
    :cond_2
    const-string p1, "\u0645\u0641\u064a\u0634 \u0646\u0635 \u0645\u0645\u0633\u0648\u062d \u2014 \u0627\u0641\u062a\u062d \u062e\u0627\u0646\u0629 \u0643\u062a\u0627\u0628\u0629 \u0627\u0644\u0623\u0648\u0644"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    :goto_1
    return v0
.end method

.method private final exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 191
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    invoke-virtual {v0, p2}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 192
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->clearPending()V

    goto :goto_0

    .line 194
    :cond_0
    const-string p2, "\u0627\u0644\u0623\u0645\u0631 \u062f\u0647 \u0645\u062a\u0646\u0641\u0630\u0634 \u2014 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u062a\u063a\u064a\u0631\u062a \u0623\u0648 \u0627\u0644\u0639\u0646\u0635\u0631 \u0627\u062e\u062a\u0641\u0649"

    invoke-direct {p0, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    :goto_0
    return p1
.end method

.method static synthetic exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 188
    const-string p2, "tam"

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final execSilent(Lcom/ousha/voiceaccess/service/ServiceAction;)Z
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 201
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->clearPending()V

    :cond_0
    return p1
.end method

.method private final getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;
    .locals 0

    .line 173
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object p0

    return-object p0
.end method

.method private final getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getOverlays()Lcom/ousha/voiceaccess/service/OverlayManager;

    move-result-object p0

    return-object p0
.end method

.method private final getPhraseTable()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;>;>;"
        }
    .end annotation

    .line 462
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->phraseTable$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private final getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getScreenReader()Lcom/ousha/voiceaccess/service/ScreenReader;

    move-result-object p0

    return-object p0
.end method

.method private final insertPunctuation(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 710
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    new-instance v0, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p2, v1, v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$InsertText;-><init>(Ljava/lang/String;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v0, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->dispatch(Lcom/ousha/voiceaccess/service/ServiceAction;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 712
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string p1, "tam"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    const/4 p0, 0x1

    goto :goto_0

    .line 714
    :cond_0
    const-string p1, "\u0645\u0641\u064a\u0634 \u062e\u0627\u0646\u0629 \u0643\u062a\u0627\u0628\u0629 \u0645\u0641\u062a\u0648\u062d\u0629"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final notUnderstood(Ljava/lang/String;)Z
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string v1, "ma_fahemtesh"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v1, "\u0645\u0627 \u0641\u0647\u0645\u062a\u0634"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 208
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showHint(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private final numberFromMatch(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 5

    .line 231
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^NUM_(\\d+)$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    :cond_0
    if-eqz v4, :cond_1

    return-object v4

    .line 234
    :cond_1
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->remainderAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_2

    .line 235
    sget-object p0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {p0, p2}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private final openAppFlow(Ljava/lang/String;)Z
    .locals 5

    .line 292
    sget-object v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const-string p1, "\u0642\u0648\u0644 \u0627\u0633\u0645 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u2014 \u0645\u062b\u0627\u0644: \u0627\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 296
    :cond_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->learnedLookup:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->appPackageOf(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Ljava/lang/String;

    move-result-object v1

    .line 297
    const-string v2, "\u0641\u062a\u062d\u062a "

    const-string v3, "hader"

    if-eqz v1, :cond_2

    .line 298
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 299
    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-direct {p1, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;-><init>(Ljava/lang/String;)V

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {p0, p1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 302
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string p1, "\u0627\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_1

    :sswitch_1
    const-string p1, "\u0627\u0644\u0646\u0648\u062a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_1

    :sswitch_2
    const-string p1, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_1

    .line 312
    :cond_3
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "\u0641\u062a\u062d\u062a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 313
    sget-object p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenSystemSettings;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenSystemSettings;

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {p0, p1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 302
    :sswitch_3
    const-string p1, "\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_1

    :sswitch_4
    const-string p1, "\u0645\u062a\u062c\u0631"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :sswitch_5
    const-string p1, "\u0646\u0648\u062a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    :sswitch_6
    const-string p1, "\u0645\u062a\u062c\u0631 \u062c\u0648\u062c\u0644 \u0628\u0644\u0627\u064a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :sswitch_7
    const-string p1, "\u0627\u0644\u0645\u062a\u062c\u0631"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    :sswitch_8
    const-string p1, "\u062c\u0648\u062c\u0644 \u0628\u0644\u0627\u064a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_1

    .line 308
    :cond_4
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "\u0641\u062a\u062d\u062a \u0627\u0644\u0645\u062a\u062c\u0631"

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 309
    sget-object p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {p0, p1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 302
    :sswitch_9
    const-string p1, "\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 316
    :cond_5
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "\u0641\u062a\u062d\u062a \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 317
    sget-object p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {p0, p1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 302
    :sswitch_a
    const-string p1, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_1

    .line 304
    :cond_6
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v0, "\u0641\u062a\u062d\u062a \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 305
    sget-object p1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {p0, p1, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 321
    :goto_1
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchAppByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    move-result-object p1

    .line 322
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    if-eqz v0, :cond_7

    .line 323
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;->getLabel()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 324
    new-instance v0, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {p0, v0, v3}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result p0

    goto :goto_3

    .line 326
    :cond_7
    instance-of v0, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    if-eqz v0, :cond_9

    .line 327
    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->getOptions()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 727
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 728
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 729
    check-cast v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;

    .line 327
    new-instance v2, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;->getLabel()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;-><init>(Ljava/lang/String;)V

    check-cast v4, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v2, v3, v4}, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;-><init>(Ljava/lang/String;Lcom/ousha/voiceaccess/service/ServiceAction;)V

    .line 729
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 730
    :cond_8
    check-cast v0, Ljava/util/List;

    .line 326
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/CommandRouter;->askWhich(Ljava/util/List;)Z

    move-result p0

    goto :goto_3

    .line 329
    :cond_9
    instance-of p1, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$None;

    if-eqz p1, :cond_a

    .line 330
    const-string p1, "\u0645\u0634 \u0644\u0627\u0642\u064a \u0628\u0631\u0646\u0627\u0645\u062c \u0628\u0627\u0644\u0627\u0633\u0645 \u062f\u0647 \u2014 \u0639\u0644\u0651\u0645\u0647 \u0645\u0646 \u00ab\u0639\u0644\u0651\u0645 \u0628\u0631\u0646\u0627\u0645\u062c \u062c\u062f\u064a\u062f\u00bb"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    :goto_3
    return p0

    :cond_a
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a0cad04 -> :sswitch_a
        -0x4dd7d6ca -> :sswitch_9
        -0x38867075 -> :sswitch_8
        -0x252280b9 -> :sswitch_7
        -0xfd1c04b -> :sswitch_6
        0x1855a8 -> :sswitch_5
        0x2f180ca -> :sswitch_4
        0x90cffbf -> :sswitch_3
        0x12ed66a9 -> :sswitch_2
        0x59a4138b -> :sswitch_1
        0x6cd5c8c8 -> :sswitch_0
    .end sparse-switch
.end method

.method private final remainderAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 222
    sget-object p0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 223
    sget-object p1, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 224
    move-object p2, p1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-nez p2, :cond_0

    return-object p0

    .line 225
    :cond_0
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result p2

    if-gez p2, :cond_1

    return-object p0

    .line 227
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p2, p1

    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "substring(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final routeByArabicPhrase(Ljava/lang/String;)Z
    .locals 6

    .line 627
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getPhraseTable()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Pair;

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function1;

    .line 628
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v3, v2, v1, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method private final scrollWithNode(Ljava/lang/String;Lcom/ousha/voiceaccess/service/Direction;)Z
    .locals 7

    .line 634
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    .line 635
    new-instance p1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v1 .. v6}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    const/4 p2, 0x0

    const/4 v0, 0x2

    invoke-static {p0, p1, p2, v0, p2}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final sliderByRemainder(Ljava/lang/String;Z)Z
    .locals 1

    .line 661
    sget-object v0, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_0

    .line 662
    const-string p1, "\u0642\u0648\u0644 \u0631\u0642\u0645 \u0627\u0644\u0634\u0631\u064a\u0637 \u2014 \u0645\u062b\u0627\u0644: \u0632\u0648\u0651\u062f 5"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 663
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->adjustSlider(IZ)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 665
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string p1, "tam"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    const/4 p0, 0x1

    goto :goto_0

    .line 667
    :cond_1
    const-string p1, "\u0627\u0644\u0631\u0642\u0645 \u062f\u0647 \u0645\u0634 \u0634\u0631\u064a\u0637 \u062a\u0645\u0631\u064a\u0631"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final switchByRemainder(Ljava/lang/String;)Z
    .locals 6

    .line 650
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "\u0634\u063a\u0644"

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v0, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 651
    :cond_0
    const-string v1, "\u0627\u0637\u0641\u064a"

    :goto_0
    invoke-direct {p0, p1, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->remainderAfter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 652
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    sget-object p1, Lcom/ousha/voiceaccess/service/ServiceAction$MediaPlayPause;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$MediaPlayPause;

    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {p0, p1, v5, v4, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result p0

    return p0

    .line 653
    :cond_1
    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->setCheckedByLabel(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 655
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string p1, "tam"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    const/4 p0, 0x1

    goto :goto_1

    .line 657
    :cond_2
    const-string p1, "\u0645\u0634 \u0644\u0627\u0642\u064a \u0645\u0641\u062a\u0627\u062d \u0628\u0627\u0644\u0627\u0633\u0645 \u062f\u0647 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result p0

    :goto_1
    return p0
.end method


# virtual methods
.method public final clearPending()V
    .locals 1

    const/4 v0, 0x0

    .line 182
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingOptions:Ljava/util/List;

    .line 183
    iput-object v0, p0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingPhoneCandidates:Ljava/util/List;

    return-void
.end method

.method public final route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "match"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "rawNormalized"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)V

    .line 342
    sget-object v3, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v2

    :cond_0
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 345
    iget-object v3, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingPhoneCandidates:Ljava/util/List;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    .line 346
    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter;->numberFromMatch(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-nez v6, :cond_1

    sget-object v6, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v6, v2}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 347
    :cond_1
    iput-object v5, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingPhoneCandidates:Ljava/util/List;

    .line 348
    iput-object v5, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingOptions:Ljava/util/List;

    if-eqz v6, :cond_3

    .line 349
    new-instance v7, Lkotlin/ranges/IntRange;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v7, v4, v8}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v7, v8}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 350
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v1

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sub-int/2addr v2, v4

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->copyPhoneCandidate(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 352
    iget-object v1, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->clipPlayer:Lcom/ousha/voiceaccess/service/ClipPlayer;

    const-string v2, "tam"

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/ClipPlayer;->play(Ljava/lang/String;)V

    .line 353
    iget-object v0, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v1, "\u0646\u0633\u062e\u062a \u0631\u0642\u0645 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    return v4

    .line 356
    :cond_2
    const-string v1, "\u0645\u0642\u062f\u0631\u062a\u0634 \u0623\u0646\u0633\u062e \u0627\u0644\u0631\u0642\u0645 \u062f\u0647"

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 362
    :cond_3
    iget-object v3, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingOptions:Ljava/util/List;

    const/4 v6, 0x2

    if-eqz v3, :cond_6

    .line 363
    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter;->numberFromMatch(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    if-nez v7, :cond_4

    sget-object v7, Lcom/ousha/voiceaccess/service/ArabicNumbers;->INSTANCE:Lcom/ousha/voiceaccess/service/ArabicNumbers;

    invoke-virtual {v7, v2}, Lcom/ousha/voiceaccess/service/ArabicNumbers;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    :cond_4
    if-eqz v7, :cond_5

    .line 364
    new-instance v8, Lkotlin/ranges/IntRange;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v8, v4, v9}, Lkotlin/ranges/IntRange;-><init>(II)V

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v8, v9}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 365
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;

    .line 366
    iput-object v5, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingOptions:Ljava/util/List;

    .line 367
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;->getAction()Lcom/ousha/voiceaccess/service/ServiceAction;

    move-result-object v1

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 370
    :cond_5
    iput-object v5, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->pendingOptions:Ljava/util/List;

    .line 374
    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    const-string v7, "WAKE_"

    const/4 v8, 0x0

    invoke-static {v3, v7, v8, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    return v8

    .line 382
    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/ActionExec;->isEncoded(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v7, v9, v2}, Lcom/ousha/voiceaccess/fix/ActionExec;->execute(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_8
    iget-object v3, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->learnedLookup:Lkotlin/jvm/functions/Function1;

    const-string v7, "\u0641\u062a\u062d\u062a "

    const-string v9, "\u0645\u0637\u0648\u0644"

    const-string v10, "\u0645\u0634 \u0633\u0627\u0645\u0639 \u0627\u0644\u0631\u0642\u0645 \u0643\u0648\u064a\u0633"

    const-string v11, "hader"

    if-eqz v3, :cond_d

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v3, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-eqz v3, :cond_d

    .line 384
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "WAKE_BATAL"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_0

    .line 385
    :cond_9
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "NUMBER:"

    invoke-static {v1, v4, v8, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 386
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 387
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 386
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 389
    check-cast v2, Ljava/lang/CharSequence;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v2, v9, v8, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    new-instance v2, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;-><init>(I)V

    check-cast v2, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v2, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v8

    goto :goto_0

    .line 390
    :cond_a
    new-instance v2, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;-><init>(I)V

    check-cast v2, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v2, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v8

    goto :goto_0

    .line 388
    :cond_b
    invoke-direct {v0, v10}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 393
    :cond_c
    iget-object v1, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 394
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;-><init>(Ljava/lang/String;)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v0, v1, v11}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result v8

    :goto_0
    return v8

    .line 400
    :cond_d
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    const-string v12, "NUM_"

    invoke-static {v3, v12, v8, v6, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 401
    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/CommandRouter;->numberFromMatch(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 403
    check-cast v2, Ljava/lang/CharSequence;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v2, v9, v8, v6, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 404
    new-instance v2, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$LongClickNumber;-><init>(I)V

    check-cast v2, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v2, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    goto :goto_1

    .line 406
    :cond_e
    new-instance v2, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$ClickNumber;-><init>(I)V

    check-cast v2, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v2, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    :goto_1
    return v0

    .line 401
    :cond_f
    invoke-direct {v0, v10}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 411
    :cond_10
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v5, "OPEN_STORE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_2

    .line 421
    :cond_11
    iget-object v1, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v2, "\u0641\u062a\u062d\u062a \u0627\u0644\u0645\u062a\u062c\u0631"

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 422
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenStore;

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v0, v1, v11}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_1
    const-string v5, "OPEN_NOTES"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    goto/16 :goto_2

    .line 425
    :cond_12
    iget-object v1, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v2, "\u0641\u062a\u062d\u062a \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 426
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenNotes;

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v0, v1, v11}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_2
    const-string v8, "OPEN_HOME_MENU"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    goto/16 :goto_2

    .line 428
    :cond_13
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppDrawer;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenAppDrawer;

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_3
    const-string v5, "CAMERA"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto/16 :goto_2

    :sswitch_4
    const-string v5, "BLAG_CAMERA"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_5
    const-string v5, "REPORT_BUMP"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_6
    const-string v5, "REPORT_TRAFFIC"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_7
    const-string v5, "NEAREST_HOSPITAL"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_8
    const-string v5, "REPORT_BAD_ROAD"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_9
    const-string v5, "BUMP_INDUSTRIAL"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_a
    const-string v5, "NAV_CLOSER"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_b
    const-string v5, "REPORT_CAMERA"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_c
    const-string v5, "REPORT_BROKEN"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_d
    const-string v5, "BLAG_BAD_ROAD"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_e
    const-string v5, "WHERE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_f
    const-string v5, "NEAREST_PHARMACY"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_10
    const-string v8, "HOME"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    goto/16 :goto_2

    .line 429
    :cond_14
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v6}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_11
    const-string v5, "CAFE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_12
    const-string v5, "BUMP"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_13
    const-string v5, "BLAG"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_14
    const-string v5, "GAS"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_15
    const-string v5, "OPEN_CAMERA"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto/16 :goto_2

    .line 417
    :cond_15
    iget-object v1, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    const-string v2, "\u0641\u062a\u062d\u062a \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    invoke-virtual {v1, v2}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 418
    sget-object v1, Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;->INSTANCE:Lcom/ousha/voiceaccess/service/ServiceAction$OpenCamera;

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v0, v1, v11}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_16
    const-string v5, "BLAG_BUMP"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_17
    const-string v5, "NEAREST_GAS"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_18
    const-string v5, "NEAREST_ATM"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_19
    const-string v5, "REPORT_BAD_ROAD2"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_1a
    const-string v5, "TRAFFIC"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_1b
    const-string v5, "NEAREST_MOSQUE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_1c
    const-string v5, "BLAG_TRAFFIC"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_1d
    const-string v5, "PHARMACY"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_1e
    const-string v8, "NAV_FORWARD"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    goto/16 :goto_2

    .line 414
    :cond_16
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;

    sget-object v13, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v12, v1

    invoke-direct/range {v12 .. v17}, Lcom/ousha/voiceaccess/service/ServiceAction$Swipe;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_1f
    const-string v5, "WHERE_IS_MY_CAR"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_20
    const-string v5, "NAV_HERE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto/16 :goto_2

    :sswitch_21
    const-string v8, "NAV_DOWN"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto :goto_2

    .line 413
    :cond_17
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v13, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v12, v1

    invoke-direct/range {v12 .. v17}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_22
    const-string v8, "NAV_BACK"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    goto :goto_2

    .line 415
    :cond_18
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Global;

    invoke-direct {v1, v4}, Lcom/ousha/voiceaccess/service/ServiceAction$Global;-><init>(I)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_23
    const-string v5, "NEAREST"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto :goto_2

    :sswitch_24
    const-string v8, "NAV_UP"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    goto :goto_2

    .line 412
    :cond_19
    new-instance v1, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;

    sget-object v13, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v12, v1

    invoke-direct/range {v12 .. v17}, Lcom/ousha/voiceaccess/service/ServiceAction$Scroll;-><init>(Lcom/ousha/voiceaccess/service/Direction;Ljava/lang/Integer;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    check-cast v1, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-static {v0, v1, v5, v6, v5}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec$default(Lcom/ousha/voiceaccess/service/CommandRouter;Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0

    .line 411
    :sswitch_25
    const-string v5, "MOSQUE"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a

    goto :goto_2

    .line 437
    :cond_1a
    const-string v1, "\u0627\u0644\u0623\u0645\u0631 \u062f\u0647 \u0645\u0646 \u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0631\u0627\u062f\u0627\u0631 \u2014 \u0645\u0634 \u0645\u0648\u062c\u0648\u062f \u0641\u064a \u0627\u0644\u0648\u0635\u0648\u0644 \u0627\u0644\u0635\u0648\u062a\u064a"

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 441
    :goto_2
    invoke-direct {v0, v2}, Lcom/ousha/voiceaccess/service/CommandRouter;->routeByArabicPhrase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    return v4

    .line 444
    :cond_1b
    sget-object v2, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 445
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1e

    .line 446
    invoke-direct/range {p0 .. p0}, Lcom/ousha/voiceaccess/service/CommandRouter;->getDispatcher()Lcom/ousha/voiceaccess/service/ActionDispatcher;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchAppByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;

    move-result-object v1

    .line 447
    instance-of v2, v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    if-eqz v2, :cond_1c

    .line 448
    iget-object v2, v0, Lcom/ousha/voiceaccess/service/CommandRouter;->service:Lcom/ousha/voiceaccess/service/SoutakService;

    check-cast v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;->getLabel()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 449
    new-instance v2, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Single;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;-><init>(Ljava/lang/String;)V

    check-cast v2, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v0, v2, v11}, Lcom/ousha/voiceaccess/service/CommandRouter;->exec(Lcom/ousha/voiceaccess/service/ServiceAction;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 451
    :cond_1c
    instance-of v2, v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    if-eqz v2, :cond_1e

    .line 453
    check-cast v1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->getOptions()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 732
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 733
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 734
    check-cast v3, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;

    .line 453
    new-instance v4, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;->getLabel()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/ousha/voiceaccess/service/ServiceAction$OpenApp;-><init>(Ljava/lang/String;)V

    check-cast v6, Lcom/ousha/voiceaccess/service/ServiceAction;

    invoke-direct {v4, v5, v6}, Lcom/ousha/voiceaccess/service/CommandRouter$PendingOption;-><init>(Ljava/lang/String;Lcom/ousha/voiceaccess/service/ServiceAction;)V

    .line 734
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 735
    :cond_1d
    check-cast v2, Ljava/util/List;

    .line 452
    invoke-direct {v0, v2}, Lcom/ousha/voiceaccess/service/CommandRouter;->askWhich(Ljava/util/List;)Z

    move-result v0

    return v0

    .line 457
    :cond_1e
    const-string v1, "\u062c\u0631\u0651\u0628 \u062a\u0642\u0648\u0644 \u00ab\u0627\u0636\u063a\u0637 7\u00bb \u0623\u0648 \u00ab\u0627\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627\u00bb \u0623\u0648 \u00ab\u0627\u0631\u062c\u0639\u00bb"

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->notUnderstood(Ljava/lang/String;)Z

    move-result v0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x781aa1f0 -> :sswitch_25
        -0x772980a9 -> :sswitch_24
        -0x686143c2 -> :sswitch_23
        -0x52d4cd5d -> :sswitch_22
        -0x52d3ada2 -> :sswitch_21
        -0x52d20254 -> :sswitch_20
        -0x47849622 -> :sswitch_1f
        -0x3dafc097 -> :sswitch_1e
        -0x354ecb4d -> :sswitch_1d
        -0x32f07572 -> :sswitch_1c
        -0x168c02cf -> :sswitch_1b
        -0x14d25223 -> :sswitch_1a
        -0x10751d13 -> :sswitch_19
        -0xa896507 -> :sswitch_18
        -0xa8950c8 -> :sswitch_17
        -0x28aeddb -> :sswitch_16
        -0x1ef3146 -> :sswitch_15
        0x112b9 -> :sswitch_14
        0x1f25f0 -> :sswitch_13
        0x1f4936 -> :sswitch_12
        0x1f719d -> :sswitch_11
        0x21ecdf -> :sswitch_10
        0x3148f94 -> :sswitch_f
        0x4ebc4c7 -> :sswitch_e
        0xa4710a9 -> :sswitch_d
        0xd821d40 -> :sswitch_c
        0xe466890 -> :sswitch_b
        0x117e8c36 -> :sswitch_a
        0x1f754d22 -> :sswitch_9
        0x208059e5 -> :sswitch_8
        0x54f0491b -> :sswitch_7
        0x5a2a29d2 -> :sswitch_6
        0x735c5961 -> :sswitch_5
        0x75140054 -> :sswitch_4
        0x760cb725 -> :sswitch_3
        0x7a4d510a -> :sswitch_2
        0x7c70786c -> :sswitch_1
        0x7cb9228c -> :sswitch_0
    .end sparse-switch
.end method
