.class final Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;
.super Landroid/view/View;
.source "OverlayManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/service/OverlayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "GridOverlayView"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u001c\u001a\u00020\u0006J\u0010\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\u0008\"\u0004\u0008\r\u0010\nR\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\u0017\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0008\"\u0004\u0008\u0019\u0010\nR\u000e\u0010\u001a\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "(Lcom/ousha/voiceaccess/service/OverlayManager;Landroid/content/Context;)V",
        "cols",
        "",
        "getCols",
        "()I",
        "setCols",
        "(I)V",
        "depth",
        "getDepth",
        "setDepth",
        "fillPaint",
        "Landroid/graphics/Paint;",
        "linePaint",
        "origin",
        "Landroid/graphics/RectF;",
        "getOrigin",
        "()Landroid/graphics/RectF;",
        "setOrigin",
        "(Landroid/graphics/RectF;)V",
        "rows",
        "getRows",
        "setRows",
        "textPaint",
        "cellRect",
        "n",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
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
.field private cols:I

.field private depth:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private final linePaint:Landroid/graphics/Paint;

.field private origin:Landroid/graphics/RectF;

.field private rows:I

.field private final textPaint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/ousha/voiceaccess/service/OverlayManager;


# direct methods
.method public constructor <init>(Lcom/ousha/voiceaccess/service/OverlayManager;Landroid/content/Context;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 472
    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->this$0:Lcom/ousha/voiceaccess/service/OverlayManager;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x4

    .line 473
    iput p2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    const/4 p2, 0x6

    .line 474
    iput p2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    .line 475
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    .line 478
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    const/16 v0, 0xa0

    const/16 v1, 0xff

    .line 479
    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 480
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 481
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 478
    iput-object p2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->linePaint:Landroid/graphics/Paint;

    .line 483
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    const/16 v0, 0x28

    const/4 v1, 0x0

    .line 484
    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 485
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 483
    iput-object p2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->fillPaint:Landroid/graphics/Paint;

    .line 487
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, -0x1

    .line 488
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 489
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v0, 0x1

    .line 490
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 491
    invoke-static {p1, v0}, Lcom/ousha/voiceaccess/service/OverlayManager;->access$sp(Lcom/ousha/voiceaccess/service/OverlayManager;F)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 p1, 0x0

    const/high16 v0, -0x1000000

    const/high16 v1, 0x40400000    # 3.0f

    .line 492
    invoke-virtual {p2, v1, p1, p1, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 487
    iput-object p2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->textPaint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public final cellRect(I)Landroid/graphics/RectF;
    .locals 8

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    .line 496
    iget v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    iget v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    mul-int/2addr v2, v1

    if-le p1, v2, :cond_0

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v0

    .line 498
    rem-int v2, p1, v1

    .line 499
    div-int/2addr p1, v1

    .line 500
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    .line 501
    iget-object v3, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget v4, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 502
    new-instance v4, Landroid/graphics/RectF;

    .line 503
    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    int-to-float v6, v2

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    .line 504
    iget-object v6, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    int-to-float v7, p1

    mul-float/2addr v7, v3

    add-float/2addr v6, v7

    .line 505
    iget-object v7, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    add-int/2addr v2, v0

    int-to-float v2, v2

    mul-float/2addr v2, v1

    add-float/2addr v7, v2

    .line 506
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget p0, p0, Landroid/graphics/RectF;->top:F

    add-int/2addr p1, v0

    int-to-float p1, p1

    mul-float/2addr p1, v3

    add-float/2addr p0, p1

    .line 502
    invoke-direct {v4, v5, v6, v7, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v4

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getCols()I
    .locals 0

    .line 473
    iget p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    return p0
.end method

.method public final getDepth()I
    .locals 0

    .line 476
    iget p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->depth:I

    return p0
.end method

.method public final getOrigin()Landroid/graphics/RectF;
    .locals 0

    .line 475
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getRows()I
    .locals 0

    .line 474
    iget p0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    return p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 511
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 512
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 513
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 514
    iget v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    const/4 v3, 0x0

    if-ltz v2, :cond_0

    move v4, v3

    .line 515
    :goto_0
    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    int-to-float v6, v4

    mul-float/2addr v6, v0

    add-float v10, v5, v6

    .line 516
    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v9, v5, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v11, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v12, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->linePaint:Landroid/graphics/Paint;

    move-object v7, p1

    move v8, v10

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-eq v4, v2, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 518
    :cond_0
    iget v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    if-ltz v2, :cond_1

    move v4, v3

    .line 519
    :goto_1
    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    int-to-float v6, v4

    mul-float/2addr v6, v1

    add-float v11, v5, v6

    .line 520
    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v8, v5, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v10, v5, Landroid/graphics/RectF;->right:F

    iget-object v12, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->linePaint:Landroid/graphics/Paint;

    move-object v7, p1

    move v9, v11

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-eq v4, v2, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 523
    :cond_1
    iget v2, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    const/4 v4, 0x1

    move v5, v3

    :goto_2
    if-ge v5, v2, :cond_3

    .line 524
    iget v6, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    move v7, v3

    :goto_3
    if-ge v7, v6, :cond_2

    .line 525
    iget-object v8, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    int-to-float v9, v7

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    const/4 v9, 0x2

    int-to-float v9, v9

    div-float v10, v0, v9

    add-float/2addr v8, v10

    .line 526
    iget-object v10, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    int-to-float v11, v5

    mul-float/2addr v11, v1

    add-float/2addr v10, v11

    div-float v9, v1, v9

    add-float/2addr v10, v9

    iget-object v9, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->getTextSize()F

    move-result v9

    const/4 v11, 0x3

    int-to-float v11, v11

    div-float/2addr v9, v11

    add-float/2addr v10, v9

    .line 527
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    iget-object v11, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v8, v10, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method public final setCols(I)V
    .locals 0

    .line 473
    iput p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->cols:I

    return-void
.end method

.method public final setDepth(I)V
    .locals 0

    .line 476
    iput p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->depth:I

    return-void
.end method

.method public final setOrigin(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 475
    iput-object p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->origin:Landroid/graphics/RectF;

    return-void
.end method

.method public final setRows(I)V
    .locals 0

    .line 474
    iput p1, p0, Lcom/ousha/voiceaccess/service/OverlayManager$GridOverlayView;->rows:I

    return-void
.end method
