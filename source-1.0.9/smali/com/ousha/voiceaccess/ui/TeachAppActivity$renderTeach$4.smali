.class final Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;
.super Lkotlin/jvm/internal/Lambda;
.source "TeachAppActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/TeachAppActivity;->renderTeach()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->$packageName:Ljava/lang/String;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 226
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .locals 5

    .line 227
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$getNameField$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    const-string v0, ""

    .line 229
    :cond_1
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast p0, Landroid/content/Context;

    const-string v0, "\u0627\u0643\u062a\u0628 \u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u0623\u0648\u0644"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 230
    :cond_2
    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {v2}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$getForms$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast p0, Landroid/content/Context;

    const-string v0, "\u0633\u062c\u0651\u0644 \u0627\u0644\u0627\u0633\u0645 \u0628\u0635\u0648\u062a\u0643 \u0627\u0644\u0623\u0648\u0644"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 232
    :cond_3
    new-instance v2, Lcom/ousha/voiceaccess/data/TaughtStore;

    iget-object v3, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast v3, Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/ousha/voiceaccess/data/TaughtStore;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->$packageName:Ljava/lang/String;

    const-string v4, "$packageName"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {v4}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$getForms$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Ljava/util/List;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->formsWithLabel(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v0, v3, v4}, Lcom/ousha/voiceaccess/data/TaughtStore;->save(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)J

    iget-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {v4, v0, v3}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->offerClose(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast v2, Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u062a\u062d\u0641\u0638 \u00ab"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\u00bb \u2014 \u0642\u0648\u0644 \u0627\u0644\u0627\u0633\u0645 \u062f\u0644\u0648\u0642\u062a\u064a \u0648\u0647\u064a\u062a\u0641\u062a\u062d"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v2, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 234
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$setSelectedApp$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Landroid/content/pm/ResolveInfo;)V

    .line 235
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$getForms$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 236
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$renderList(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    :goto_1
    return-void
.end method
