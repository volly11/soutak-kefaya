.class Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$1;
.super Ljava/lang/ThreadLocal;
.source "PhraseScanDedupe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected initialValue()Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;
    .locals 2

    .line 22
    new-instance v0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;-><init>(Lcom/ousha/voiceaccess/fix/PhraseScanDedupe-IA;)V

    return-object v0
.end method

.method protected bridge synthetic initialValue()Ljava/lang/Object;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$1;->initialValue()Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;

    move-result-object v0

    return-object v0
.end method
