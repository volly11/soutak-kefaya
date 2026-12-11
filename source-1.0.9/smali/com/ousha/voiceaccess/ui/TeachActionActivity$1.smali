.class Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;
.super Ljava/lang/Object;
.source "TeachActionActivity.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/TeachActionActivity;->onRecordTap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;


# direct methods
.method public static synthetic $r8$lambda$oC976rAx4Zg0gkPpDy1VYJT9gio(Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->lambda$invoke$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$invoke$0(Ljava/lang/String;)V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->-$$Nest$fgetrecordButton(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Landroid/widget/Button;

    move-result-object v0

    const-string v1, "\u0633\u062c\u0651\u0644"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 305
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 306
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->-$$Nest$fgetforms(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->-$$Nest$fgetstatusText(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-static {v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->-$$Nest$fgetforms(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Ljava/util/List;

    move-result-object v1

    .line 308
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p1, v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->teachStatus(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 307
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 310
    :cond_0
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-static {p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->-$$Nest$fgetstatusText(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "\u0645\u0627 \u0633\u0645\u0639\u062a\u0634 \u062d\u0627\u062c\u0629 \u2014 \u0633\u062c\u0651\u0644 \u062a\u0627\u0646\u064a"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    :goto_0
    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 300
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->invoke(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 303
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;->this$0:Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    new-instance v1, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 313
    const/4 p1, 0x0

    return-object p1
.end method
