.class public final Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;
.super Landroid/content/BroadcastReceiver;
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
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/ousha/voiceaccess/service/ListeningService$screenReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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

    iput-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    .line 246
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 248
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v0, -0x7ed8ea7f

    if-eq p2, v0, :cond_8

    const v0, -0x56ac2893

    if-eq p2, v0, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_1

    .line 255
    :cond_2
    sget-object p1, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    iget-object p2, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 256
    const-string p2, "listening_on_screen_wake"

    .line 255
    const-string v0, "last_state"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 259
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v1, -0x77f50e58

    if-eq p2, v1, :cond_6

    const v0, -0x54506df1

    if-eq p2, v0, :cond_4

    const p0, 0x63dca8c

    if-eq p2, p0, :cond_3

    goto :goto_1

    :cond_3
    const-string p0, "never"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    const-string p2, "always"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_1

    .line 260
    :cond_5
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V

    goto :goto_1

    .line 259
    :cond_6
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_1

    .line 261
    :cond_7
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-static {p1}, Lcom/ousha/voiceaccess/service/ListeningService;->access$getPausedByUser$p(Lcom/ousha/voiceaccess/service/ListeningService;)Z

    move-result p1

    if-nez p1, :cond_a

    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->resumeListening()V

    goto :goto_1

    .line 248
    :cond_8
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_1

    .line 250
    :cond_9
    sget-object p1, Lcom/ousha/voiceaccess/data/SoutakPrefs;->INSTANCE:Lcom/ousha/voiceaccess/data/SoutakPrefs;

    iget-object p2, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p1, p2}, Lcom/ousha/voiceaccess/data/SoutakPrefs;->shared(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 251
    const-string p2, "screen_off_listening"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_a

    .line 252
    iget-object p0, p0, Lcom/ousha/voiceaccess/service/ListeningService$screenReceiver$1;->this$0:Lcom/ousha/voiceaccess/service/ListeningService;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->pauseListening()V

    :cond_a
    :goto_1
    return-void
.end method
