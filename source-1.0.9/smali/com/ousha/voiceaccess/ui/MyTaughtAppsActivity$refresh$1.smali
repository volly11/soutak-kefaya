.class public final Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;
.super Landroid/widget/BaseAdapter;
.source "MyTaughtAppsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->refresh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMyTaughtAppsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MyTaughtAppsActivity.kt\ncom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,153:1\n1#2:154\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0003H\u0016J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u0006\u001a\u00020\u0003H\u0016J\"\u0010\t\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u000b\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1",
        "Landroid/widget/BaseAdapter;",
        "getCount",
        "",
        "getItem",
        "",
        "position",
        "getItemId",
        "",
        "getView",
        "Landroid/view/View;",
        "convertView",
        "parent",
        "Landroid/view/ViewGroup;",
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
.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;


# direct methods
.method constructor <init>(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    .line 75
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->access$getRows$p(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->access$getRows$p(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->access$getRows$p(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getId()J

    move-result-wide p0

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    const-string v0, "parent"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    instance-of p3, p2, Landroid/widget/LinearLayout;

    if-eqz p3, :cond_0

    check-cast p2, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/4 p3, 0x1

    if-nez p2, :cond_1

    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    check-cast v0, Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    .line 82
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    sget v1, Lcom/ousha/voiceaccess/R$drawable;->bg_card:I

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 84
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    check-cast v0, Landroid/content/Context;

    const/16 v2, 0xe

    invoke-virtual {v1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0xc

    invoke-virtual {v3, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v5, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v5, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p2, v1, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 85
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 88
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v3, 0xa

    invoke-virtual {v2, v0, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    .line 85
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    :cond_1
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 91
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    invoke-static {v0}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->access$getRows$p(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 92
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;->access$isInstalled(Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;Ljava/lang/String;)Z

    move-result v0

    .line 93
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    .line 94
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_2

    const-string v0, ""

    goto :goto_1

    :cond_2
    const-string v0, " \u2014 \u0645\u0634 \u0645\u0648\u062c\u0648\u062f"

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41980000    # 19.0f

    .line 95
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 96
    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 97
    check-cast v2, Landroid/content/Context;

    sget p3, Lcom/ousha/voiceaccess/R$color;->soutak_green:I

    invoke-static {v2, p3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    check-cast v1, Landroid/view/View;

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance p3, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    check-cast v0, Landroid/content/Context;

    invoke-direct {p3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity$refresh$1;->this$0:Lcom/ousha/voiceaccess/ui/MyTaughtAppsActivity;

    .line 100
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getUseCount()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2022 \u0627\u0633\u062a\u064f\u062e\u062f\u0645 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u0645\u0631\u0629"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 101
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 102
    check-cast p0, Landroid/content/Context;

    sget p1, Lcom/ousha/voiceaccess/R$color;->ink_muted:I

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 99
    check-cast p3, Landroid/view/View;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    check-cast p2, Landroid/view/View;

    return-object p2
.end method
