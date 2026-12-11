.class public final Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;
.super Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;
.source "ActionDispatcher.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Multiple"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0013\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u00d6\u0003J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001J\t\u0010\u0010\u001a\u00020\u0011H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;",
        "Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;",
        "options",
        "",
        "Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;",
        "(Ljava/util/List;)V",
        "getOptions",
        "()Ljava/util/List;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final options:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;",
            ">;)V"
        }
    .end annotation

    const-string v0, "options"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;Ljava/util/List;ILjava/lang/Object;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->copy(Ljava/util/List;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    return-object p0
.end method

.method public final copy(Ljava/util/List;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;",
            ">;)",
            "Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;"
        }
    .end annotation

    const-string p0, "options"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    iget-object p1, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getOptions()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/service/ActionDispatcher$AppOption;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult$Multiple;->options:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Multiple(options="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
