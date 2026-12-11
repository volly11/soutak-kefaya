.class public final Lcom/ousha/voiceaccess/ui/NotesActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "NotesActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/ui/NotesActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNotesActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NotesActivity.kt\ncom/ousha/voiceaccess/ui/NotesActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,99:1\n1#2:100\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0007\u001a\u00020\u00082\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0014J\u0008\u0010\u000b\u001a\u00020\u0008H\u0014J\u0010\u0010\u000c\u001a\u00020\u00082\u0006\u0010\r\u001a\u00020\u000eH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/NotesActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "field",
        "Landroid/widget/EditText;",
        "notesFile",
        "Ljava/io/File;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onPause",
        "saveNotes",
        "showToast",
        "",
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
.field public static final Companion:Lcom/ousha/voiceaccess/ui/NotesActivity$Companion;

.field private static final FILE_NAME:Ljava/lang/String; = "notes.txt"


# instance fields
.field private field:Landroid/widget/EditText;

.field private notesFile:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$oQpFYLR3-eB4vNlkbVAzMttQfk8(Lcom/ousha/voiceaccess/ui/NotesActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/ui/NotesActivity;->onCreate$lambda$8$lambda$7(Lcom/ousha/voiceaccess/ui/NotesActivity;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/ousha/voiceaccess/ui/NotesActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/ui/NotesActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/NotesActivity;->Companion:Lcom/ousha/voiceaccess/ui/NotesActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private static final onCreate$lambda$8$lambda$7(Lcom/ousha/voiceaccess/ui/NotesActivity;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 71
    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/ui/NotesActivity;->saveNotes(Z)V

    return-void
.end method

.method private final saveNotes(Z)V
    .locals 4

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/NotesActivity;->notesFile:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "notesFile"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/NotesActivity;->field:Landroid/widget/EditText;

    if-nez v2, :cond_1

    const-string v2, "field"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v1

    :cond_1
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v0, v2, v1, v3, v1}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    if-eqz p1, :cond_2

    .line 89
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v1, "\u0627\u062a\u062d\u0641\u0638\u062a \u0639\u0644\u0649 \u062a\u0644\u064a\u0641\u0648\u0646\u0643"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    if-eqz p1, :cond_2

    .line 91
    check-cast p0, Landroid/content/Context;

    const-string p1, "\u0645\u0642\u062f\u0631\u062a\u0634 \u0623\u062d\u0641\u0638 \u2014 \u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/NotesActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "notes.txt"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/NotesActivity;->notesFile:Ljava/io/File;

    .line 27
    new-instance p1, Landroid/widget/LinearLayout;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 28
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 29
    sget v2, Lcom/ousha/voiceaccess/R$drawable;->bg_screen:I

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 30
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

    .line 32
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 33
    const-string v3, "\u0645\u0644\u0627\u062d\u0638\u0627\u062a\u0643"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41e00000    # 28.0f

    .line 34
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 35
    invoke-virtual {v2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 36
    sget v3, Lcom/ousha/voiceaccess/R$color;->soutak_green:I

    invoke-static {v0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 32
    check-cast v2, Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    sget v3, Lcom/ousha/voiceaccess/R$color;->gold:I

    invoke-static {v0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 40
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0x40

    invoke-virtual {v4, v0, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v6, 0x4

    invoke-virtual {v5, v0, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 41
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/4 v5, 0x6

    invoke-virtual {v4, v0, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v6, 0xe

    invoke-virtual {v5, v0, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v4, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 40
    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 45
    const-string v3, "\u0627\u0643\u062a\u0628 \u0623\u064a \u0645\u0644\u0627\u062d\u0638\u0629 \u0639\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u2014 \u0628\u062a\u062a\u062d\u0641\u0638 \u0639\u0644\u0649 \u062a\u0644\u064a\u0641\u0648\u0646\u0643 \u0628\u0633\u060c \u0648\u0645\u0634 \u0628\u062a\u062a\u0628\u0639\u062a \u0644\u0623\u064a \u062d\u062f."

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41980000    # 19.0f

    .line 46
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 47
    sget v3, Lcom/ousha/voiceaccess/R$color;->ink:I

    invoke-static {v0, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0xa

    invoke-virtual {v3, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v7, v7, v7, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 44
    check-cast v2, Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 50
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 51
    iget-object v3, p0, Lcom/ousha/voiceaccess/ui/NotesActivity;->notesFile:Ljava/io/File;

    const-string v5, "notesFile"

    const/4 v8, 0x0

    if-nez v3, :cond_0

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v8

    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/ousha/voiceaccess/ui/NotesActivity;->notesFile:Ljava/io/File;

    if-nez v3, :cond_1

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v8

    :cond_1
    invoke-static {v3, v8, v1, v8}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v1, ""

    :goto_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 52
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 53
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setMinLines(I)V

    const/16 v1, 0x30

    .line 54
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setGravity(I)V

    .line 55
    sget v1, Lcom/ousha/voiceaccess/R$drawable;->bg_input:I

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 56
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v1, v0, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v4, 0xc

    invoke-virtual {v3, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v5, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v5, v0, v6}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    sget-object v6, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v6, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v2, v1, v3, v5, v6}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 57
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, -0x1

    invoke-direct {v1, v5, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    iput-object v2, p0, Lcom/ousha/voiceaccess/ui/NotesActivity;->field:Landroid/widget/EditText;

    .line 63
    check-cast v2, Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 65
    const-string v2, "\u062d\u0641\u0638"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 66
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v2, v0, v1}, Lcom/ousha/voiceaccess/ui/UiKit;->stylePrimaryButton(Landroid/content/Context;Landroid/widget/Button;)V

    .line 67
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 70
    sget-object v3, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v3, v0, v4}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const/16 v5, 0x8

    invoke-virtual {v4, v0, v5}, Lcom/ousha/voiceaccess/ui/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v7, v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    .line 67
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    new-instance v2, Lcom/ousha/voiceaccess/ui/NotesActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/ousha/voiceaccess/ui/NotesActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/ui/NotesActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 74
    const-string v2, "\u0645\u0644\u0627\u062d\u0638\u0627\u062a\u0643 \u0645\u062d\u0644\u064a\u0629 100% \u2014 \u0645\u0641\u064a\u0634 \u0625\u0646\u062a\u0631\u0646\u062a \u0641\u064a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0623\u0635\u0644\u064b\u0627."

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41880000    # 17.0f

    .line 75
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 76
    sget v2, Lcom/ousha/voiceaccess/R$color;->ink_muted:I

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/ui/NotesActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 82
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    const/4 v0, 0x0

    .line 83
    invoke-direct {p0, v0}, Lcom/ousha/voiceaccess/ui/NotesActivity;->saveNotes(Z)V

    return-void
.end method
