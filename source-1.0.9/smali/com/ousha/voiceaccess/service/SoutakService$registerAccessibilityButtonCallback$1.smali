.class public final Lcom/ousha/voiceaccess/service/SoutakService$registerAccessibilityButtonCallback$1;
.super Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;
.source "SoutakService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/SoutakService;->registerAccessibilityButtonCallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/ousha/voiceaccess/service/SoutakService$registerAccessibilityButtonCallback$1",
        "Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;",
        "onAvailabilityChanged",
        "",
        "controller",
        "Landroid/accessibilityservice/AccessibilityButtonController;",
        "available",
        "",
        "onClicked",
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/service/SoutakService;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/SoutakService;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/SoutakService$registerAccessibilityButtonCallback$1;->this$0:Lcom/ousha/voiceaccess/service/SoutakService;

    .line 194
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityButtonController$AccessibilityButtonCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailabilityChanged(Landroid/accessibilityservice/AccessibilityButtonController;Z)V
    .locals 0

    const-string p0, "controller"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onClicked(Landroid/accessibilityservice/AccessibilityButtonController;)V
    .locals 1

    const-string v0, "controller"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    sget-object p1, Lcom/ousha/voiceaccess/service/ListeningService;->Companion:Lcom/ousha/voiceaccess/service/ListeningService$Companion;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/SoutakService$registerAccessibilityButtonCallback$1;->this$0:Lcom/ousha/voiceaccess/service/SoutakService;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p1, p0}, Lcom/ousha/voiceaccess/service/ListeningService$Companion;->toggle(Landroid/content/Context;)V

    return-void
.end method
