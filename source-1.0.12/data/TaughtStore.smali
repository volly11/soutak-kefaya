.class public final Lcom/ousha/voiceaccess/data/TaughtStore;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "TaughtStore.kt"

# interfaces
.implements Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/data/TaughtStore$Companion;,
        Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTaughtStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TaughtStore.kt\ncom/ousha/voiceaccess/data/TaughtStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,168:1\n1#2:169\n1747#3,3:170\n1549#3:173\n1620#3,3:174\n288#3,2:177\n*S KotlinDebug\n*F\n+ 1 TaughtStore.kt\ncom/ousha/voiceaccess/data/TaughtStore\n*L\n90#1:170,3\n99#1:173\n99#1:174,3\n123#1:177,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 &2\u00020\u00012\u00060\u0002j\u0002`\u0003:\u0002&\'B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u0010\u0007\u001a\u000c\u0012\u0008\u0012\u00060\tj\u0002`\n0\u0008J\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0008J\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u000f\u001a\u00020\u0010J\u0016\u0010\u0012\u001a\n\u0018\u00010\tj\u0004\u0018\u0001`\n2\u0006\u0010\u0013\u001a\u00020\u0014J\u0016\u0010\u0015\u001a\u00020\u00142\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0008H\u0002J\u000e\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u000f\u001a\u00020\u0010J\u0016\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u00082\u0006\u0010\u001a\u001a\u00020\u0014H\u0002J\u0012\u0010\u001b\u001a\u000c\u0012\u0008\u0012\u00060\tj\u0002`\n0\u0008H\u0016J\u0010\u0010\u001c\u001a\u00020\u00182\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J \u0010\u001f\u001a\u00020\u00182\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010 \u001a\u00020\u000e2\u0006\u0010!\u001a\u00020\u000eH\u0016J$\u0010\"\u001a\u00020\u00102\u0006\u0010#\u001a\u00020\u00142\u0006\u0010$\u001a\u00020\u00142\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0008J$\u0010%\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010#\u001a\u00020\u00142\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0008\u00a8\u0006("
    }
    d2 = {
        "Lcom/ousha/voiceaccess/data/TaughtStore;",
        "Landroid/database/sqlite/SQLiteOpenHelper;",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;",
        "Lcom/ousha/voiceaccess/engine/LearnedProvider;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "allLearned",
        "",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
        "Lcom/ousha/voiceaccess/engine/LearnedEntry;",
        "allRows",
        "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
        "delete",
        "",
        "id",
        "",
        "findById",
        "findLearned",
        "normalizedForm",
        "",
        "formsToJson",
        "forms",
        "incrementUse",
        "",
        "jsonToForms",
        "json",
        "learnedForms",
        "onCreate",
        "db",
        "Landroid/database/sqlite/SQLiteDatabase;",
        "onUpgrade",
        "oldVersion",
        "newVersion",
        "save",
        "label",
        "packageName",
        "update",
        "Companion",
        "TaughtRow",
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
.field public static final Companion:Lcom/ousha/voiceaccess/data/TaughtStore$Companion;

.field public static final DATABASE_NAME:Ljava/lang/String; = "soutak_taught.db"

.field public static final DATABASE_VERSION:I = 0x1

.field public static final NUMBER_COMMAND_PREFIX:Ljava/lang/String; = "NUMBER:"

.field public static final TABLE_ALIAS:Ljava/lang/String; = "alias"

.field public static final WAKE_COMMAND:Ljava/lang/String; = "WAKE_BATAL"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/data/TaughtStore$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/data/TaughtStore$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/data/TaughtStore;->Companion:Lcom/ousha/voiceaccess/data/TaughtStore$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "soutak_taught.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method private final formsToJson(Ljava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 141
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 142
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 143
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "toString(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final jsonToForms(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 148
    :try_start_0
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    check-cast v1, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 152
    :catch_0
    move-object p0, p1

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :goto_1
    move-object v1, p0

    :goto_2
    return-object v1
.end method


# virtual methods
.method public final allLearned()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;"
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->allRows()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 174
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 175
    check-cast v1, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 99
    new-instance v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v3, v4, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 175
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 176
    :cond_0
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final queryRows()Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
            ">;"
        }
    .end annotation

    .line 103
    const-string v0, "getString(...)"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 104
    invoke-virtual/range {p0 .. p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const/4 v3, 0x5

    .line 106
    new-array v4, v3, [Ljava/lang/String;

    const-string v3, "id"

    const/4 v10, 0x0

    aput-object v3, v4, v10

    const-string v3, "label"

    const/4 v11, 0x1

    aput-object v3, v4, v11

    const-string v3, "packageName"

    const/4 v12, 0x2

    aput-object v3, v4, v12

    const-string v3, "forms"

    const/4 v13, 0x3

    aput-object v3, v4, v13

    const-string v3, "useCount"

    const/4 v14, 0x4

    aput-object v3, v4, v14

    const/4 v8, 0x0

    .line 108
    const-string v9, "useCount DESC, label ASC"

    .line 104
    const-string v3, "alias"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    check-cast v2, Ljava/io/Closeable;

    .line 109
    :try_start_0
    move-object v3, v2

    check-cast v3, Landroid/database/Cursor;

    .line 110
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 111
    move-object v4, v1

    check-cast v4, Ljava/util/Collection;

    new-instance v5, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 112
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    .line 113
    invoke-interface {v3, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    invoke-interface {v3, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    invoke-interface {v3, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v9, p0

    invoke-direct {v9, v8}, Lcom/ousha/voiceaccess/data/TaughtStore;->jsonToForms(Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    .line 116
    invoke-interface {v3, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    move-object v15, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    .line 111
    invoke-direct/range {v15 .. v21}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;I)V

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 119
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 109
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v1

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public final allRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtCache;->rows(Lcom/ousha/voiceaccess/data/TaughtStore;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final delete(J)I
    .locals 2

    .line 127
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "alias"

    const-string p2, "id = ?"

    invoke-virtual {p0, p1, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return p0
.end method

.method public final findById(J)Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;
    .locals 3

    .line 123
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->allRows()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 177
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 123
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getId()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 178
    :goto_0
    check-cast v0, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    return-object v0
.end method

.method public final findLearned(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;
    .locals 4

    const-string v0, "normalizedForm"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    sget-object v0, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->allRows()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 90
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 170
    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 171
    :cond_1
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 90
    sget-object v3, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v3, v2}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 91
    new-instance p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v1, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public final incrementUse(J)V
    .locals 2

    .line 131
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const/4 v0, 0x1

    .line 133
    new-array v0, v0, [Ljava/lang/Long;

    const/4 v1, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    .line 131
    const-string p1, "UPDATE alias SET useCount = useCount + 1 WHERE id = ?"

    invoke-virtual {p0, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return-void
.end method

.method public learnedForms()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;"
        }
    .end annotation

    .line 138
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->allLearned()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    const-string p0, "db"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    const-string p0, "CREATE TABLE alias (id INTEGER PRIMARY KEY AUTOINCREMENT, label TEXT NOT NULL, packageName TEXT NOT NULL, forms TEXT NOT NULL, useCount INTEGER NOT NULL DEFAULT 0)"

    .line 38
    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/ousha/voiceaccess/fix/Fix111;->onUpgradeSafe(Landroid/database/sqlite/SQLiteDatabase;II)V

    const-string p2, "db"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return-void
.end method

.method public final save(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)J
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    invoke-static/range {p0 .. p3}, Lcom/ousha/voiceaccess/fix/Fix111;->mergeForms(Lcom/ousha/voiceaccess/data/TaughtStore;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/Fix112;->closeLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3}, Lcom/ousha/voiceaccess/fix/Fix112;->expandForms(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    const-string v0, "label"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "packageName"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "forms"

    invoke-static {p3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 60
    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 61
    move-object v3, p3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-eqz v3, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    const/4 v5, 0x2

    .line 66
    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    aput-object p2, v5, v4

    .line 63
    const-string v4, "alias"

    const-string v7, "label = ? AND packageName = ?"

    invoke-virtual {v3, v4, v7, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 68
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 69
    invoke-virtual {v5, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v5, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    invoke-direct {p0, p3}, Lcom/ousha/voiceaccess/data/TaughtStore;->formsToJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, v2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string p0, "useCount"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v5, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 p0, 0x0

    .line 74
    invoke-virtual {v3, v4, p0, v5}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return-wide p0

    .line 61
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "forms must not be empty"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "label must not be empty"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final update(JLjava/lang/String;Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const-string v0, "label"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "forms"

    invoke-static {p4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 80
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, v0, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-direct {p0, p4}, Lcom/ousha/voiceaccess/data/TaughtStore;->formsToJson(Ljava/util/List;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/String;

    const/4 p4, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, p4

    const-string p1, "alias"

    const-string p2, "id = ?"

    invoke-virtual {p0, p1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return p0
.end method
