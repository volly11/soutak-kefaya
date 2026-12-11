.class public final Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;
.super Landroid/telephony/PhoneStateListener;
.source "ListeningService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/service/ListeningService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/ousha/voiceaccess/service/ListeningService$phoneListener$1",
        "Landroid/telephony/PhoneStateListener;",
        "onCallStateChanged",
        "",
        "state",
        "",
        "phoneNumber",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ousha/voiceaccess/service/ListeningService;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/service/ListeningService;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    .line 270
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 1

    .line 272
    sget-object p2, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p2, v0}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 279
    :cond_0
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-static {p0, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->access$setWasInCall$p(Lcom/ousha/voiceaccess/service/ListeningService;Z)V

    goto :goto_0

    .line 275
    :cond_1
    const-string p1, "activate_for_incoming_calls"

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 276
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V

    goto :goto_0

    .line 281
    :cond_2
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-static {p1}, Lcom/ousha/voiceaccess/service/ListeningService;->access$getWasInCall$p(Lcom/ousha/voiceaccess/service/ListeningService;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 282
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ousha/voiceaccess/service/ListeningService;->access$setWasInCall$p(Lcom/ousha/voiceaccess/service/ListeningService;Z)V

    .line 283
    const-string p1, "active_during_calls"

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    .line 284
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$phoneListener$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V

    :cond_3
    :goto_0
    return-void
.end method
