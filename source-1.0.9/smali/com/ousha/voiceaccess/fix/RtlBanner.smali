.class public final Lcom/ousha/voiceaccess/fix/RtlBanner;
.super Ljava/lang/Object;
.source "RtlBanner.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 5

    .line 24
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->applyView(Landroid/view/View;)V

    .line 25
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/RtlBanner;->applyView(Landroid/view/View;)V

    .line 26
    const/16 p1, 0xff

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 27
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 28
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 29
    const/16 v2, 0x14

    const/16 v3, 0x18

    const/16 v4, 0x10

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 30
    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 31
    const/16 v2, 0xb3

    invoke-static {p1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    const/4 v3, 0x3

    invoke-virtual {v1, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 32
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 33
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 34
    nop

    .line 35
    const/16 v1, 0x1c

    invoke-virtual {p0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 37
    :cond_0
    const/high16 p0, 0x41d00000    # 26.0f

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-static {p2, p0, v1, v2}, Lcom/ousha/voiceaccess/fix/RtlBanner;->style(Landroid/widget/TextView;FIZ)V

    .line 38
    const/16 p0, 0xd5

    const/16 p2, 0x4f

    invoke-static {p1, p0, p2}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    const/high16 p1, 0x41c00000    # 24.0f

    invoke-static {p3, p1, p0, v2}, Lcom/ousha/voiceaccess/fix/RtlBanner;->style(Landroid/widget/TextView;FIZ)V

    .line 39
    const/high16 p0, 0x41980000    # 19.0f

    const/16 p1, 0xdc

    invoke-static {p1, p1, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-static {p4, p0, p1, v0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->style(Landroid/widget/TextView;FIZ)V

    .line 40
    return-void
.end method

.method private static applyView(Landroid/view/View;)V
    .locals 1

    .line 56
    if-nez p0, :cond_0

    return-void

    .line 57
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutDirection(I)V

    .line 58
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setTextDirection(I)V

    .line 59
    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 62
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 63
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 64
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "\u0633\u0645\u0639\u062a:"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\u0627\u0644\u0646\u062a\u064a\u062c\u0629:"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v4, "\u0645\u0644\u062d\u0648\u0638\u0629:"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "\u0641\u0647\u0645\u062a:"

    aput-object v4, v1, v2

    .line 65
    nop

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v2, v1, v3

    .line 66
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 67
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 68
    goto :goto_1

    .line 65
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 71
    :cond_2
    :goto_1
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->stripDiacritics(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static heard(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 102
    invoke-static {}, Lcom/ousha/voiceaccess/fix/RtlBanner;->understood()Ljava/lang/String;

    move-result-object v0

    .line 103
    if-eqz v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0641\u0647\u0645\u062a: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 104
    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0633\u0645\u0639\u062a: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hint(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 114
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0645\u0644\u062d\u0648\u0638\u0629: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static result(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 108
    invoke-static {}, Lcom/ousha/voiceaccess/fix/RtlBanner;->understood()Ljava/lang/String;

    move-result-object v0

    .line 109
    if-eqz v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0641\u0647\u0645\u062a: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 110
    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0627\u0644\u0646\u062a\u064a\u062c\u0629: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static stripDiacritics(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 86
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 87
    invoke-virtual {p0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    .line 88
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v3

    add-int/2addr v1, v3

    .line 89
    const/16 v3, 0x640

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    const/16 v3, 0x64b

    if-lt v2, v3, :cond_1

    const/16 v3, 0x660

    if-ge v2, v3, :cond_1

    goto :goto_0

    .line 91
    :cond_1
    const/16 v3, 0x670

    if-ne v2, v3, :cond_2

    goto :goto_0

    .line 92
    :cond_2
    const/16 v3, 0x6d6

    if-lt v2, v3, :cond_3

    const/16 v3, 0x6dd

    if-ge v2, v3, :cond_3

    goto :goto_0

    .line 93
    :cond_3
    const/16 v3, 0x6df

    if-lt v2, v3, :cond_4

    const/16 v3, 0x6e5

    if-ge v2, v3, :cond_4

    goto :goto_0

    .line 94
    :cond_4
    const/16 v3, 0x6e7

    if-lt v2, v3, :cond_5

    const/16 v3, 0x6e9

    if-ge v2, v3, :cond_5

    goto :goto_0

    .line 95
    :cond_5
    const/16 v3, 0x6ea

    if-lt v2, v3, :cond_6

    const/16 v3, 0x6ee

    if-ge v2, v3, :cond_6

    goto :goto_0

    .line 96
    :cond_6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 97
    goto :goto_0

    .line 98
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static style(Landroid/widget/TextView;FIZ)V
    .locals 1

    .line 43
    if-nez p0, :cond_0

    return-void

    .line 44
    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/RtlBanner;->applyView(Landroid/view/View;)V

    .line 45
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 46
    const v0, 0x800013

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 47
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 48
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 49
    if-eqz p3, :cond_1

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_1
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 50
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 51
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 52
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 53
    return-void
.end method

.method private static understood()Ljava/lang/String;
    .locals 5

    .line 76
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstood:Ljava/lang/String;

    .line 77
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 78
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstoodAtMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1f40

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 79
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 81
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method
