.class public final Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;
.super Lcom/ousha/voiceaccess/service/ServiceAction;
.source "SoutakService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/service/ServiceAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pinch"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0012\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\nJ\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\nJ\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\nJ<\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00032\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\t\u0010\nR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\u000c\u0010\nR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\r\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;",
        "Lcom/ousha/voiceaccess/service/ServiceAction;",
        "zoomIn",
        "",
        "nodeNumber",
        "",
        "x",
        "y",
        "(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V",
        "getNodeNumber",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getX",
        "getY",
        "getZoomIn",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;",
        "equals",
        "other",
        "",
        "hashCode",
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
.field private final nodeNumber:Ljava/lang/Integer;

.field private final x:Ljava/lang/Integer;

.field private final y:Ljava/lang/Integer;

.field private final zoomIn:Z


# direct methods
.method public constructor <init>(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/service/ServiceAction;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-boolean p1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    iput-object p2, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    iput-object p4, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    return-void
.end method

.method public synthetic constructor <init>(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    move-object p3, v0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move-object p4, v0

    .line 63
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;-><init>(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-boolean p1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->copy(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    return p0
.end method

.method public final component2()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    return-object p0
.end method

.method public final component3()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    return-object p0
.end method

.method public final component4()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    return-object p0
.end method

.method public final copy(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;
    .locals 0

    new-instance p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;-><init>(ZLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;

    iget-boolean v1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    iget-boolean v3, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getNodeNumber()Ljava/lang/Integer;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getX()Ljava/lang/Integer;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getY()Ljava/lang/Integer;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getZoomIn()Z
    .locals 0

    .line 63
    iget-boolean p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-boolean v0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->zoomIn:Z

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->nodeNumber:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->x:Ljava/lang/Integer;

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ServiceAction$Pinch;->y:Ljava/lang/Integer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Pinch(zoomIn="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", nodeNumber="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
