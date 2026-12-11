.class public final Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;
.super Ljava/lang/Object;
.source "ActionDispatcher.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/ActionDispatcher;->launchAppByLabel(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/ActionDispatcher$LaunchResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hit"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\u008a\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0006H\u00c6\u0003J,\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "com/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit",
        "",
        "labelText",
        "",
        "pkg",
        "rank",
        "",
        "(Ljava/lang/String;Ljava/lang/String;I)V",
        "getLabelText",
        "()Ljava/lang/String;",
        "getPkg",
        "getRank",
        "()I",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;I)Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final labelText:Ljava/lang/String;

.field private final pkg:Ljava/lang/String;

.field private final rank:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    const-string v0, "labelText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pkg"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 725
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    iput-object p2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    iput p3, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Object;)Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->copy(Ljava/lang/String;Ljava/lang/String;I)Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    return p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;I)Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;
    .locals 0

    const-string p0, "labelText"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "pkg"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    invoke-direct {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    iget-object v3, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    iget-object v3, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    iget p1, p1, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getLabelText()Ljava/lang/String;
    .locals 0

    .line 725
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    return-object p0
.end method

.method public final getPkg()Ljava/lang/String;
    .locals 0

    .line 725
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method public final getRank()I
    .locals 0

    .line 725
    iget p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->labelText:Ljava/lang/String;

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->pkg:Ljava/lang/String;

    iget p0, p0, Lcom/ousha/voiceaccess/service/ActionDispatcher$launchAppByLabel$Hit;->rank:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Hit(labelText="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", pkg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rank="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
