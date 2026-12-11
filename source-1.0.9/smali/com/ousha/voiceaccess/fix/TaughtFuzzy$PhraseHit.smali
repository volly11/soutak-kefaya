.class final Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;
.super Ljava/lang/Object;
.source "TaughtFuzzy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/TaughtFuzzy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PhraseHit"
.end annotation


# instance fields
.field clean:Ljava/lang/String;

.field code:Ljava/lang/String;

.field kind:Ljava/lang/String;

.field phrase:Ljava/lang/String;

.field scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 913
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;-><init>()V

    return-void
.end method
