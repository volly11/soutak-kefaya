.class public final Lcom/ousha/voiceaccess/ui/TeachAppActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "TeachAppActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;,
        Lcom/ousha/voiceaccess/ui/TeachAppActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTeachAppActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TeachAppActivity.kt\ncom/ousha/voiceaccess/ui/TeachAppActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,284:1\n1045#2:285\n*S KotlinDebug\n*F\n+ 1 TeachAppActivity.kt\ncom/ousha/voiceaccess/ui/TeachAppActivity\n*L\n92#1:285\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u0000 \u001d2\u00020\u0001:\u0002\u001c\u001dB\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0012H\u0002J\u0012\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0014J\u0008\u0010\u0017\u001a\u00020\u0014H\u0014J\u0008\u0010\u0018\u001a\u00020\u0014H\u0002J\u0008\u0010\u0019\u001a\u00020\u0014H\u0002J\u0008\u0010\u001a\u001a\u00020\u0014H\u0002J\u0008\u0010\u001b\u001a\u00020\u0014H\u0002R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/TeachAppActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "enrollment",
        "Lcom/ousha/voiceaccess/ui/EnrollmentSession;",
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        "forms",
        "",
        "",
        "nameField",
        "Landroid/widget/EditText;",
        "recordButton",
        "Landroid/widget/Button;",
        "selectedApp",
        "Landroid/content/pm/ResolveInfo;",
        "statusText",
        "Landroid/widget/TextView;",
        "loadApps",
        "",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "onRecordTap",
        "renderList",
        "renderTeach",
        "updateRecordButton",
        "AppAdapter",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/ousha/voiceaccess/ui/TeachAppActivity$Companion;

.field private static final TEACH_SLOT:I


# instance fields
.field private final enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ousha/voiceaccess/ui/EnrollmentSession<",
            "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
            ">;"
        }
    .end annotation
.end field

.field private final forms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private nameField:Landroid/widget/EditText;

.field private recordButton:Landroid/widget/Button;

.field private selectedApp:Landroid/content/pm/ResolveInfo;

