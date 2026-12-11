.class public final Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;
.super Ljava/lang/Object;
.source "CommandsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/ui/CommandsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CommandItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;",
        "",
        "category",
        "",
        "name",
        "description",
        "phase",
        "Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V",
        "getCategory",
        "()Ljava/lang/String;",
        "getDescription",
        "getName",
        "getPhase",
        "()Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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
.field private final category:Ljava/lang/String;

.field private final description:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V
    .locals 1

    const-string v0, "category"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "description"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "phase"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    .line 70
    iput-object p4, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    return-void
.end method

.method public static synthetic copy$default(Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;ILjava/lang/Object;)Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;
    .locals 0

    const-string p0, "category"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "name"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "description"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "phase"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    iget-object v3, p1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    iget-object p1, p1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCategory()Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    return-object p0
.end method

.method public final getDescription()Ljava/lang/String;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getPhase()Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->category:Ljava/lang/String;

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->description:Ljava/lang/String;

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->phase:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "CommandItem(category="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", name="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phase="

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
