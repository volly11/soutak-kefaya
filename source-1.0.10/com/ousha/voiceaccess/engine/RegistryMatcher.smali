.class public final Lcom/ousha/voiceaccess/engine/RegistryMatcher;
.super Ljava/lang/Object;
.source "RegistryMatcher.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;,
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;,
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;,
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;,
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;,
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;,
        Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRegistryMatcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RegistryMatcher.kt\ncom/ousha/voiceaccess/engine/RegistryMatcher\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,388:1\n1549#2:389\n1620#2,3:390\n1045#2:393\n1549#2:394\n1620#2,3:395\n1549#2:398\n1620#2,3:399\n*S KotlinDebug\n*F\n+ 1 RegistryMatcher.kt\ncom/ousha/voiceaccess/engine/RegistryMatcher\n*L\n108#1:389\n108#1:390,3\n166#1:393\n167#1:394\n167#1:395,3\n181#1:398\n181#1:399,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u0000 )2\u00020\u0001:\u0007)*+,-./B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J$\u0010\u0013\u001a\u00020\u00142\n\u0010\u0015\u001a\u00060\u0016j\u0002`\u00172\u0006\u0010\u0018\u001a\u00020\u00082\u0006\u0010\u0019\u001a\u00020\u0008H\u0002J\u0018\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000f2\u0006\u0010\u001d\u001a\u00020\u0008H\u0002J&\u0010\u001e\u001a\u00020\u00082\n\u0010\u001f\u001a\u00060\u0016j\u0002`\u00172\u0006\u0010 \u001a\u00020\u000f2\u0008\u0008\u0002\u0010!\u001a\u00020\u0008H\u0002J\u0010\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u000fJ\u0014\u0010%\u001a\u0008\u0012\u0004\u0012\u00020#0\u00112\u0006\u0010$\u001a\u00020\u000fJ\u0016\u0010&\u001a\u0008\u0012\u0004\u0012\u00020#0\u00112\u0006\u0010$\u001a\u00020\u000fH\u0002J\u0016\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020(0\u00112\u0006\u0010\u001c\u001a\u00020\u000fH\u0002R\u0011\u0010\u0007\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u000b\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\nR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00060"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher;",
        "",
        "registryJson",
        "Ljava/io/InputStream;",
        "learnedProvider",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;",
        "(Ljava/io/InputStream;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)V",
        "entryCount",
        "",
        "getEntryCount",
        "()I",
        "formCount",
        "getFormCount",
        "placeForms",
        "",
        "",
        "registry",
        "",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;",
        "blank",
        "",
        "work",
        "Ljava/lang/StringBuilder;",
        "Lkotlin/text/StringBuilder;",
        "start",
        "length",
        "followedByPlace",
        "",
        "text",
        "pos",
        "indexOf",
        "sb",
        "form",
        "from",
        "match",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;",
        "rawText",
        "matchAll",
        "scan",
        "scanInternal",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;",
        "Companion",
        "Entry",
        "Found",
        "JsonParser",
        "LearnedEntry",
        "LearnedProvider",
        "MatchResult",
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
.field public static final Companion:Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;

.field private static final NEAREST_COMMAND:Ljava/lang/String; = "NEAREST"

.field private static final PLACE_COMMANDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PLACE_CORE_COMMANDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final REGISTRY_ASSET:Ljava/lang/String; = "registry.json"


# instance fields
.field private final learnedProvider:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

