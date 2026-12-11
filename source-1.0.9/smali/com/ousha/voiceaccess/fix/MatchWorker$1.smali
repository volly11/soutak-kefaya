.class Lcom/ousha/voiceaccess/fix/MatchWorker$1;
.super Ljava/lang/Object;
.source "MatchWorker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/fix/MatchWorker;->ensureThreadLocked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 67
    invoke-static {}, Lcom/ousha/voiceaccess/fix/MatchWorker;->-$$Nest$smloop()V

    return-void
.end method
