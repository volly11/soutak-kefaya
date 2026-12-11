.class public final Lcom/ousha/voiceaccess/ui/CommandsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "CommandsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;,
        Lcom/ousha/voiceaccess/ui/CommandsActivity$Companion;,
        Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;,
        Lcom/ousha/voiceaccess/ui/CommandsActivity$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \r2\u00020\u0001:\u0003\u000c\r\u000eB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0002J\u0012\u0010\t\u001a\u00020\u00042\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/CommandsActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "addCommandRow",
        "",
        "column",
        "Landroid/widget/LinearLayout;",
        "item",
        "Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "CommandItem",
        "Companion",
        "Phase",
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
.field private static final COMMANDS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/ousha/voiceaccess/ui/CommandsActivity$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity;->Companion:Lcom/ousha/voiceaccess/ui/CommandsActivity$Companion;

    const/16 v0, 0x61

    .line 77
    new-array v0, v0, [Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0623\u064a \u0628\u0631\u0646\u0627\u0645\u062c \u0628\u0627\u0633\u0645\u0647 \u0627\u0644\u0639\u0631\u0628\u064a \u0623\u0648 \u0627\u0644\u0644\u064a \u0639\u0644\u0651\u0645\u062a\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v4, "\u0623\u0633\u0627\u0633\u064a\u0627\u062a \u0648\u062a\u0646\u0642\u0651\u0644"

    const-string v5, "\u0627\u0641\u062a\u062d [\u0627\u0633\u0645 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 78
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u062f\u0631\u062c \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 79
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0646\u0633\u062e\u0629 \u0627\u0644\u0634\u063a\u0644 \u2014 \u0628\u0633 \u0644\u0648 \u0641\u064a\u0647 \u0645\u0644\u0641 \u0634\u063a\u0644 \u0639\u0644\u0649 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0641\u062a\u062d \u0646\u0633\u062e\u0629 \u0627\u0644\u0634\u063a\u0644 \u0645\u0646 [\u0628\u0631\u0646\u0627\u0645\u062c]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 80
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0631\u062c\u0639 \u0644\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0644\u064a \u0642\u0628\u0644\u0647\u0627"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0631\u062c\u0639"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 81
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0631\u0648\u062d \u0644\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 82
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0633\u062a\u0627\u0631\u0629 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 83
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0644\u0648\u062d\u0629 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 84
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0642\u0627\u064a\u0645\u0629 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 85
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0622\u062e\u0631 \u062a\u0637\u0628\u064a\u0642 \u0643\u0646\u062a \u0641\u064a\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0644\u064a \u0642\u0628\u0644\u0647"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 86
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0642\u0641\u0644 \u0634\u0627\u0634\u0629 \u0627\u0644\u062c\u0647\u0627\u0632"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0642\u0641\u0644 \u0627\u0644\u0634\u0627\u0634\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 87
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0642\u0627\u064a\u0645\u0629 \u0627\u0644\u0637\u0627\u0642\u0629 (\u0625\u0637\u0641\u0627\u0621)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0637\u0641\u064a \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 88
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0627\u062e\u062f \u0635\u0648\u0631\u0629 \u0645\u0646 \u0627\u0644\u0634\u0627\u0634\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062e\u062f \u0644\u0642\u0637\u0629 \u0634\u0627\u0634\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 89
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0643\u0631\u0631 \u0622\u062e\u0631 \u0623\u0645\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062a\u0627\u0646\u064a / \u0643\u0631\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 90
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0644\u063a\u064a \u0627\u0644\u0623\u0645\u0631 \u0627\u0644\u062d\u0627\u0644\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0625\u0644\u063a\u0627\u0621"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 91
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0628\u062d\u062b \u0628\u0627\u0644\u062f\u0627\u064a\u0631\u0629 \u2014 \u0645\u064a\u0632\u0629 \u0646\u0638\u0627\u0645 \u0645\u0634 \u0645\u0648\u062c\u0648\u062f\u0629 \u0639\u0644\u0649 HONOR X7b"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->NEVER:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062f\u0627\u064a\u0631\u0629 \u0627\u0644\u0628\u062d\u062b"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 92
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u062a\u0634\u063a\u064a\u0644 \u0648\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0648\u0633\u0627\u0626\u0637"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0634\u063a\u0651\u0644 / \u0648\u0642\u0651\u0641"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 93
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0631\u064a\u0643 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0645\u062a\u0627\u062d\u0629 \u0644\u0644\u0634\u0627\u0634\u0629 \u062f\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0623\u0642\u0648\u0644 \u0625\u064a\u0647\u061f"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    .line 94
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0631\u064a\u0643 \u0643\u0644 \u0627\u0644\u0623\u0648\u0627\u0645\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0638\u0647\u0631 \u0643\u0644 \u0627\u0644\u0623\u0648\u0627\u0645\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    .line 95
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0627\u0644\u0634\u0631\u062d \u0627\u0644\u062a\u0641\u0627\u0639\u0644\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0641\u062a\u062d \u0627\u0644\u0634\u0631\u062d"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    .line 96
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0637 \u0623\u0631\u0642\u0627\u0645 \u0639\u0644\u0649 \u0643\u0644 \u062d\u0627\u062c\u0629 \u0645\u0645\u0643\u0646 \u062a\u062f\u0648\u0633 \u0639\u0644\u064a\u0647\u0627"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0623\u0631\u0642\u0627\u0645"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    .line 97
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u064a\u0644 \u0627\u0644\u0623\u0631\u0642\u0627\u0645"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u062e\u0641\u064a \u0627\u0644\u0623\u0631\u0642\u0627\u0645"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    .line 98
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0637 \u0627\u0633\u0645 \u0645\u0642\u062a\u0631\u062d \u062c\u0646\u0628 \u0643\u0644 \u062d\u0627\u062c\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0638\u0647\u0631 \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    .line 99
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u064a\u0644 \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u062e\u0641\u064a \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    .line 100
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0635\u0641\u0644\u0643 \u0627\u0644\u062d\u0627\u062c\u0629 \u0627\u0644\u0644\u064a \u0639\u0644\u064a\u0647\u0627 \u0627\u0644\u0631\u0642\u0645 \u062f\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0625\u064a\u0647 \u0631\u0642\u0645 [\u0631\u0642\u0645]\u061f"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    .line 101
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0631\u064a\u0643 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0645\u062a\u0627\u062d\u0629 \u0644\u0644\u062d\u0627\u062c\u0629 \u062f\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0648\u0627\u0645\u0631 [\u0627\u0633\u0645/\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    .line 102
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0642\u0641 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639 \u0645\u0624\u0642\u062a\u064b\u0627"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0648\u0642\u0641 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    .line 103
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0642\u0641 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c (\u0648\u0644\u0644\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0643\u0627\u0645\u0644: \u0645\u0646 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0648\u0642\u0641 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    .line 104
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0645\u0641\u064a\u0634 \u0642\u0646\u0627\u0629 \u0644\u062c\u0648\u062c\u0644\u061b \u0627\u0644\u0628\u062f\u064a\u0644: \u0634\u0627\u0634\u0629 \u00ab\u0645\u0644\u0627\u062d\u0638\u0627\u062a\u0643\u00bb \u0645\u062d\u0644\u064a\u0629 \u0639\u0644\u0649 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->NEVER:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0628\u0639\u062a \u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    .line 105
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0641\u062a\u062d \u0634\u0627\u0634\u0629 \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    .line 106
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u063a\u0651\u0644 \u0623\u0648 \u064a\u0637\u0641\u064a \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0634\u063a\u0651\u0644/\u0627\u0637\u0641\u064a \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    .line 107
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u063a\u0651\u0644 \u0623\u0648 \u064a\u0637\u0641\u064a \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0634\u063a\u0651\u0644/\u0627\u0637\u0641\u064a \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    .line 108
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0639\u0644\u0651\u064a \u0623\u0648 \u064a\u0648\u0637\u0651\u064a \u0635\u0648\u062a \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0639\u0644\u0651\u064a/\u0648\u0637\u0651\u064a \u0627\u0644\u0635\u0648\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    .line 109
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0643\u062a\u0645 \u0623\u0648 \u064a\u0631\u062c\u0651\u0639 \u0627\u0644\u0635\u0648\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a / \u0634\u063a\u0651\u0644 \u0627\u0644\u0635\u0648\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x20

    aput-object v1, v0, v2

    .line 110
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0623\u0648\u0627\u0645\u0631 Gemini/\u0645\u0633\u0627\u0639\u062f \u062c\u0648\u062c\u0644 \u2014 \u062f\u064a \u0645\u064a\u0632\u0629 \u062c\u0648\u062c\u0644 \u0646\u0641\u0633\u0647\u0627\u060c \u0645\u0634 Voice Access\u061b \u0645\u0641\u064a\u0634 Gemini \u0639\u0646\u062f\u0646\u0627"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->NEVER:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u064a\u0627 \u062c\u0648\u062c\u0644\u2026"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x21

    aput-object v1, v0, v2

    .line 111
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062f\u0648\u0633 \u0639\u0644\u0649 \u0627\u0644\u062d\u0627\u062c\u0629 \u062f\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0636\u063a\u0637 [\u0627\u0633\u0645/\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x22

    aput-object v1, v0, v2

    .line 112
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0636\u063a\u0637\u0629 \u0645\u0637\u0648\u0644\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627 \u0639\u0644\u0649 [\u0627\u0633\u0645/\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x23

    aput-object v1, v0, v2

    .line 113
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0639\u0644\u0651\u0645 \u0635\u0646\u062f\u0648\u0642 \u0627\u062e\u062a\u064a\u0627\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0639\u0644\u0651\u0645 [\u0627\u0633\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x24

    aput-object v1, v0, v2

    .line 114
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u064a\u0644 \u0627\u0644\u0639\u0644\u0627\u0645\u0629 \u0645\u0646 \u0635\u0646\u062f\u0648\u0642 \u0627\u062e\u062a\u064a\u0627\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0634\u064a\u0644 \u0627\u0644\u0639\u0644\u0627\u0645\u0629 \u0645\u0646 [\u0627\u0633\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x25

    aput-object v1, v0, v2

    .line 115
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u063a\u0651\u0644 \u0645\u0641\u062a\u0627\u062d (\u0633\u0648\u064a\u062a\u0634)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0634\u063a\u0651\u0644 [\u0627\u0633\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x26

    aput-object v1, v0, v2

    .line 116
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0637\u0641\u064a \u0645\u0641\u062a\u0627\u062d"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0637\u0641\u064a [\u0627\u0633\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x27

    aput-object v1, v0, v2

    .line 117
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0633\u0651\u0639 \u0623\u0648 \u064a\u0635\u063a\u0651\u0631 \u0625\u0634\u0639\u0627\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0648\u0633\u0651\u0639 \u0627\u0644\u0625\u0634\u0639\u0627\u0631 / \u0635\u063a\u0651\u0631 \u0627\u0644\u0625\u0634\u0639\u0627\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x28

    aput-object v1, v0, v2

    .line 118
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d \u0625\u0634\u0639\u0627\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d [\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x29

    aput-object v1, v0, v2

    .line 119
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0632\u0648\u0651\u062f \u0623\u0648 \u064a\u0642\u0644\u0651\u0644 \u0642\u064a\u0645\u0629 \u0634\u0631\u064a\u0637 \u062a\u0645\u0631\u064a\u0631 (\u0633\u0644\u0627\u064a\u062f\u0631)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0632\u0648\u0651\u062f [\u0631\u0642\u0645] / \u0642\u0644\u0651\u0644 [\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    .line 120
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0628\u062d\u062b \u062c\u0648\u0647 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0644\u064a \u0627\u0646\u062a \u0641\u064a\u0647 \u2014 \u0627\u0644\u0643\u0644\u0645\u0629 \u0627\u0644\u0644\u064a \u0628\u062a\u062f\u0648\u0651\u0631 \u0639\u0644\u064a\u0647\u0627 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062f\u0648\u0651\u0631 \u0639\u0644\u0649 [\u062d\u0627\u062c\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    .line 121
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0631\u062f \u0639\u0644\u0649 \u0645\u0643\u0627\u0644\u0645\u0629 \u0648\u0627\u0631\u062f\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0631\u062f \u0639\u0644\u0649 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x2c

    aput-object v1, v0, v2

    .line 122
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062a\u0635\u0644 \u0628\u0631\u0642\u0645 \u062a\u0642\u0648\u0644\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u062a\u0635\u0644 \u0628\u0640 [\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x2d

    aput-object v1, v0, v2

    .line 123
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062a\u0635\u0644 \u0628\u062c\u0647\u0629 \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0627\u0633\u0645 \u2014 \u0627\u0644\u0627\u0633\u0645 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u062a\u0635\u0644 \u0628\u0640 [\u0627\u0633\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x2e

    aput-object v1, v0, v2

    .line 124
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0646\u0633\u062e \u0631\u0642\u0645 \u0638\u0627\u0647\u0631 \u0639\u0644\u0649 \u0627\u0644\u0634\u0627\u0634\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0646\u0633\u062e \u0631\u0642\u0645 \u0627\u0644\u062a\u0644\u064a\u0641\u0648\u0646"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x2f

    aput-object v1, v0, v2

    .line 125
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0638\u0647\u0631 \u0643\u0644\u0645\u0629 \u0627\u0644\u0633\u0631 \u0627\u0644\u0645\u062e\u0641\u064a\u0629 \u0639\u0634\u0627\u0646 \u062a\u0642\u0648\u0644\u0647\u0627 \u2014 \u062d\u062f \u062d\u0648\u0627\u0644\u064a\u0643 \u0645\u0645\u0643\u0646 \u064a\u0633\u0645\u0639\u0647\u0627"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0638\u0647\u0631 \u0643\u0644\u0645\u0629 \u0627\u0644\u0633\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x30

    aput-object v1, v0, v2

    .line 126
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0639\u0645\u0644 \u0625\u062c\u0631\u0627\u0621 \u0645\u062e\u0635\u0635 \u0644\u0644\u0646\u0638\u0627\u0645 (\u062d\u0633\u0628 \u0627\u0644\u062c\u0647\u0627\u0632)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0625\u062c\u0631\u0627\u0621 \u0645\u062e\u0635\u0635"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x31

    aput-object v1, v0, v2

    .line 128
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0631\u0651\u0631 \u0627\u0644\u0634\u0627\u0634\u0629 \u0641\u064a \u0627\u0644\u0627\u062a\u062c\u0627\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v4, "\u0627\u0644\u0625\u064a\u0645\u0627\u0621\u0627\u062a"

    const-string v5, "\u0645\u0631\u0651\u0631 \u0641\u0648\u0642/\u062a\u062d\u062a/\u064a\u0645\u064a\u0646/\u0634\u0645\u0627\u0644"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x32

    aput-object v1, v0, v2

    .line 129
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0631\u0651\u0631 \u0645\u0646\u0637\u0642\u0629 \u0645\u0639\u064a\u0646\u0629 (\u0644\u0648 \u0641\u064a\u0647 \u0623\u0643\u062a\u0631 \u0645\u0646 \u0645\u0646\u0637\u0642\u0629)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0645\u0631\u0651\u0631 \u0639\u0644\u0649 [\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x33

    aput-object v1, v0, v2

    .line 130
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0631\u0651\u0631 \u0644\u0622\u062e\u0631 \u0627\u0644\u0635\u0641\u062d\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0645\u0631\u0651\u0631 \u0644\u0644\u0622\u062e\u0631 \u0641\u0648\u0642/\u062a\u062d\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x34

    aput-object v1, v0, v2

    .line 131
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0645\u0633\u062d (Swipe)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0633\u062d\u0628 \u0644\u0642\u062f\u0627\u0645/\u0644\u0648\u0631\u0627"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x35

    aput-object v1, v0, v2

    .line 132
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0633\u062d\u0628 \u0645\u0646 \u062d\u0627\u0641\u0629 \u0627\u0644\u0634\u0627\u0634\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0633\u062d\u0628 \u0645\u0646 \u0627\u0644\u062d\u0627\u0641\u0629 [\u0627\u062a\u062c\u0627\u0647]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x36

    aput-object v1, v0, v2

    .line 134
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0642\u0633\u0651\u0645 \u0627\u0644\u0634\u0627\u0634\u0629 \u0645\u0631\u0628\u0639\u0627\u062a \u0645\u0631\u0642\u0651\u0645\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v4, "\u0627\u062e\u062a\u064a\u0627\u0631 \u0627\u0644\u0634\u0628\u0643\u0629"

    const-string v5, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0634\u0628\u0643\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x37

    aput-object v1, v0, v2

    .line 135
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0634\u064a\u0644 \u0627\u0644\u0634\u0628\u0643\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u062e\u0641\u064a \u0627\u0644\u0634\u0628\u0643\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x38

    aput-object v1, v0, v2

    .line 136
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0643\u0628\u0651\u0631 \u0623\u0648 \u064a\u0635\u063a\u0651\u0631 \u0639\u062f\u062f \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0645\u0631\u0628\u0639\u0627\u062a \u0623\u0643\u062a\u0631 / \u0645\u0631\u0628\u0639\u0627\u062a \u0623\u0642\u0644"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x39

    aput-object v1, v0, v2

    .line 137
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0635\u063a\u0651\u0631 \u0627\u0644\u0634\u0628\u0643\u0629 \u0623\u0648 \u064a\u062f\u0648\u0633 \u0639\u0644\u0649 \u0627\u0644\u0646\u0642\u0637\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0636\u063a\u0637 [\u0631\u0642\u0645] (\u062c\u0648\u0647 \u0627\u0644\u0634\u0628\u0643\u0629)"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x3a

    aput-object v1, v0, v2

    .line 138
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0633\u062d\u0628 \u0645\u0646 \u0645\u0631\u0628\u0639 \u0641\u064a \u0627\u062a\u062c\u0627\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0633\u062d\u0628 [\u0631\u0642\u0645] [\u0627\u062a\u062c\u0627\u0647]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x3b

    aput-object v1, v0, v2

    .line 139
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0633\u062d\u0628 \u0645\u0646 \u0645\u0631\u0643\u0632 \u0627\u0644\u0634\u0628\u0643\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0633\u062d\u0628 \u0645\u0646 \u0646\u0635 \u0627\u0644\u0634\u0628\u0643\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x3c

    aput-object v1, v0, v2

    .line 140
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0642\u0631\u0651\u0628/\u0628\u0639\u0651\u062f \u0628\u0625\u0635\u0628\u0639\u064a\u0646 \u062d\u0648\u0627\u0644\u064a\u0646 \u0645\u0631\u0628\u0639"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0642\u0631\u0651\u0628 / \u0628\u0639\u0651\u062f (\u062c\u0648\u0647 \u0627\u0644\u0634\u0628\u0643\u0629)"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x3d

    aput-object v1, v0, v2

    .line 141
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0642\u0631\u0651\u0628/\u0628\u0639\u0651\u062f \u0645\u0646 \u0645\u0631\u0643\u0632 \u0627\u0644\u0634\u0628\u0643\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0642\u0631\u0651\u0628 / \u0628\u0639\u0651\u062f \u0645\u0646 \u0646\u0635 \u0627\u0644\u0634\u0628\u0643\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x3e

    aput-object v1, v0, v2

    .line 142
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0636\u063a\u0637\u0629 \u0645\u0637\u0648\u0644\u0629 \u0639\u0644\u0649 \u0646\u0642\u0637\u0629 \u0641\u064a \u0627\u0644\u0634\u0628\u0643\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627 [\u0631\u0642\u0645] (\u062c\u0648\u0647 \u0627\u0644\u0634\u0628\u0643\u0629)"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x3f

    aput-object v1, v0, v2

    .line 143
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0628\u062f\u0623 \u0633\u062d\u0628 \u0645\u0646 \u0645\u0631\u0628\u0639"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0633\u062d\u0628 [\u0631\u0642\u0645]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x40

    aput-object v1, v0, v2

    .line 145
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062e\u062a\u0627\u0631 \u062e\u0627\u0646\u0629 \u0643\u062a\u0627\u0628\u0629 \u0648\u064a\u0628\u062f\u0623 \u0627\u0644\u0625\u0645\u0644\u0627\u0621 \u2014 \u0627\u0644\u0627\u062e\u062a\u064a\u0627\u0631 \u0645\u0631\u062d\u0644\u0629 \u0623\u0648\u0644\u0649\u060c \u0627\u0644\u0625\u0645\u0644\u0627\u0621 \u0646\u0641\u0633\u0647 \u0645\u0631\u062d\u0644\u0629 \u062a\u0627\u0646\u064a\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v4, "\u062a\u062d\u0631\u064a\u0631 \u0627\u0644\u0646\u0635"

    const-string v5, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0643\u062a\u0627\u0628\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x41

    aput-object v1, v0, v2

    .line 146
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0648\u0642\u0641 \u0648\u0636\u0639 \u0627\u0644\u0643\u062a\u0627\u0628\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0648\u0642\u0641 \u0627\u0644\u0643\u062a\u0627\u0628\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x42

    aput-object v1, v0, v2

    .line 147
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0643\u062a\u0628 \u0627\u0644\u062c\u0645\u0644\u0629 \u0627\u0644\u0644\u064a \u062a\u0642\u0648\u0644\u0647\u0627 \u2014 \u0627\u0644\u062c\u0645\u0644\u0629 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0643\u062a\u0628 [\u062c\u0645\u0644\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x43

    aput-object v1, v0, v2

    .line 148
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0625\u0645\u0644\u0627\u0621 \u062d\u0631 \u0639\u0646\u062f \u0627\u0644\u0645\u0624\u0634\u0631 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u062a\u0643\u0644\u0645 \u0639\u0634\u0627\u0646 \u062a\u0643\u062a\u0628"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x44

    aput-object v1, v0, v2

    .line 149
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0644\u063a\u064a \u0622\u062e\u0631 \u062a\u0639\u062f\u064a\u0644 / \u064a\u0631\u062c\u0651\u0639\u0647"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062a\u0631\u0627\u062c\u0639 / \u0625\u0639\u0627\u062f\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x45

    aput-object v1, v0, v2

    .line 150
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0636\u064a\u0641 \u0643\u0644\u0645\u0629 \u0642\u0628\u0644 \u0623\u0648 \u0628\u0639\u062f \u0643\u0644\u0645\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0636\u064a\u0641 [\u0643\u0644\u0645\u0629] \u0642\u0628\u0644/\u0628\u0639\u062f [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x46

    aput-object v1, v0, v2

    .line 151
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0636\u064a\u0641 \u0643\u0644\u0645\u0629 \u0628\u064a\u0646 \u0643\u0644\u0645\u062a\u064a\u0646 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0636\u064a\u0641 \u0628\u064a\u0646 [\u0643\u0644\u0645\u0629] \u0648[\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x47

    aput-object v1, v0, v2

    .line 152
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0648\u0651\u0644 \u0646\u0635 \u0644\u0625\u064a\u0645\u064a\u0644 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0646\u0633\u0651\u0642 \u0625\u064a\u0645\u064a\u0644"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x48

    aput-object v1, v0, v2

    .line 153
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0639\u0644\u0627\u0645\u0627\u062a \u062a\u0631\u0642\u064a\u0645 \u062b\u0627\u0628\u062a\u0629 \u2014 \u0641\u064a \u0648\u0636\u0639 \u0627\u0644\u0625\u0645\u0644\u0627\u0621 (\u0645\u0631\u062d\u0644\u0629 \u062a\u0627\u0646\u064a\u0629)"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0641\u0627\u0635\u0644\u0629 / \u0646\u0642\u0637\u062a\u064a\u0646 / \u0641\u0627\u0635\u0644\u0629 \u0645\u0646\u0642\u0648\u0637\u0629 / \u0646\u0642\u0637\u0629 / \u0639\u0644\u0627\u0645\u0629 \u062a\u0639\u062c\u0628 / \u0639\u0644\u0627\u0645\u0629 \u0627\u0633\u062a\u0641\u0647\u0627\u0645 / \u0639\u0644\u0627\u0645\u0629 \u062a\u0646\u0635\u064a\u0635 / \u0633\u0637\u0631 \u062c\u062f\u064a\u062f"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x49

    aput-object v1, v0, v2

    .line 154
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0633\u062a\u0628\u062f\u0644 \u0643\u0644\u0645\u0629 \u0628\u0643\u0644\u0645\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0628\u062f\u0651\u0644 [\u0643\u0644\u0645\u0629] \u0628\u0640 [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x4a

    aput-object v1, v0, v2

    .line 155
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0633\u062a\u0628\u062f\u0644 \u062c\u0645\u0644\u0629 \u0643\u0627\u0645\u0644\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0628\u062f\u0651\u0644 \u0643\u0644 \u0627\u0644\u0644\u064a \u0628\u064a\u0646 [\u0643\u0644\u0645\u0629] \u0648[\u0643\u0644\u0645\u0629] \u0628\u0640 [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x4b

    aput-object v1, v0, v2

    .line 156
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u062a\u063a\u064a\u064a\u0631 \u062d\u0627\u0644\u0629 \u0627\u0644\u062d\u0631\u0648\u0641 \u2014 \u0645\u0631\u062d\u0644\u0629 \u0623\u0648\u0644\u0649 \u0644\u0648 \u0627\u0644\u0643\u0644\u0645\u0629 \u0645\u062a\u062d\u062f\u062f\u0629 \u0628\u0631\u0642\u0645\u060c \u0645\u0631\u062d\u0644\u0629 \u062a\u0627\u0646\u064a\u0629 \u0644\u0648 \u0628\u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0643\u0628\u0651\u0631 \u0623\u0648\u0644 \u062d\u0631\u0641 / \u0643\u0628\u0651\u0631 \u0627\u0644\u0643\u0644\u0645\u0629 / \u0635\u063a\u0651\u0631 \u0627\u0644\u0643\u0644\u0645\u0629"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x4c

    aput-object v1, v0, v2

    .line 157
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d / \u064a\u0645\u0633\u062d \u0643\u0644 \u0627\u0644\u0646\u0635"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d / \u0627\u0645\u0633\u062d \u0627\u0644\u0643\u0644"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x4d

    aput-object v1, v0, v2

    .line 158
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d \u0643\u0644\u0645\u0629 \u0645\u0639\u064a\u0646\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x4e

    aput-object v1, v0, v2

    .line 159
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d \u0645\u0646 \u0627\u0644\u0645\u0624\u0634\u0631 \u0644\u0623\u0648\u0644/\u0622\u062e\u0631 \u0627\u0644\u0646\u0635"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d \u0644\u062d\u062f \u0627\u0644\u0623\u0648\u0644 / \u0644\u062d\u062f \u0627\u0644\u0622\u062e\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x4f

    aput-object v1, v0, v2

    .line 160
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d \u0627\u0644\u0646\u0635 \u0627\u0644\u0645\u062d\u062f\u062f"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d \u0627\u0644\u0645\u062d\u062f\u062f"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x50

    aput-object v1, v0, v2

    .line 161
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d \u0645\u0646 \u0643\u0644\u0645\u0629 \u0644\u0643\u0644\u0645\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d \u0645\u0646 [\u0643\u0644\u0645\u0629] \u0644\u0640 [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x51

    aput-object v1, v0, v2

    .line 162
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0645\u0633\u062d \u0639\u062f\u062f \u0643\u0644\u0645\u0627\u062a \u0642\u0628\u0644 \u0627\u0644\u0645\u0624\u0634\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0645\u0633\u062d [\u0639\u062f\u062f] \u0643\u0644\u0645\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x52

    aput-object v1, v0, v2

    .line 163
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0637 \u0627\u0644\u0645\u0624\u0634\u0631 \u0641\u064a \u0623\u0648\u0644/\u0622\u062e\u0631 \u0627\u0644\u0646\u0635"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0631\u0648\u062d \u0644\u0644\u0623\u0648\u0644 / \u0644\u0644\u0622\u062e\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x53

    aput-object v1, v0, v2

    .line 164
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0631\u0643 \u0627\u0644\u0645\u0624\u0634\u0631 \u0628\u0639\u062f/\u0642\u0628\u0644/\u0628\u064a\u0646 \u0643\u0644\u0645\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u0631\u0651\u0643 \u0628\u0639\u062f/\u0642\u0628\u0644/\u0628\u064a\u0646 [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x54

    aput-object v1, v0, v2

    .line 165
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0631\u0643 \u0627\u0644\u0645\u0624\u0634\u0631 \u0639\u062f\u062f \u062d\u0631\u0648\u0641 \u0623\u0648 \u0643\u0644\u0645\u0627\u062a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u064a\u0645\u064a\u0646/\u0634\u0645\u0627\u0644 [\u0639\u062f\u062f] \u062d\u0631\u0648\u0641/\u0643\u0644\u0645\u0627\u062a"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x55

    aput-object v1, v0, v2

    .line 166
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u062f\u062f \u0643\u0644 \u0627\u0644\u0646\u0635 / \u064a\u0644\u063a\u064a \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u062f\u062f \u0627\u0644\u0643\u0644 / \u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x56

    aput-object v1, v0, v2

    .line 167
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u062f\u062f \u0645\u0646 \u0627\u0644\u0645\u0624\u0634\u0631 \u0644\u0623\u0648\u0644/\u0622\u062e\u0631 \u0627\u0644\u0646\u0635"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u062f\u062f \u0644\u0644\u0623\u0648\u0644 / \u0644\u0644\u0622\u062e\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x57

    aput-object v1, v0, v2

    .line 168
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u062f\u062f \u0643\u0644\u0645\u0629 \u0645\u0639\u064a\u0646\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u062f\u062f [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x58

    aput-object v1, v0, v2

    .line 169
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u062f\u062f \u0645\u0646 \u0643\u0644\u0645\u0629 \u0644\u0643\u0644\u0645\u0629 \u2014 \u0646\u0635 \u062d\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u062f\u062f \u0645\u0646 [\u0643\u0644\u0645\u0629] \u0644\u0640 [\u0643\u0644\u0645\u0629]"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x59

    aput-object v1, v0, v2

    .line 170
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u062f\u062f \u0639\u062f\u062f \u062c\u0645\u0644 \u0623\u0648 \u0633\u0637\u0648\u0631"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u062f\u062f [\u0639\u062f\u062f] \u062c\u0645\u0644/\u0633\u0637\u0648\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x5a

    aput-object v1, v0, v2

    .line 171
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u0642\u0635 \u0648\u0646\u0633\u062e \u0648\u0644\u0635\u0642"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0642\u0635 / \u0627\u0646\u0633\u062e / \u0627\u0644\u0635\u0642"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x5b

    aput-object v1, v0, v2

    .line 172
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0638\u0647\u0631 \u0623\u0648 \u064a\u062e\u0641\u064a \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f / \u0627\u062e\u0641\u064a \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x5c

    aput-object v1, v0, v2

    .line 174
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0628\u062f\u0623 \u062a\u0643\u0628\u064a\u0631 \u0627\u0644\u0634\u0627\u0634\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v4, "\u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    const-string v5, "\u0627\u0628\u062f\u0623 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x5d

    aput-object v1, v0, v2

    .line 175
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u062a\u0643\u0628\u064a\u0631 \u0648\u062a\u0635\u063a\u064a\u0631 \u0628\u0645\u0633\u062a\u0648\u0649 \u0648\u0627\u062d\u062f"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0643\u0628\u0651\u0631 / \u0635\u063a\u0651\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x5e

    aput-object v1, v0, v2

    .line 176
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u062d\u0631\u0651\u0643 \u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0645\u0643\u0628\u0651\u0631\u0629"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u062d\u0631\u0651\u0643 \u0641\u0648\u0642/\u062a\u062d\u062a/\u064a\u0645\u064a\u0646/\u0634\u0645\u0627\u0644 (\u0648\u0627\u0646\u062a \u0645\u0643\u0628\u0651\u0631)"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x5f

    aput-object v1, v0, v2

    .line 177
    new-instance v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    const-string v2, "\u064a\u0631\u062c\u0639 \u0644\u0644\u0648\u0636\u0639 \u0627\u0644\u0637\u0628\u064a\u0639\u064a"

    sget-object v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v5, "\u0648\u0642\u0641 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;)V

    const/16 v2, 0x60

    aput-object v1, v0, v2

    .line 75
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity;->COMMANDS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method public static final synthetic access$getCOMMANDS$cp()Ljava/util/List;
    .locals 1

    .line 21
    sget-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity;->COMMANDS:Ljava/util/List;

    return-object v0
.end method

.method private final addCommandRow(Landroid/widget/LinearLayout;Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;)V
    .locals 5

    .line 41
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->getPhase()Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    move-result-object v0

    sget-object v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    .line 44
    const-string v0, "\u0645\u0634 \u0647\u064a\u062a\u0639\u0645\u0644"

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 43
    :cond_1
    const-string v0, "\u0627\u0644\u0645\u0631\u062d\u0644\u0629 \u0627\u0644\u062a\u0627\u0646\u064a\u0629"

    goto :goto_0

    .line 42
    :cond_2
    const-string v0, "\u0627\u0644\u0645\u0631\u062d\u0644\u0629 \u0627\u0644\u0623\u0648\u0644\u0649"

    .line 46
    :goto_0
    sget-object v2, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v2, p0}, Lcom/ousha/voiceaccess/ui/UiKit;->cardRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 47
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 48
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 50
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 51
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->getName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41980000    # 19.0f

    .line 52
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 53
    invoke-virtual {v3}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 54
    sget v1, Lcom/ousha/voiceaccess/R$color;->soutak_green:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    check-cast v3, Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 57
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->getDescription()Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " \u2014 "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41800000    # 16.0f

    .line 58
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 59
    sget p2, Lcom/ousha/voiceaccess/R$color;->ink_muted:I

    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    check-cast v1, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    check-cast v2, Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 25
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

    .line 26
    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/ousha/voiceaccess/ui/CommandsActivity;->setContentView(Landroid/view/View;)V

    .line 27
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0623\u0648\u0627\u0645\u0631 \u0627\u0644\u0648\u0635\u0648\u0644 \u0627\u0644\u0635\u0648\u062a\u064a"

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addTitle(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 28
    sget-object v1, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    const-string v2, "\u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u0623\u0648\u0627\u0645\u0631 \u0645\u0631\u062a\u0628\u0629 \u062d\u0633\u0628 \u0627\u0644\u0641\u0626\u0629 \u2014 \u0643\u0644 \u0623\u0645\u0631: \u0627\u0633\u0645\u0647 \u0648\u0648\u0635\u0641\u0647 \u0648\u062d\u0643\u0645\u0647."

    invoke-virtual {v1, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addBody(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 31
    sget-object v1, Lcom/ousha/voiceaccess/ui/CommandsActivity;->COMMANDS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, ""

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;

    .line 32
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->getCategory()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 33
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;->getCategory()Ljava/lang/String;

    move-result-object v2

    .line 34
    sget-object v4, Lcom/ousha/voiceaccess/ui/UiKit;->INSTANCE:Lcom/ousha/voiceaccess/ui/UiKit;

    invoke-virtual {v4, p1, v0, v2}, Lcom/ousha/voiceaccess/ui/UiKit;->addSection(Landroid/widget/LinearLayout;Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    .line 36
    :cond_0
    invoke-direct {p0, p1, v3}, Lcom/ousha/voiceaccess/ui/CommandsActivity;->addCommandRow(Landroid/widget/LinearLayout;Lcom/ousha/voiceaccess/ui/CommandsActivity$CommandItem;)V

    goto :goto_0

    :cond_1
    return-void
.end method
