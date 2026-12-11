.class final Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ScreenReader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/ScreenReader;->refresh()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroid/view/accessibility/AccessibilityNodeInfo;",
        "Landroid/view/accessibility/AccessibilityNodeInfo;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "a",
        "Landroid/view/accessibility/AccessibilityNodeInfo;",
        "kotlin.jvm.PlatformType",
        "b",
        "invoke",
        "(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Integer;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $bounds:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/graphics/Rect;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Integer;
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 107
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    .line 108
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    .line 109
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 110
    iget-object p2, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    .line 111
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->$bounds:Landroid/graphics/Rect;

    iget p0, p0, Landroid/graphics/Rect;->left:I

    if-eq p1, p2, :cond_0

    sub-int/2addr p1, p2

    goto :goto_0

    :cond_0
    sub-int p1, v0, p0

    .line 112
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 105
    check-cast p1, Landroid/view/accessibility/AccessibilityNodeInfo;

    check-cast p2, Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ScreenReader$refresh$sorted$1;->invoke(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
