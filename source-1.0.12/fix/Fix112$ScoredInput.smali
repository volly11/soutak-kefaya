.class final Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;
.super Ljava/lang/Object;
.source "Fix112.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/Fix112;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ScoredInput"
.end annotation


# instance fields
.field final inputLen:I

.field final scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;I)V
    .registers 3

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iput p2, p0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->inputLen:I

    return-void
.end method
