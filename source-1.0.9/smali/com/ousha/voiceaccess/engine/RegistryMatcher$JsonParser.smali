.class final Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;
.super Ljava/lang/Object;
.source "RegistryMatcher.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/engine/RegistryMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "JsonParser"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0005\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0007\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u0008H\u0002J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0003H\u0002J\u0008\u0010\u000c\u001a\u00020\rH\u0002J\u0016\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u000fH\u0002J\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001J\u0008\u0010\u0011\u001a\u00020\nH\u0002J\u0008\u0010\u0012\u001a\u00020\u0003H\u0002J\n\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;",
        "",
        "src",
        "",
        "(Ljava/lang/String;)V",
        "pos",
        "",
        "arr",
        "",
        "expect",
        "",
        "word",
        "num",
        "",
        "obj",
        "",
        "parse",
        "skipWs",
        "str",
        "value",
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
.field private pos:I

.field private final src:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "src"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 262
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    return-void
.end method

.method private final arr()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 312
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 313
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 314
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 315
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x5d

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_0

    .line 316
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 317
    check-cast v0, Ljava/util/List;

    return-object v0

    .line 319
    :cond_0
    :goto_0
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 320
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->value()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 322
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2c

    if-ne v1, v2, :cond_1

    .line 323
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    goto :goto_0

    .line 326
    :cond_1
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_2

    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 329
    :cond_2
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final expect(Ljava/lang/String;)V
    .locals 6

    .line 370
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    :cond_0
    return-void
.end method

.method private final num()D
    .locals 6

    .line 364
    iget v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 365
    :goto_0
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    const-string v1, "-+0123456789.eE"

    check-cast v1, Ljava/lang/CharSequence;

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v3, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    goto :goto_0

    .line 366
    :cond_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget p0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "substring(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_1

    :cond_1
    const-wide/16 v0, 0x0

    :goto_1
    return-wide v0
.end method

.method private final obj()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 287
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 288
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 289
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 290
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x7d

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_0

    .line 291
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 292
    check-cast v0, Ljava/util/Map;

    return-object v0

    .line 294
    :cond_0
    :goto_0
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 295
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 296
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->str()Ljava/lang/String;

    move-result-object v1

    .line 297
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 298
    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v4, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_1

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v4, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x3a

    if-ne v2, v4, :cond_1

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 299
    :cond_1
    move-object v2, v0

    check-cast v2, Ljava/util/Map;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->value()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 301
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2c

    if-ne v1, v2, :cond_2

    .line 302
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    goto :goto_0

    .line 305
    :cond_2
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_3

    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 308
    :cond_3
    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private final skipWs()V
    .locals 2

    .line 374
    :goto_0
    iget v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lkotlin/text/CharsKt;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final str()Ljava/lang/String;
    .locals 6

    .line 334
    iget v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 336
    :goto_0
    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_b

    .line 337
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-eq v1, v2, :cond_b

    const/16 v3, 0x5c

    if-ne v1, v3, :cond_a

    .line 339
    iget v4, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v5, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_a

    .line 340
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v4, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_0

    .line 341
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    if-ne v1, v3, :cond_1

    .line 342
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const/16 v2, 0x2f

    if-ne v1, v2, :cond_2

    .line 343
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    const/16 v2, 0x62

    if-ne v1, v2, :cond_3

    const/16 v1, 0x8

    .line 344
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const/16 v2, 0x66

    if-ne v1, v2, :cond_4

    const/16 v1, 0xc

    .line 345
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    const/16 v2, 0x6e

    if-ne v1, v2, :cond_5

    const/16 v1, 0xa

    .line 346
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    const/16 v2, 0x72

    if-ne v1, v2, :cond_6

    const/16 v1, 0xd

    .line 347
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    const/16 v2, 0x74

    if-ne v1, v2, :cond_7

    const/16 v1, 0x9

    .line 348
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_7
    const/16 v2, 0x75

    if-ne v1, v2, :cond_9

    .line 350
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v3, v2, 0x4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "substring(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 351
    iget v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    add-int/lit8 v2, v2, 0x4

    iput v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    const/16 v2, 0x10

    .line 352
    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-char v1, v1

    goto :goto_1

    :cond_8
    const/16 v1, 0x3f

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 354
    :cond_9
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 357
    :cond_a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 360
    :cond_b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final value()Ljava/lang/Object;
    .locals 3

    .line 273
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 274
    iget v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    return-object v2

    .line 275
    :cond_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->src:Ljava/lang/String;

    iget v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_1

    .line 276
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->obj()Ljava/util/Map;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_2

    .line 277
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->arr()Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/16 v1, 0x22

    if-ne v0, v1, :cond_3

    .line 278
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->str()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    const/16 v1, 0x74

    if-ne v0, v1, :cond_4

    .line 279
    const-string v0, "true"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->expect(Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_0

    :cond_4
    const/16 v1, 0x66

    if-ne v0, v1, :cond_5

    .line 280
    const-string v0, "false"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->expect(Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto :goto_0

    :cond_5
    const/16 v1, 0x6e

    if-ne v0, v1, :cond_6

    .line 281
    const-string v0, "null"

    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->expect(Ljava/lang/String;)V

    goto :goto_0

    .line 282
    :cond_6
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->num()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    :goto_0
    return-object v2
.end method


# virtual methods
.method public final parse()Ljava/lang/Object;
    .locals 1

    .line 266
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    .line 267
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->value()Ljava/lang/Object;

    move-result-object v0

    .line 268
    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->skipWs()V

    return-object v0
.end method
