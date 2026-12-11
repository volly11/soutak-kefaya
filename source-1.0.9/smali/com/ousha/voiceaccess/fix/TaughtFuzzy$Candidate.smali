.class final Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;
.super Ljava/lang/Object;
.source "TaughtFuzzy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/TaughtFuzzy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation


# instance fields
.field command:Ljava/lang/String;

.field entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

.field inputLen:I

.field kind:Ljava/lang/String;

.field returnForm:Ljava/lang/String;

.field scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

.field understood:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;-><init>()V

    return-void
.end method
