.class public final Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;
.super Ljava/lang/Object;
.source "PhonemeNormalizer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0008\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;",
        "",
        "()V",
        "isStripMark",
        "",
        "cp",
        "",
        "normalize",
        "",
        "s",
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
.field public static final INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isStripMark(I)Z
    .locals 1

    const/16 p0, 0x640

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/16 p0, 0x64b

    if-gt p0, p1, :cond_1

    const/16 p0, 0x660

    if-ge p1, p0, :cond_1

    return v0

    :cond_1
    const/16 p0, 0x670

    if-ne p1, p0, :cond_2

    return v0

    :cond_2
    const/16 p0, 0x6d6

    if-gt p0, p1, :cond_3

    const/16 p0, 0x6dd

    if-ge p1, p0, :cond_3

    return v0

    :cond_3
    const/16 p0, 0x6df

    if-gt p0, p1, :cond_4

    const/16 p0, 0x6e5

    if-ge p1, p0, :cond_4

    return v0

    :cond_4
    const/16 p0, 0x6e7

    if-gt p0, p1, :cond_5

    const/16 p0, 0x6e9

    if-ge p1, p0, :cond_5

    return v0

    :cond_5
    const/16 p0, 0x6ea

    if-gt p0, p1, :cond_6

    const/16 p0, 0x6ee

    if-ge p1, p0, :cond_6

    return v0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public final normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    const-string v1, "s"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const-string v0, ""

    return-object v0

    .line 45
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 48
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 49
    invoke-virtual {p1, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v4

    .line 50
    invoke-static {v4}, Ljava/lang/Character;->charCount(I)I

    move-result v5

    add-int/2addr v3, v5

    const/16 v5, 0x20

    if-eq v4, v5, :cond_1

    const/16 v5, 0xa0

    if-eq v4, v5, :cond_1

    const/16 v5, 0x6e5

    if-eq v4, v5, :cond_3

    const/16 v5, 0x6e6

    if-eq v4, v5, :cond_2

    goto :goto_1

    :cond_2
    const/16 v4, 0x64a

    goto :goto_1

    :cond_3
    const/16 v4, 0x648

    .line 54
    :goto_1
    invoke-virtual {p0, v4}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->isStripMark(I)Z

    move-result v6

    if-nez v6, :cond_1

    if-eq v4, v2, :cond_1

    .line 56
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    move v2, v4

    goto :goto_0

    .line 60
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v0, "toString(...)"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/16 v8, 0x629

    const/16 v9, 0x62a

    const/4 v10, 0x0

    .line 61
    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/16 v1, 0x647

    const/16 v2, 0x62a

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
