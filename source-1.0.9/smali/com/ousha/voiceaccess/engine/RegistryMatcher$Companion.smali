.class public final Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;
.super Ljava/lang/Object;
.source "RegistryMatcher.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/engine/RegistryMatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRegistryMatcher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RegistryMatcher.kt\ncom/ousha/voiceaccess/engine/RegistryMatcher$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,388:1\n1#2:389\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\"\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\u000c2\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000eR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;",
        "",
        "()V",
        "NEAREST_COMMAND",
        "",
        "PLACE_COMMANDS",
        "",
        "PLACE_CORE_COMMANDS",
        "REGISTRY_ASSET",
        "fromAssets",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher;",
        "context",
        "Landroid/content/Context;",
        "learnedProvider",
        "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;-><init>()V

    return-void
.end method

.method public static synthetic fromAssets$default(Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;Landroid/content/Context;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;ILjava/lang/Object;)Lcom/ousha/voiceaccess/engine/RegistryMatcher;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 90
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Companion;->fromAssets(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final fromAssets(Landroid/content/Context;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Lcom/ousha/voiceaccess/engine/RegistryMatcher;
    .locals 2

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 92
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "registry.json"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v0, p1

    check-cast v0, Ljava/io/InputStream;

    new-instance v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v0, p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;-><init>(Ljava/io/InputStream;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {p1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object p0, v1

    goto :goto_0

    :catchall_0
    move-exception p2

    :try_start_3
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {p1, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_0
    return-object p0
.end method
