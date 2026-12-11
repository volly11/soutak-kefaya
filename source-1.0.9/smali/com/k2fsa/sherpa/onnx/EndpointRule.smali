.class public final Lcom/k2fsa/sherpa/onnx/EndpointRule;
.super Ljava/lang/Object;
.source "OnlineRecognizer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0013\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00032\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0006\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\t\"\u0004\u0008\r\u0010\u000bR\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/k2fsa/sherpa/onnx/EndpointRule;",
        "",
        "mustContainNonSilence",
        "",
        "minTrailingSilence",
        "",
        "minUtteranceLength",
        "(ZFF)V",
        "getMinTrailingSilence",
        "()F",
        "setMinTrailingSilence",
        "(F)V",
        "getMinUtteranceLength",
        "setMinUtteranceLength",
        "getMustContainNonSilence",
        "()Z",
        "setMustContainNonSilence",
        "(Z)V",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "sherpa_onnx_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private minTrailingSilence:F

.field private minUtteranceLength:F

.field private mustContainNonSilence:Z


# direct methods
.method public constructor <init>(ZFF)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    .line 7
    iput p2, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    .line 8
    iput p3, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/k2fsa/sherpa/onnx/EndpointRule;ZFFILjava/lang/Object;)Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointRule;->copy(ZFF)Lcom/k2fsa/sherpa/onnx/EndpointRule;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return p0
.end method

.method public final copy(ZFF)Lcom/k2fsa/sherpa/onnx/EndpointRule;
    .locals 0

    new-instance p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    invoke-direct {p0, p1, p2, p3}, Lcom/k2fsa/sherpa/onnx/EndpointRule;-><init>(ZFF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    iget-boolean v3, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    iget v3, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    iget p1, p1, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getMinTrailingSilence()F
    .locals 0

    .line 7
    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    return p0
.end method

.method public final getMinUtteranceLength()F
    .locals 0

    .line 8
    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return p0
.end method

.method public final getMustContainNonSilence()Z
    .locals 0

    .line 6
    iget-boolean p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public final setMinTrailingSilence(F)V
    .locals 0

    .line 7
    iput p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    return-void
.end method

.method public final setMinUtteranceLength(F)V
    .locals 0

    .line 8
    iput p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    return-void
.end method

.method public final setMustContainNonSilence(Z)V
    .locals 0

    .line 6
    iput-boolean p1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EndpointRule(mustContainNonSilence="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->mustContainNonSilence:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minTrailingSilence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minTrailingSilence:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minUtteranceLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/k2fsa/sherpa/onnx/EndpointRule;->minUtteranceLength:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x29

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
