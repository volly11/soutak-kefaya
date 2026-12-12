.class final Lcom/ousha/voiceaccess/fix/Fix112$Hit;
.super Ljava/lang/Object;
.source "Fix112.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/fix/Fix112;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Hit"
.end annotation


# instance fields
.field bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

.field bestStored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

.field bestStoredForm:Ljava/lang/String;

.field command:Ljava/lang/String;

.field entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

.field kind:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ousha/voiceaccess/fix/Fix112-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/ousha/voiceaccess/fix/Fix112$Hit;-><init>()V

    return-void
.end method
