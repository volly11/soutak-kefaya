.class public final Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;
.super Ljava/lang/Object;
.source "FlexMatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/FlexMatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Scored"
.end annotation


# instance fields
.field public coverage:D

.field public form:Ljava/lang/String;

.field public score:D

.field public tail:D

.field public whole:D

.field public windowEnd:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
