.class public final Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MyTaughtAppsActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0002J\u0012\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0014J\u0008\u0010\u0012\u001a\u00020\u000fH\u0014J\u0008\u0010\u0013\u001a\u00020\u000fH\u0002J\u0010\u0010\u0014\u001a\u00020\u000f2\u0006\u0010\u0015\u001a\u00020\u0007H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "listView",
        "Landroid/widget/ListView;",
        "rows",
        "",
        "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
        "store",
        "Lcom/ousha/voiceaccess/data/TaughtStore;",
        "isInstalled",
        "",
        "packageName",
        "",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onResume",
        "refresh",
        "showEditDialog",
        "row",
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
.field private listView:Landroid/widget/ListView;

.field private rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
            ">;"
        }
    .end annotation
.end field

.field private store:Lcom/ousha/voiceaccess/data/TaughtStore;


# direct methods
.method public static synthetic $r8$lambda$-4SuB83WllSq83w1R2J_fqswHEs(Landroid/widget/EditText;Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->showEditDialog$lambda$8(Landroid/widget/EditText;Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ELGHKo329h7GEmCndxqSFqyGIhQ(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->showEditDialog$lambda$9(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$TQ_H0paJ9Bi-J_Bqh3wq9BzMqiU(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->onCreate$lambda$6(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 26
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->rows:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getRows$p(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)Ljava/util/List;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->rows:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$isInstalled(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Ljava/lang/String;)Z
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->isInstalled(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private final isInstalled(Ljava/lang/String;)Z
    .locals 5

    .line 113
    const-string v0, "WAKE_BATAL"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const/4 v0, 0x2

    const/4 v2, 0x0

    .line 114
    const-string v3, "NUMBER:"

    const/4 v4, 0x0

    invoke-static {p1, v3, v4, v0, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move v1, v4

    :cond_1
    :goto_0
    return v1
.end method

.method private static final onCreate$lambda$6(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->rows:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->showEditDialog(Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;)V

    return-void
.end method

.method private final refresh()V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->store:Lcom/ousha/voiceaccess/data/TaughtStore;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "store"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/data/TaughtStore;->allRows()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->rows:Ljava/util/List;

    .line 75
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->listView:Landroid/widget/ListView;

    if-nez v0, :cond_1

    const-string v0, "listView"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;-><init>(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)V

    check-cast v0, Landroid/widget/ListAdapter;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 107
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 108
    check-cast p0, Landroid/content/Context;

    const-string v0, "\u0644\u0633\u0647 \u0645\u0641\u064a\u0634 \u0628\u0631\u0627\u0645\u062c \u0645\u062a\u0639\u0644\u064e\u0651\u0645\u0629"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    return-void
.end method

.method private final showEditDialog(Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;)V
    .locals 5

    .line 126
    new-instance v0, Landroid/widget/EditText;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 128
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 130
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 131
    const-string v1, "\u0639\u062f\u0651\u0644 \u0623\u0648 \u0627\u0645\u0633\u062d"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 132
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u0644\u062d\u0632\u0645\u0629: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 133
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 134
    const-string v2, "\u062d\u0641\u0638"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, p0, p1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$$ExternalSyntheticLambda0;-><init>(Landroid/widget/EditText;Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 144
    const-string v1, "\u0645\u0633\u062d"

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;)V

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 149
    const-string p1, "\u0625\u0644\u063a\u0627\u0621"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 150
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final showEditDialog$lambda$8(Landroid/widget/EditText;Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;Landroid/content/DialogInterface;I)V
    .locals 2

    const-string p3, "$input"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "this$0"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$row"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 136
    move-object p3, p0

    check-cast p3, Ljava/lang/CharSequence;

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    const/4 p4, 0x0

    if-nez p3, :cond_0

    .line 137
    check-cast p1, Landroid/content/Context;

    const-string p0, "\u0627\u0644\u0627\u0633\u0645 \u0645\u064a\u0646\u0641\u0639\u0634 \u064a\u0628\u0642\u0649 \u0641\u0627\u0636\u064a"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p1, p0, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 139
    :cond_0
    iget-object p3, p1, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->store:Lcom/ousha/voiceaccess/data/TaughtStore;

    if-nez p3, :cond_1

    const-string p3, "store"

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p3, 0x0

    :cond_1
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getId()J

    move-result-wide v0

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->formsWithLabel(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p3, v0, v1, p0, p2}, Lcom/ousha/voiceaccess/data/TaughtStore;->update(JLjava/lang/String;Ljava/util/List;)I

    .line 140
    move-object p0, p1

    check-cast p0, Landroid/content/Context;

    const-string p2, "\u0627\u062a\u062d\u0641\u0638"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p0, p2, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 141
    invoke-direct {p1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->refresh()V

    :goto_0
    return-void
.end method

.method private static final showEditDialog$lambda$9(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;Landroid/content/DialogInterface;I)V
    .locals 2

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$row"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    iget-object p2, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->store:Lcom/ousha/voiceaccess/data/TaughtStore;

    if-nez p2, :cond_0

    const-string p2, "store"

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getId()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/ousha/voiceaccess/data/TaughtStore;->delete(J)I

    .line 146
    move-object p2, p0

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u0627\u062a\u0645\u0633\u062d \u00ab"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\u00bb"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 147
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->refresh()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 29
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    new-instance p1, Lcom/ousha/voiceaccess/data/TaughtStore;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/ousha/voiceaccess/data/TaughtStore;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->store:Lcom/ousha/voiceaccess/data/TaughtStore;

    .line 31
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 32
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 33
    sget v2, Lcom/ousha/voiceaccess/R$drawable;->bg_screen:I

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 34
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v3, 0x14

    invoke-virtual {v2, v0, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0x10

    invoke-virtual {v4, v0, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v5, v0, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v6, 0x18

    invoke-virtual {v5, v0, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 36
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 37
    const-string v3, "\u0628\u0631\u0627\u0645\u062c\u064a \u0627\u0644\u0644\u064a \u0639\u0644\u0651\u0645\u062a\u0647\u0627"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41e00000    # 28.0f

    .line 38
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 39
    invoke-virtual {v2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 40
    sget v1, Lcom/ousha/voiceaccess/R$color;->soutak_green:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 36
    check-cast v2, Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 42
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 43
    sget v2, Lcom/ousha/voiceaccess/R$color;->gold:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 44
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0x40

    invoke-virtual {v3, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v5, 0x4

    invoke-virtual {v4, v0, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 45
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v4, 0x6

    invoke-virtual {v3, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0xe

    invoke-virtual {v4, v0, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 44
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 49
    const-string v2, "\u062f\u0648\u0633 \u0639\u0644\u0649 \u0623\u064a \u0628\u0631\u0646\u0627\u0645\u062c \u0639\u0634\u0627\u0646 \u062a\u0639\u062f\u0651\u0644 \u0627\u0633\u0645\u0647 \u0623\u0648 \u062a\u0645\u0633\u062d\u0647."

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41980000    # 19.0f

    .line 50
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 51
    sget v2, Lcom/ousha/voiceaccess/R$color;->ink:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v3, 0xa

    invoke-virtual {v2, v0, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v5, v5, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 48
    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 55
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    iput-object v1, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->listView:Landroid/widget/ListView;

    .line 60
    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->setContentView(Landroid/view/View;)V

    .line 63
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->listView:Landroid/widget/ListView;

    if-nez p1, :cond_0

    const-string p1, "listView"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    new-instance v0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 69
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 70
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->refresh()V

    return-void
.end method