.field private final placeForms:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final registry:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->Companion:Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;

    const/4 v0, 0x4

    .line 84
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "MOSQUE"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "PHARMACY"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "GAS"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v5, "CAFE"

    aput-object v5, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->PLACE_COMMANDS:Ljava/util/Set;

    .line 87
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "NEAREST_HOSPITAL"

    aput-object v1, v0, v2

    const-string v1, "NEAREST_ATM"

    aput-object v1, v0, v3

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->PLACE_CORE_COMMANDS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)V
    .locals 6

    const-string v0, "registryJson"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->learnedProvider:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

    .line 114
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 115
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;

    new-instance v1, Ljava/io/InputStreamReader;

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v1, Ljava/io/Reader;

    instance-of p1, v1, Ljava/io/BufferedReader;

    if-eqz p1, :cond_0

    check-cast v1, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {p1, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v1, p1

    :goto_0
    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$JsonParser;->parse()Ljava/lang/Object;

    move-result-object p1

    .line 116
    instance-of v0, p1, Ljava/util/Map;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, Ljava/util/Map;

    goto :goto_1

    :cond_1
    move-object p1, v1

    :goto_1
    const-string v0, "proven"

    if-eqz p1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_2

    :cond_2
    move-object p1, v1

    :goto_2
    instance-of v2, p1, Ljava/util/List;

    if-eqz v2, :cond_3

    check-cast p1, Ljava/util/List;

    goto :goto_3

    :cond_3
    move-object p1, v1

    :goto_3
    if-nez p1, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 117
    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 118
    instance-of v3, v2, Ljava/util/Map;

    if-eqz v3, :cond_6

    check-cast v2, Ljava/util/Map;

    goto :goto_5

    :cond_6
    move-object v2, v1

    :goto_5
    if-nez v2, :cond_7

    goto :goto_4

    .line 122
    :cond_7
    const-string v3, "status"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_8

    check-cast v3, Ljava/lang/String;

    goto :goto_6

    :cond_8
    move-object v3, v1

    :goto_6
    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 123
    const-string v3, "command"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_9

    check-cast v3, Ljava/lang/String;

    goto :goto_7

    :cond_9
    move-object v3, v1

    :goto_7
    if-nez v3, :cond_a

    goto :goto_4

    .line 124
    :cond_a
    const-string v4, "forms"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_b

    check-cast v2, Ljava/util/List;

    goto :goto_8

    :cond_b
    move-object v2, v1

    :goto_8
    if-nez v2, :cond_c

    goto :goto_4

    .line 125
    :cond_c
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 126
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_e

    check-cast v4, Ljava/lang/String;

    goto :goto_a

    :cond_e
    move-object v4, v1

    :goto_a
    if-nez v4, :cond_f

    goto :goto_9

    .line 127
    :cond_f
    sget-object v5, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v5, v4}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 128
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_d

    new-instance v5, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;

    invoke-direct {v5, v4, v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 132
    :cond_10
    move-object p1, p2

    check-cast p1, Ljava/util/List;

    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$special$$inlined$compareByDescending$1;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$special$$inlined$compareByDescending$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    new-instance v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher$special$$inlined$thenBy$1;

    invoke-direct {v2, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$special$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 133
    iput-object p1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->registry:Ljava/util/List;

    .line 135
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 136
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_11
    :goto_b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;

    .line 137
    sget-object v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->PLACE_COMMANDS:Ljava/util/Set;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 138
    :cond_12
    sget-object v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->PLACE_CORE_COMMANDS:Ljava/util/Set;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 139
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0621\u0631\u0628"

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v2, v3, v4, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0631\u0628"

    invoke-static {v2, v3, v4, v5, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    .line 141
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 144
    :cond_13
    check-cast p1, Ljava/util/Set;

    iput-object p1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->placeForms:Ljava/util/Set;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/io/InputStream;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 60
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;-><init>(Ljava/io/InputStream;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)V

    return-void
.end method

.method private final blank(Ljava/lang/StringBuilder;II)V
    .locals 0

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    const/4 p0, 0x1

    .line 245
    invoke-virtual {p1, p2, p0}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final followedByPlace(Ljava/lang/String;I)Z
    .locals 3

    .line 236
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lt p2, v0, :cond_0

    return v1

    .line 237
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "substring(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 238
    iget-object p0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->placeForms:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const/4 v0, 0x2

    const/4 v2, 0x0

    .line 239
    invoke-static {p1, p2, v1, v0, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method private final indexOf(Ljava/lang/StringBuilder;Ljava/lang/String;I)I
    .locals 4

    .line 249
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p0, v0

    if-gt p3, p0, :cond_2

    .line 250
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_1

    add-int v2, p3, v1

    .line 251
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    if-eq p3, p0, :cond_2

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return p3

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method static synthetic indexOf$default(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 248
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf(Ljava/lang/StringBuilder;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private final scan(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;",
            ">;"
        }
    .end annotation

    .line 179
    sget-object v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 180
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 181
    :cond_0
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->scanInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 398
    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 399
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 400
    check-cast v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;

    .line 181
    new-instance v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;->getCommand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;->getForm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;->getForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 400
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 401
    :cond_1
    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method private final scanInternal(Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;",
            ">;"
        }
    .end annotation

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 188
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    :try_start_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->learnedProvider:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;->learnedForms()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_1

    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 194
    :catch_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 196
    :cond_1
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 198
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 199
    sget-object v6, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v6, v5}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 200
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_3

    .line 201
    new-instance v6, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v5, v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 205
    :cond_4
    move-object v1, v2

    check-cast v1, Ljava/util/List;

    .line 206
    new-instance v3, Lcom/ousha/voiceaccess/engine/RegistryMatcher$scanInternal$$inlined$compareByDescending$1;

    invoke-direct {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$scanInternal$$inlined$compareByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    new-instance v4, Lcom/ousha/voiceaccess/engine/RegistryMatcher$scanInternal$$inlined$thenBy$1;

    invoke-direct {v4, v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$scanInternal$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v4, Ljava/util/Comparator;

    .line 205
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    .line 208
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;

    .line 209
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, v7

    invoke-static/range {v1 .. v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf$default(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v1

    :goto_2
    if-ltz v1, :cond_5

    .line 211
    new-instance v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 212
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {p0, v7, v1, v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->blank(Ljava/lang/StringBuilder;II)V

    .line 213
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, v7

    invoke-static/range {v1 .. v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf$default(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v1

    goto :goto_2

    .line 218
    :cond_6
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->registry:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;

    .line 219
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, v7

    invoke-static/range {v1 .. v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf$default(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v1

    :goto_3
    if-ltz v1, :cond_7

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p1, v1}, Lcom/ousha/voiceaccess/fix/ScanGuard;->reject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :guard_ok

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v7, v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf(Ljava/lang/StringBuilder;Ljava/lang/String;I)I

    move-result v1

    goto :goto_3

    :guard_ok
    .line 222
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NEAREST"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {p0, p1, v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->followedByPlace(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_8

    .line 223
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v7, v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf(Ljava/lang/StringBuilder;Ljava/lang/String;I)I

    move-result v1

    goto :goto_3

    .line 226
    :cond_8
    new-instance v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {p0, v7, v1, v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->blank(Ljava/lang/StringBuilder;II)V

    .line 228
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, v7

    invoke-static/range {v1 .. v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf$default(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/StringBuilder;Ljava/lang/String;IILjava/lang/Object;)I

    move-result v1

    goto :goto_3

    .line 231
    :cond_9
    check-cast v0, Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public final getEntryCount()I
    .locals 2

    .line 108
    iget-object p0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->registry:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 390
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 391
    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;

    .line 108
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v1

    .line 391
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 392
    :cond_0
    check-cast v0, Ljava/util/List;

    .line 389
    check-cast v0, Ljava/lang/Iterable;

    .line 108
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final getFormCount()I
    .locals 0

    .line 111
    iget-object p0, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->registry:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 3

    const-string v0, "rawText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->scan(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v2, p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->learnedProvider:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;

    invoke-static {p1, v2, v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->choose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p0

    return-object p0
.end method

.method public final matchAll(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;",
            ">;"
        }
    .end annotation

    const-string v0, "rawText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    sget-object v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 164
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 165
    :cond_0
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->scanInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 166
    check-cast p0, Ljava/lang/Iterable;

    .line 393
    new-instance p1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$matchAll$$inlined$sortedBy$1;

    invoke-direct {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$matchAll$$inlined$sortedBy$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    invoke-static {p0, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 394
    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 395
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 396
    check-cast v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;

    .line 167
    new-instance v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;->getCommand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;->getForm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Found;->getForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 396
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 397
    :cond_1
    check-cast p1, Ljava/util/List;

    return-object p1
.end method
