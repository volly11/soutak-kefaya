.class public final Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;
.super Ljava/lang/Object;
.source "PhraseScanDedupe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;
    }
.end annotation


# static fields
.field private static final LOCAL:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$1;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$1;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->LOCAL:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static begin()V
    .locals 2

    .line 28
    sget-object v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;

    const/4 v1, 0x0

    iput v1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    .line 29
    return-void
.end method

.method public static record(D)V
    .locals 7

    .line 46
    sget-object v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;

    .line 47
    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->pendingCode:Ljava/lang/String;

    .line 48
    iget-wide v2, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->pendingBase:D

    .line 49
    if-nez v1, :cond_0

    return-void

    .line 50
    :cond_0
    const/4 v4, 0x0

    iput-object v4, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->pendingCode:Ljava/lang/String;

    .line 51
    const/4 v4, 0x0

    :goto_0
    iget v5, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    if-ge v4, v5, :cond_4

    .line 52
    iget-object v5, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->codes:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 53
    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->results:[D

    aget-wide v5, v1, v4

    cmpl-double v1, p0, v5

    if-lez v1, :cond_1

    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->results:[D

    aput-wide p0, v1, v4

    .line 54
    :cond_1
    iget-object p0, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->bases:[D

    aget-wide v5, p0, v4

    cmpl-double p0, v2, v5

    if-lez p0, :cond_2

    iget-object p0, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->bases:[D

    aput-wide v2, p0, v4

    .line 55
    :cond_2
    return-void

    .line 51
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 58
    :cond_4
    iget v4, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    iget-object v5, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->codes:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_5

    .line 59
    iget-object v4, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->codes:[Ljava/lang/String;

    iget v5, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    aput-object v1, v4, v5

    .line 60
    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->results:[D

    iget v4, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    aput-wide p0, v1, v4

    .line 61
    iget-object p0, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->bases:[D

    iget p1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    aput-wide v2, p0, p1

    .line 62
    iget p0, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    .line 64
    :cond_5
    return-void
.end method

.method public static shouldScan(Ljava/lang/String;D)Z
    .locals 8

    .line 32
    sget-object v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->LOCAL:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;

    .line 33
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->count:I

    if-ge v2, v3, :cond_2

    .line 34
    iget-object v3, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->codes:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 35
    iget-object v3, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->results:[D

    aget-wide v4, v3, v2

    const-wide v6, 0x3fe999999999999aL    # 0.8

    cmpl-double v3, v4, v6

    if-ltz v3, :cond_0

    return v1

    .line 36
    :cond_0
    iget-object v3, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->bases:[D

    aget-wide v2, v3, v2

    const-wide v4, 0x3fb999999999999aL    # 0.1

    add-double/2addr v4, p1

    cmpl-double v6, v2, v4

    if-ltz v6, :cond_2

    return v1

    .line 33
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 40
    :cond_2
    iput-object p0, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->pendingCode:Ljava/lang/String;

    .line 41
    iput-wide p1, v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->pendingBase:D

    .line 42
    const/4 p0, 0x1

    return p0
.end method
