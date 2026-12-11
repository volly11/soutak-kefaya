.class final Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;
.super Ljava/lang/Object;
.source "PhraseScanDedupe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final bases:[D

.field final codes:[Ljava/lang/String;

.field count:I

.field pendingBase:D

.field pendingCode:Ljava/lang/String;

.field final results:[D


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/16 v0, 0x10

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->codes:[Ljava/lang/String;

    .line 14
    new-array v1, v0, [D

    iput-object v1, p0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->results:[D

    .line 15
    new-array v0, v0, [D

    iput-object v0, p0, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;->bases:[D

    return-void
.end method

.method synthetic constructor <init>(Lcom/ousha/voiceaccess/fix/PhraseScanDedupe-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe$State;-><init>()V

    return-void
.end method
