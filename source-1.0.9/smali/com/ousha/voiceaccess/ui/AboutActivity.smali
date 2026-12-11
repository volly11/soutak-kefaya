.class public final Lcom/ousha/voiceaccess/ui/AboutActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AboutActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAboutActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AboutActivity.kt\ncom/ousha/voiceaccess/ui/AboutActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,65:1\n1#2:66\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0002J\u0012\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0014J\u0008\u0010\t\u001a\u00020\u0004H\u0002\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/AboutActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "appVersion",
        "",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "readLicense",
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


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private final appVersion()Ljava/lang/String;
    .locals 2

    .line 50
    :try_start_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/AboutActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/AboutActivity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 51
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\u0643\u0648\u062f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 53
    :catch_0
    const-string p0, "1.0.5"

    :goto_0
    return-object p0
.end method

.method private final readLicense()Ljava/lang/String;
    .locals 0

    const-string p0, "\u0645\u062d\u0631\u0643 \u0627\u0644\u0633\u0645\u0639 \u0627\u0644\u0639\u0631\u0628\u0649: sherpa-onnx (\u0631\u062e\u0635\u0629 Apache-2.0) \u0628\u0646\u0645\u0648\u0630\u062c zipformer \u0639\u0631\u0628\u0649\u060c \u0628\u064a\u0634\u062a\u063a\u0644 \u0623\u0648\u0641 \u0644\u0627\u064a\u0646 \u0628\u0627\u0644\u0643\u0627\u0645\u0644 \u0639\u0644\u0649 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646. \u0627\u0644\u0625\u0645\u0644\u0627\u0621 \u0648\u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0628\u0646\u0641\u0633 \u0627\u0644\u0645\u062d\u0631\u0643 \u0627\u0644\u0639\u0631\u0628\u0649."

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 20
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    sget-object p1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/ousha/voiceaccess/ui/UiKit;->screenRoot(Landroid/content/Context;)Lkotlin/Pair;

    move-result-object p1

    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 22
    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/ui/AboutActivity;->setContentView(Landroid/view/View;)V

    .line 24
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0635\u0648\u062a\u0643 \u0643\u0641\u0627\u064a\u0647"

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 25
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/AboutActivity;->appVersion()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u0644\u0646\u0633\u062e\u0629: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 28
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0645\u062d\u0631\u0643 \u0639\u0631\u0628\u0649 \u0623\u0648\u0641 \u0644\u0627\u064a\u0646 \u2014 sherpa-onnx"

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 29
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    .line 31
    const-string v2, "\u0627\u0644\u0625\u0645\u0644\u0627\u0621 \u0627\u0644\u062d\u0631 \u0648\u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0628\u0646\u0641\u0633 \u0645\u062d\u0631\u0643 \u0627\u0644\u0633\u0645\u0639 \u0627\u0644\u0639\u0631\u0628\u0649 (sherpa-onnx)\u060c \u0623\u0648\u0641 \u0644\u0627\u064a\u0646 \u0628\u0627\u0644\u0643\u0627\u0645\u0644."

    .line 29
    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 35
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0627\u0644\u0645\u062d\u0631\u0643"

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 36
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0645\u062d\u0631\u0643 \u0627\u0644\u0633\u0645\u0639: \u0645\u0633\u0628\u0627\u0631 \u2014 Zipformer v3.1 int8 (sherpa-onnx 2.0.4)\u060c \u0623\u0648\u0641\u0644\u0627\u064a\u0646 \u0628\u0627\u0644\u0643\u0627\u0645\u0644."

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 37
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0627\u0644\u0646\u0645\u0648\u0630\u062c \u0628\u064a\u062a\u062d\u0645\u0651\u0644 \u0639\u0646\u062f \u0627\u0644\u0637\u0644\u0628 \u0628\u0633\u060c \u0648\u0628\u064a\u062a\u0641\u0631\u0651\u063a \u0644\u0645\u0627 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u064a\u0648\u0642\u0641 \u2014 \u0639\u0634\u0627\u0646 \u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629 \u0648\u0627\u0644\u062d\u0631\u0627\u0631\u0629."

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 39
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0627\u0644\u0628\u0637\u0627\u0631\u064a\u0629 \u0648\u0627\u0644\u062d\u0631\u0627\u0631\u0629"

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 40
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    sget-object v2, Lcom/ousha/voiceaccess/data/SessionLog;->INSTANCE:Lcom/ousha/voiceaccess/data/SessionLog;

    invoke-virtual {v2, v0}, Lcom/ousha/voiceaccess/data/SessionLog;->describeLastSession(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 41
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0627\u0644\u0623\u0631\u0642\u0627\u0645 \u062f\u064a \u0645\u0646 \u0633\u062c\u0644 \u062c\u0644\u0633\u0627\u062a \u0641\u0639\u0644\u064a \u0639\u0644\u0649 \u062a\u0644\u064a\u0641\u0648\u0646\u0643 \u2014 \u0645\u0641\u064a\u0634 \u0631\u0642\u0645 \u0645\u062a\u062f\u064e\u0651\u0639\u0649 \u0642\u0628\u0644 \u0627\u062e\u062a\u0628\u0627\u0631 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646."

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addNote(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 43
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0631\u062e\u0635\u0629 \u0627\u0644\u0645\u062d\u0631\u0643"

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 44
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/AboutActivity;->readLicense()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p1, v0, p0}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    return-void
.end method