.field private statusText:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$_JZWEFVb7V5flDBWTwrKQkOQVXg(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->renderList$lambda$8(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->Companion:Lcom/ousha/voiceaccess/ui/TeachAppActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 36
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->forms:Ljava/util/List;

    .line 45
    new-instance v0, Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    .line 46
    sget-object v1, Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$1;->INSTANCE:Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$1;

    check-cast v1, Lkotlin/jvm/functions/Function2;

    .line 47
    sget-object v2, Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$2;->INSTANCE:Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$2;

    check-cast v2, Lkotlin/jvm/functions/Function1;

    .line 48
    new-instance v3, Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$3;

    invoke-direct {v3, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$enrollment$3;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    .line 45
    invoke-direct {v0, v1, v2, v3}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;-><init>(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    return-void
.end method

.method public static final synthetic access$getEnrollment$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Lcom/ousha/voiceaccess/ui/EnrollmentSession;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    return-object p0
.end method

.method public static final synthetic access$getForms$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Ljava/util/List;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->forms:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getNameField$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Landroid/widget/EditText;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->nameField:Landroid/widget/EditText;

    return-object p0
.end method

.method public static final synthetic access$getSelectedApp$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Landroid/content/pm/ResolveInfo;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->selectedApp:Landroid/content/pm/ResolveInfo;

    return-object p0
.end method

.method public static final synthetic access$getStatusText$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)Landroid/widget/TextView;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$onRecordTap(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->onRecordTap()V

    return-void
.end method

.method public static final synthetic access$renderList(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->renderList()V

    return-void
.end method

.method public static final synthetic access$setSelectedApp$p(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Landroid/content/pm/ResolveInfo;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->selectedApp:Landroid/content/pm/ResolveInfo;

    return-void
.end method

.method public static final synthetic access$updateRecordButton(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->updateRecordButton()V

    return-void
.end method

.method private final loadApps()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 89
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "addCategory(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    const-string v1, "queryIntentActivities(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    check-cast v0, Ljava/lang/Iterable;

    .line 285
    new-instance v1, Lcom/ousha/voiceaccess/ui/TeachAppActivity$loadApps$$inlined$sortedBy$1;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$loadApps$$inlined$sortedBy$1;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final onRecordTap()V
    .locals 3

    .line 257
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->getRecordingSlot()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 258
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->finish(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 259
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v2, "\u0628\u062d\u0648\u0651\u0644 \u0635\u0648\u062a\u0643\u2026"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 260
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->updateRecordButton()V

    :cond_0
    return-void

    .line 264
    :cond_1
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isBusy()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 265
    check-cast p0, Landroid/content/Context;

    const-string v0, "\u062e\u0644\u0651\u0635 \u0627\u0644\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062d\u0627\u0644\u064a \u0627\u0644\u0623\u0648\u0644"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 268
    :cond_2
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    new-instance v2, Lcom/ousha/voiceaccess/ui/TeachAppActivity$onRecordTap$started$1;

    invoke-direct {v2, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$onRecordTap$started$1;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-virtual {v0, v1, v2}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->begin(ILkotlin/jvm/functions/Function0;)Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;

    move-result-object v0

    .line 272
    sget-object v1, Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;->STARTED:Lcom/ousha/voiceaccess/ui/EnrollmentSession$BeginResult;

    if-eq v0, v1, :cond_3

    .line 273
    check-cast p0, Landroid/content/Context;

    const-string v0, "\u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0645\u0634 \u0645\u062a\u0627\u062d"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 276
    :cond_3
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->updateRecordButton()V

    .line 277
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->statusText:Landroid/widget/TextView;

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const-string v0, "\u0628\u0633\u062c\u0651\u0644\u2026 \u0642\u0648\u0644 \u0627\u0644\u0627\u0633\u0645 \u062f\u0644\u0648\u0642\u062a\u064a"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private final renderList()V
    .locals 8

    .line 98
    new-instance v0, Landroid/widget/LinearLayout;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 99
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 100
    sget v3, Lcom/ousha/voiceaccess/R$drawable;->bg_screen:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 101
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0x14

    invoke-virtual {v3, v1, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v6, 0x10

    invoke-virtual {v5, v1, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v6, v1, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v7, 0x18

    invoke-virtual {v6, v1, v7}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v3, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 103
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 104
    const-string v4, "\u0639\u0644\u0651\u0645 \u0628\u0631\u0646\u0627\u0645\u062c \u062c\u062f\u064a\u062f"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41e00000    # 28.0f

    .line 105
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 106
    invoke-virtual {v3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 107
    sget v2, Lcom/ousha/voiceaccess/R$color;->soutak_green:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 103
    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 110
    sget v3, Lcom/ousha/voiceaccess/R$color;->gold:I

    invoke-static {v1, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 111
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0x40

    invoke-virtual {v4, v1, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v6, 0x4

    invoke-virtual {v5, v1, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 112
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v5, 0x6

    invoke-virtual {v4, v1, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v6, 0xe

    invoke-virtual {v5, v1, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 111
    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    const-string v3, "\u0627\u062e\u062a\u0627\u0631 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0627\u0644\u0644\u064a \u0639\u0627\u064a\u0632 \u062a\u0639\u0644\u0651\u0645\u0647 \u2014 \u0648\u0628\u0639\u062f\u064a\u0646 \u0633\u062c\u0651\u0644 \u0627\u0633\u0645\u0647 \u0628\u0635\u0648\u062a\u0643 \u0648\u0627\u0643\u062a\u0628\u0647."

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41980000    # 19.0f

    .line 117
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 118
    sget v3, Lcom/ousha/voiceaccess/R$color;->ink:I

    invoke-static {v1, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0xa

    invoke-virtual {v3, v1, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v7, v7, v7, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 115
    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 122
    const-string v3, "\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 \u0628\u0631\u0646\u0627\u0645\u062c\u2026"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 123
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 124
    sget v3, Lcom/ousha/voiceaccess/R$drawable;->bg_input:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 125
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v3, v1, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0xc

    invoke-virtual {v4, v1, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v7, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v7, v1, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    sget-object v7, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v7, v1, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v3, v4, v6, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 127
    move-object v3, v2

    check-cast v3, Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 128
    new-instance v3, Landroid/widget/ListView;

    invoke-direct {v3, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 129
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    move-object v1, v3

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 135
    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->setContentView(Landroid/view/View;)V

    .line 137
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->loadApps()Ljava/util/List;

    move-result-object v0

    .line 138
    new-instance v1, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;

    invoke-direct {v1, p0, v0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Ljava/util/List;)V

    .line 139
    move-object v4, v1

    check-cast v4, Landroid/widget/ListAdapter;

    invoke-virtual {v3, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 140
    new-instance v4, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderList$4;

    invoke-direct {v4, v1, v0, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderList$4;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;Ljava/util/List;Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v4, Landroid/text/TextWatcher;

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 153
    new-instance v0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v1}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;)V

    invoke-virtual {v3, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private static final renderList$lambda$8(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$adapter"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    invoke-virtual {p1, p4}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.content.pm.ResolveInfo"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/content/pm/ResolveInfo;

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->selectedApp:Landroid/content/pm/ResolveInfo;

    .line 155
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->forms:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 156
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->renderTeach()V

    return-void
.end method

.method private final renderTeach()V
    .locals 9

    .line 201
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->selectedApp:Landroid/content/pm/ResolveInfo;

    if-nez v0, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 203
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 204
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/ousha/voiceaccess/ui/UiKit;->screenRoot(Landroid/content/Context;)Lkotlin/Pair;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/ScrollView;

    invoke-virtual {v2}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 205
    check-cast v4, Landroid/view/View;

    invoke-virtual {p0, v4}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->setContentView(Landroid/view/View;)V

    .line 206
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0639\u0644\u0651\u0645: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v3, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 207
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0644\u062d\u0632\u0645\u0629: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v3, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 208
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "1. \u062f\u0648\u0633 \u00ab\u0633\u062c\u0651\u0644\u00bb \u0648\u0642\u0648\u0644 \u0627\u0633\u0645 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0632\u064a \u0645\u0627 \u0628\u062a\u0642\u0648\u0644\u0647 \u0639\u0627\u062f\u064a (\u00ab"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\u00bb). \u0633\u062c\u0651\u0644 4 \u0645\u0631\u0627\u062a \u0639\u0644\u0649 \u0627\u0644\u0623\u0642\u0644 \u0648\u0628\u0643\u0630\u0627 \u0635\u064a\u063a\u0629 \u0639\u0634\u0627\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u064a\u0641\u0647\u0645\u0643 \u0641\u064a \u0643\u0644 \u0627\u0644\u0638\u0631\u0648\u0641 \u2014 \u0648\u0644\u0648 \u0639\u0644\u0651\u0645\u062a \u0646\u0641\u0633 \u0627\u0644\u0627\u0633\u0645 \u062a\u0627\u0646\u064a \u0627\u0644\u0635\u064a\u063a \u0627\u0644\u062c\u062f\u064a\u062f\u0629 \u0647\u062a\u062a\u0636\u0627\u0641 \u0639\u0644\u0649 \u0627\u0644\u0642\u062f\u064a\u0645\u0629 \u2014 \u0643\u0644 \u062a\u0633\u062c\u064a\u0644\u0629 \u0647\u062a\u0638\u0647\u0631\u0644\u0643 \u0633\u0645\u0639\u0647\u0627 \u0625\u0632\u0627\u064a. \u0648\u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0628\u064a\u0636\u064a\u0641 9 \u0635\u064a\u063a \u0645\u0643\u062a\u0648\u0628\u0629 \u0644\u0648\u062d\u062f\u0647 \u0644\u0643\u0644 \u0623\u0645\u0631."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2, v3, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 209
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v5, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$1;

    invoke-direct {v5, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$1;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v6, "\u0633\u062c\u0651\u0644"

    invoke-virtual {v4, v2, v3, v6, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addButton(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v4

    iput-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->recordButton:Landroid/widget/Button;

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v5, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$5;

    invoke-direct {v5, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$5;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    const-string v6, "\u0633\u062c\u0651\u0644 \u0627\u0644\u0642\u0641\u0644"

    invoke-virtual {v4, v2, v3, v6, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addButton(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    move-result-object v4

    .line 210
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->updateRecordButton()V

    .line 211
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 212
    iget-object v5, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->forms:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "\u0644\u0633\u0647 \u0645\u0641\u064a\u0634 \u062a\u0633\u062c\u064a\u0644"

    goto :goto_0

    :cond_1
    iget-object v5, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->forms:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0627\u062a\u0633\u062c\u0651\u0644 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u0635\u064a\u063a\u0629"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_0
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 213
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 214
    sget v5, Lcom/ousha/voiceaccess/R$color;->ink:I

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 215
    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v6, 0x4

    invoke-virtual {v5, v3, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v7, 0x8

    invoke-virtual {v6, v3, v7}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v5, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 211
    iput-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->statusText:Landroid/widget/TextView;

    .line 217
    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v5, "2. \u0627\u0643\u062a\u0628 \u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u0644\u064a \u0633\u062c\u0651\u0644\u062a\u0647 \u2014 \u062f\u0647 \u0627\u0644\u0644\u064a \u0647\u064a\u0638\u0647\u0631 \u0641\u064a \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0623\u0648\u0627\u0645\u0631:"

    invoke-virtual {v4, v2, v3, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 219
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 220
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41980000    # 19.0f

    .line 221
    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 222
    sget v1, Lcom/ousha/voiceaccess/R$drawable;->bg_input:I

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 223
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0xe

    invoke-virtual {v1, v3, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v7, 0xc

    invoke-virtual {v6, v3, v7}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    sget-object v8, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v8, v3, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    sget-object v8, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v8, v3, v7}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v1, v6, v5, v7}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 219
    iput-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->nameField:Landroid/widget/EditText;

    .line 225
    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    new-instance v4, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;

    invoke-direct {v4, p0, v0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$renderTeach$4;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Ljava/lang/String;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    const-string p0, "\u062d\u0641\u0638"

    invoke-virtual {v1, v2, v3, p0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->addButton(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)Landroid/widget/Button;

    .line 240
    sget-object p0, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v0, "\u062c\u0631\u0651\u0628: \u0642\u0648\u0644 \u0627\u0644\u0627\u0633\u0645 \u062f\u0644\u0648\u0642\u062a\u064a \u0648\u0647\u064a\u062a\u0641\u062a\u062d. \u0644\u0648 \u0645\u0641\u062a\u062d\u0634\u060c \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0647\u064a\u0639\u0631\u0636\u0644\u0643 \u0627\u0644\u0623\u0633\u0645\u0627\u0621 \u0627\u0644\u0642\u0631\u064a\u0628\u0629 \u0648\u062a\u062e\u062a\u0627\u0631."

    invoke-virtual {p0, v2, v3, v0}, Lcom/ousha/voiceaccess/ui/UiKit;->addNote(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method

.method private final updateRecordButton()V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->recordButton:Landroid/widget/Button;

    if-eqz v0, :cond_2

    .line 248
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->getRecordingSlot()I

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "\u0648\u0642\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_0

    .line 249
    :cond_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0628\u062d\u0648\u0651\u0644\u2026"

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_0

    .line 250
    :cond_1
    const-string v1, "\u0633\u062c\u0651\u0644"

    check-cast v1, Ljava/lang/CharSequence;

    .line 247
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->isTranscribing()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_2
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 64
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 65
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object p1

    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    new-instance v1, Lcom/ousha/voiceaccess/ui/TeachAppActivity$onCreate$1;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity$onCreate$1;-><init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    check-cast v1, Landroidx/activity/OnBackPressedCallback;

    invoke-virtual {p1, v0, v1}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    .line 78
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->renderList()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->enrollment:Lcom/ousha/voiceaccess/ui/EnrollmentSession;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/ui/EnrollmentSession;->cancelAll()V

    .line 83
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method
