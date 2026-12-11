.class final Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;
.super Landroid/widget/BaseAdapter;
.source "TeachAppActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/ui/TeachAppActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "AppAdapter"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTeachAppActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TeachAppActivity.kt\ncom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,284:1\n1#2:285\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u0013\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u0008\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0007H\u0016J\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\n\u001a\u00020\u0007H\u0016J\"\u0010\r\u001a\u00020\u000e2\u0006\u0010\n\u001a\u00020\u00072\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0014\u0010\u0012\u001a\u00020\u00132\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003R\u0014\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;",
        "Landroid/widget/BaseAdapter;",
        "apps",
        "",
        "Landroid/content/pm/ResolveInfo;",
        "(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Ljava/util/List;)V",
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
        "update",
        "",
        "newApps",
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
.field private apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;


# direct methods
.method public constructor <init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/ResolveInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "apps"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->apps:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 166
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->apps:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 167
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->apps:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const-string v0, "parent"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    instance-of p3, p2, Landroid/widget/LinearLayout;

    if-eqz p3, :cond_0

    check-cast p2, Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/16 p3, 0xc

    const/4 v0, 0x0

    if-nez p2, :cond_1

    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {p2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    .line 172
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 173
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 174
    sget v2, Lcom/ousha/voiceaccess/R$drawable;->bg_card:I

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 175
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v2, v1, p3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0xa

    invoke-virtual {v3, v1, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v5, v1, p3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v6, v1, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {p2, v2, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 176
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 179
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0x8

    invoke-virtual {v3, v1, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v0, v0, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 176
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    :cond_1
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 182
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->apps:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    .line 183
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    .line 184
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 185
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    check-cast v2, Landroid/content/Context;

    const/16 v5, 0x30

    invoke-virtual {v4, v2, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v6, v2, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    check-cast v1, Landroid/view/View;

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->this$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    .line 188
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41980000    # 19.0f

    .line 189
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 190
    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 191
    check-cast p0, Landroid/content/Context;

    sget p1, Lcom/ousha/voiceaccess/R$color;->ink:I

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 192
    sget-object p1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {p1, p0, p3}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v1, p0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 187
    check-cast v1, Landroid/view/View;

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    check-cast p2, Landroid/view/View;

    return-object p2
.end method

.method public final update(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/ResolveInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newApps"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->apps:Ljava/util/List;

    .line 163
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->notifyDataSetChanged()V

    return-void
.end method
