.class public Lcom/ousha/voiceaccess/ui/TeachActionActivity;
.super Landroid/app/Activity;
.source "TeachActionActivity.java"


# static fields
.field private static final ACTIONS:[[Ljava/lang/String;


# instance fields
.field private final forms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private phraseField:Landroid/widget/EditText;

.field private recordButton:Landroid/widget/Button;

.field private recorder:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

.field private recording:Z

.field private selectedCode:Ljava/lang/String;

.field private selectedName:Ljava/lang/String;

.field private statusText:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$8vYeuRSE-M_N8Ct_sigxR0msjqY(Lcom/ousha/voiceaccess/ui/TeachActionActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->lambda$renderTeach$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ye62CO8FXK-ZjY4kEd0bmghBu3U(Lcom/ousha/voiceaccess/ui/TeachActionActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->lambda$renderTeach$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cdtQ-j4tzh4Qgh5H3nXGORFBrNE(Lcom/ousha/voiceaccess/ui/TeachActionActivity;[Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->lambda$renderList$1([Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ecVdFBZtiahd5i61nGdUVRdlFWo(Lcom/ousha/voiceaccess/ui/TeachActionActivity;ZLandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->lambda$renderTeach$4(ZLandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pF1uJRIV-hXdCiStfT1tvRqISRE(Lcom/ousha/voiceaccess/ui/TeachActionActivity;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->lambda$renderList$0(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetforms(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->forms:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrecordButton(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recordButton:Landroid/widget/Button;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstatusText(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 11

    .line 43
    const/16 v0, 0x59

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "\u062a\u0646\u0642\u0651\u0644"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "\u0627\u0631\u062c\u0639 \u0644\u0644\u062e\u0644\u0641"

    aput-object v6, v2, v5

    const/4 v7, 0x2

    aput-object v6, v2, v7

    const/4 v6, 0x3

    const-string v8, "ACTION:BACK"

    aput-object v8, v2, v6

    aput-object v2, v0, v3

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0634\u0627\u0634\u0629 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:HOME"

    aput-object v8, v2, v6

    aput-object v2, v0, v5

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0623\u062e\u064a\u0631\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:RECENTS"

    aput-object v8, v2, v6

    aput-object v2, v0, v7

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0633\u062a\u0627\u0631\u0629 \u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0644\u0625\u0634\u0639\u0627\u0631\u0627\u062a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:NOTIFICATIONS"

    aput-object v8, v2, v6

    aput-object v2, v0, v6

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:QUICK_SETTINGS"

    aput-object v8, v2, v6

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0642\u0641\u0644 \u0627\u0644\u0634\u0627\u0634\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:LOCK_SCREEN"

    aput-object v8, v2, v6

    const/4 v8, 0x5

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0642\u0627\u064a\u0645\u0629 \u0627\u0644\u0637\u0627\u0642\u0629"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0637\u0641\u064a \u0627\u0644\u062c\u0647\u0627\u0632"

    aput-object v8, v2, v7

    const-string v8, "ACTION:POWER_DIALOG"

    aput-object v8, v2, v6

    const/4 v8, 0x6

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0644\u0642\u0637\u0629 \u0634\u0627\u0634\u0629"

    aput-object v8, v2, v5

    const-string v8, "\u062e\u062f \u0644\u0642\u0637\u0629 \u0634\u0627\u0634\u0629"

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCREENSHOT"

    aput-object v8, v2, v6

    const/4 v8, 0x7

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062a\u0642\u0633\u064a\u0645 \u0627\u0644\u0634\u0627\u0634\u0629"

    aput-object v8, v2, v5

    const-string v8, "\u0642\u0633\u0651\u0645 \u0627\u0644\u0634\u0627\u0634\u0629"

    aput-object v8, v2, v7

    const-string v8, "ACTION:SPLIT_SCREEN"

    aput-object v8, v2, v6

    const/16 v8, 0x8

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062f\u0631\u062c \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_APP_DRAWER"

    aput-object v8, v2, v6

    const/16 v8, 0x9

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627"

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_CAMERA"

    aput-object v8, v2, v6

    const/16 v8, 0xa

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0641\u062a\u062d \u0627\u0644\u0646\u0648\u062a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_NOTES"

    aput-object v8, v2, v6

    const/16 v8, 0xb

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0645\u062a\u062c\u0631 \u062c\u0648\u062c\u0644 \u0628\u0644\u0627\u064a"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0641\u062a\u062d \u0645\u062a\u062c\u0631 \u062c\u0648\u062c\u0644 \u0628\u0644\u0627\u064a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_STORE"

    aput-object v8, v2, v6

    const/16 v8, 0xc

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_SETTINGS"

    aput-object v8, v2, v6

    const/16 v8, 0xd

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0634\u0631\u062d"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0641\u062a\u062d \u0627\u0644\u0634\u0631\u062d"

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_TUTORIAL"

    aput-object v8, v2, v6

    const/16 v8, 0xe

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0643\u0644 \u0627\u0644\u0623\u0648\u0627\u0645\u0631"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0638\u0647\u0631 \u0643\u0644 \u0627\u0644\u0623\u0648\u0627\u0645\u0631"

    aput-object v8, v2, v7

    const-string v8, "ACTION:OPEN_COMMANDS"

    aput-object v8, v2, v6

    const/16 v8, 0xf

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0648\u0642\u0641 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:STOP_LISTENING"

    aput-object v8, v2, v6

    const/16 v8, 0x10

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0643\u0631\u0631 \u0622\u062e\u0631 \u0623\u0645\u0631"

    aput-object v8, v2, v5

    const-string v8, "\u062a\u0627\u0646\u064a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:REPEAT_LAST"

    aput-object v8, v2, v6

    const/16 v8, 0x11

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v4, "\u0625\u0644\u063a\u0627\u0621"

    aput-object v4, v2, v5

    aput-object v4, v2, v7

    const-string v4, "ACTION:CANCEL"

    aput-object v4, v2, v6

    const/16 v4, 0x12

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u062a\u0645\u0631\u064a\u0631 \u0648\u0625\u064a\u0645\u0627\u0621\u0627\u062a"

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0637\u0644\u0639 \u0644\u0641\u0648\u0642"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCROLL_UP"

    aput-object v8, v2, v6

    const/16 v8, 0x13

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0646\u0632\u0644 \u0644\u062a\u062d\u062a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCROLL_DOWN"

    aput-object v8, v2, v6

    const/16 v8, 0x14

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0645\u0631\u0651\u0631 \u064a\u0645\u064a\u0646"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCROLL_RIGHT"

    aput-object v8, v2, v6

    const/16 v8, 0x15

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0645\u0631\u0651\u0631 \u0634\u0645\u0627\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCROLL_LEFT"

    aput-object v8, v2, v6

    const/16 v8, 0x16

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0644\u0623\u0648\u0644 \u0627\u0644\u0635\u0641\u062d\u0629"

    aput-object v8, v2, v5

    const-string v8, "\u0645\u0631\u0651\u0631 \u0644\u0644\u0622\u062e\u0631 \u0641\u0648\u0642"

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCROLL_END_UP"

    aput-object v8, v2, v6

    const/16 v8, 0x17

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0644\u0622\u062e\u0631 \u0627\u0644\u0635\u0641\u062d\u0629"

    aput-object v8, v2, v5

    const-string v8, "\u0645\u0631\u0651\u0631 \u0644\u0644\u0622\u062e\u0631 \u062a\u062d\u062a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:SCROLL_END_DOWN"

    aput-object v8, v2, v6

    const/16 v8, 0x18

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062e\u0634 \u0644\u0642\u062f\u0627\u0645"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SWIPE_FORWARD"

    aput-object v8, v2, v6

    const/16 v8, 0x19

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0631\u062c\u0639 \u0644\u0648\u0631\u0627"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SWIPE_BACK"

    aput-object v8, v2, v6

    const/16 v8, 0x1a

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0633\u062d\u0628 \u064a\u0645\u064a\u0646"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SWIPE_RIGHT"

    aput-object v8, v2, v6

    const/16 v8, 0x1b

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0633\u062d\u0628 \u0634\u0645\u0627\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SWIPE_LEFT"

    aput-object v8, v2, v6

    const/16 v8, 0x1c

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0633\u062d\u0628 \u0645\u0646 \u0627\u0644\u062d\u0627\u0641\u0629 \u0644\u0642\u062f\u0627\u0645"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SWIPE_EDGE_FORWARD"

    aput-object v8, v2, v6

    const/16 v8, 0x1d

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0633\u062d\u0628 \u0645\u0646 \u0627\u0644\u062d\u0627\u0641\u0629 \u0644\u0648\u0631\u0627"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SWIPE_EDGE_BACK"

    aput-object v8, v2, v6

    const/16 v8, 0x1e

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0642\u0631\u0651\u0628 \u0628\u0625\u0635\u0628\u0639\u064a\u0646"

    aput-object v8, v2, v5

    const-string v8, "\u0642\u0631\u0651\u0628"

    aput-object v8, v2, v7

    const-string v8, "ACTION:PINCH_IN"

    aput-object v8, v2, v6

    const/16 v8, 0x1f

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v4, "\u0628\u0639\u0651\u062f \u0628\u0625\u0635\u0628\u0639\u064a\u0646"

    aput-object v4, v2, v5

    const-string v4, "\u0628\u0639\u0651\u062f"

    aput-object v4, v2, v7

    const-string v4, "ACTION:PINCH_OUT"

    aput-object v4, v2, v6

    const/16 v4, 0x20

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u0623\u0631\u0642\u0627\u0645 \u0648\u0634\u0628\u0643\u0629 \u0648\u062a\u0643\u0628\u064a\u0631"

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0623\u0631\u0642\u0627\u0645"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SHOW_NUMBERS"

    aput-object v8, v2, v6

    const/16 v8, 0x21

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u062e\u0641\u064a \u0627\u0644\u0623\u0631\u0642\u0627\u0645"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:HIDE_NUMBERS"

    aput-object v8, v2, v6

    const/16 v8, 0x22

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0638\u0647\u0631 \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SHOW_LABELS"

    aput-object v8, v2, v6

    const/16 v8, 0x23

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u062e\u0641\u064a \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:HIDE_LABELS"

    aput-object v8, v2, v6

    const/16 v8, 0x24

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0634\u0628\u0643\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SHOW_GRID"

    aput-object v8, v2, v6

    const/16 v8, 0x25

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u062e\u0641\u064a \u0627\u0644\u0634\u0628\u0643\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:HIDE_GRID"

    aput-object v8, v2, v6

    const/16 v8, 0x26

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0645\u0631\u0628\u0639\u0627\u062a \u0623\u0643\u062a\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:GRID_MORE"

    aput-object v8, v2, v6

    const/16 v8, 0x27

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0645\u0631\u0628\u0639\u0627\u062a \u0623\u0642\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:GRID_FEWER"

    aput-object v8, v2, v6

    const/16 v8, 0x28

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0628\u062f\u0623 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_START"

    aput-object v8, v2, v6

    const/16 v8, 0x29

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0648\u0642\u0641 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_STOP"

    aput-object v8, v2, v6

    const/16 v8, 0x2a

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0643\u0628\u0651\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_IN"

    aput-object v8, v2, v6

    const/16 v8, 0x2b

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0635\u063a\u0651\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_OUT"

    aput-object v8, v2, v6

    const/16 v8, 0x2c

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062d\u0631\u0651\u0643 \u0627\u0644\u0645\u0643\u0628\u0651\u0631 \u0641\u0648\u0642"

    aput-object v8, v2, v5

    const-string v8, "\u062d\u0631\u0651\u0643 \u0641\u0648\u0642"

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_UP"

    aput-object v8, v2, v6

    const/16 v8, 0x2d

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062d\u0631\u0651\u0643 \u0627\u0644\u0645\u0643\u0628\u0651\u0631 \u062a\u062d\u062a"

    aput-object v8, v2, v5

    const-string v8, "\u062d\u0631\u0651\u0643 \u062a\u062d\u062a"

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_DOWN"

    aput-object v8, v2, v6

    const/16 v8, 0x2e

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062d\u0631\u0651\u0643 \u0627\u0644\u0645\u0643\u0628\u0651\u0631 \u064a\u0645\u064a\u0646"

    aput-object v8, v2, v5

    const-string v8, "\u062d\u0631\u0651\u0643 \u064a\u0645\u064a\u0646"

    aput-object v8, v2, v7

    const-string v8, "ACTION:MAGNIFY_RIGHT"

    aput-object v8, v2, v6

    const/16 v8, 0x2f

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v4, "\u062d\u0631\u0651\u0643 \u0627\u0644\u0645\u0643\u0628\u0651\u0631 \u0634\u0645\u0627\u0644"

    aput-object v4, v2, v5

    const-string v4, "\u062d\u0631\u0651\u0643 \u0634\u0645\u0627\u0644"

    aput-object v4, v2, v7

    const-string v4, "ACTION:MAGNIFY_LEFT"

    aput-object v4, v2, v6

    const/16 v4, 0x30

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u0643\u062a\u0627\u0628\u0629 \u0648\u062a\u062d\u0631\u064a\u0631"

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0643\u062a\u0627\u0628\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:START_DICTATION"

    aput-object v8, v2, v6

    const/16 v8, 0x31

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0648\u0642\u0641 \u0627\u0644\u0643\u062a\u0627\u0628\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:STOP_DICTATION"

    aput-object v8, v2, v6

    const/16 v8, 0x32

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062a\u0631\u0627\u062c\u0639"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:UNDO"

    aput-object v8, v2, v6

    const/16 v8, 0x33

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0625\u0639\u0627\u062f\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:REDO"

    aput-object v8, v2, v6

    const/16 v8, 0x34

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0645\u0633\u062d \u0627\u0644\u0643\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:DELETE_ALL"

    aput-object v8, v2, v6

    const/16 v8, 0x35

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0645\u0633\u062d \u0627\u0644\u0645\u062d\u062f\u062f"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:DELETE_SELECTION"

    aput-object v8, v2, v6

    const/16 v8, 0x36

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0645\u0633\u062d \u0643\u0644\u0645\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:DELETE_WORD"

    aput-object v8, v2, v6

    const/16 v8, 0x37

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062d\u062f\u062f \u0627\u0644\u0643\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SELECT_ALL"

    aput-object v8, v2, v6

    const/16 v8, 0x38

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:CLEAR_SELECTION"

    aput-object v8, v2, v6

    const/16 v8, 0x39

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062d\u062f\u062f \u0644\u0644\u0623\u0648\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SELECT_START"

    aput-object v8, v2, v6

    const/16 v8, 0x3a

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u062d\u062f\u062f \u0644\u0644\u0622\u062e\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SELECT_END"

    aput-object v8, v2, v6

    const/16 v8, 0x3b

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0631\u0648\u062d \u0644\u0644\u0623\u0648\u0644"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:CURSOR_START"

    aput-object v8, v2, v6

    const/16 v8, 0x3c

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0631\u0648\u062d \u0644\u0644\u0622\u062e\u0631"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:CURSOR_END"

    aput-object v8, v2, v6

    const/16 v8, 0x3d

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0642\u0635"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:CUT"

    aput-object v8, v2, v6

    const/16 v8, 0x3e

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0646\u0633\u062e"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:COPY"

    aput-object v8, v2, v6

    const/16 v8, 0x3f

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0635\u0642"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:PASTE"

    aput-object v8, v2, v6

    const/16 v8, 0x40

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:SHOW_KEYBOARD"

    aput-object v8, v2, v6

    const/16 v8, 0x41

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v4, "\u0627\u062e\u0641\u064a \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    aput-object v4, v2, v5

    aput-object v4, v2, v7

    const-string v4, "ACTION:HIDE_KEYBOARD"

    aput-object v4, v2, v6

    const/16 v4, 0x42

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u0641\u064a\u062f\u064a\u0648 \u0648\u0635\u0648\u062a"

    aput-object v4, v2, v3

    const-string v8, "\u0634\u063a\u0651\u0644 / \u0648\u0642\u0651\u0641 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v8, v2, v5

    const-string v8, "\u0634\u063a\u0651\u0644 \u0648\u0642\u0651\u0641"

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_PLAY_PAUSE"

    aput-object v8, v2, v6

    const/16 v8, 0x43

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0634\u063a\u0651\u0644 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_PLAY"

    aput-object v8, v2, v6

    const/16 v8, 0x44

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_PAUSE"

    aput-object v8, v2, v6

    const/16 v8, 0x45

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u062c\u0631\u0649 \u0644\u0642\u062f\u0627\u0645 (\u062a\u0642\u062f\u064a\u0645)"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u062c\u0631\u0649 \u0644\u0642\u062f\u0627\u0645"

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_FF"

    aput-object v8, v2, v6

    const/16 v8, 0x46

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0631\u062c\u0639 \u0634\u0648\u064a\u0647 \u0644\u0648\u0631\u0627 (\u062a\u0631\u062c\u064a\u0639)"

    aput-object v8, v2, v5

    const-string v8, "\u0627\u0631\u062c\u0639 \u0634\u0648\u064a\u0647 \u0644\u0648\u0631\u0627"

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_REW"

    aput-object v8, v2, v6

    const/16 v8, 0x47

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0644\u064a \u0628\u0639\u062f\u0647"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_NEXT"

    aput-object v8, v2, v6

    const/16 v8, 0x48

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0644\u0644\u064a \u0642\u0628\u0644\u0647"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:MEDIA_PREV"

    aput-object v8, v2, v6

    const/16 v8, 0x49

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0639\u0644\u0651\u064a \u0627\u0644\u0635\u0648\u062a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:VOLUME_UP"

    aput-object v8, v2, v6

    const/16 v8, 0x4a

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0648\u0637\u0651\u064a \u0627\u0644\u0635\u0648\u062a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:VOLUME_DOWN"

    aput-object v8, v2, v6

    const/16 v8, 0x4b

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v9, "ACTION:CALL_MUTE"

    aput-object v9, v2, v6

    const/16 v10, 0x4c

    aput-object v2, v0, v10

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v4, "\u0634\u063a\u0651\u0644 \u0627\u0644\u0635\u0648\u062a"

    aput-object v4, v2, v5

    aput-object v4, v2, v7

    const-string v4, "ACTION:UNMUTE"

    aput-object v4, v2, v6

    const/16 v4, 0x4d

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u0645\u0643\u0627\u0644\u0645\u0627\u062a"

    aput-object v4, v2, v3

    const-string v10, "\u0631\u062f \u0639\u0644\u0649 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629"

    aput-object v10, v2, v5

    aput-object v10, v2, v7

    const-string v10, "ACTION:CALL_ANSWER"

    aput-object v10, v2, v6

    const/16 v10, 0x4e

    aput-object v2, v0, v10

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v10, "\u0627\u0642\u0641\u0644\u0647\u0627 (\u0625\u0646\u0647\u0627\u0621/\u0631\u0641\u0636 \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629)"

    aput-object v10, v2, v5

    const-string v10, "\u0627\u0642\u0641\u0644\u0647\u0627"

    aput-object v10, v2, v7

    const-string v10, "ACTION:CALL_HANGUP"

    aput-object v10, v2, v6

    const/16 v10, 0x4f

    aput-object v2, v0, v10

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v4, "\u0627\u0643\u062a\u0645 \u0635\u0648\u062a \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0629"

    aput-object v4, v2, v5

    aput-object v8, v2, v7

    aput-object v9, v2, v6

    const/16 v4, 0x50

    aput-object v2, v0, v4

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u062c\u0647\u0627\u0632"

    aput-object v4, v2, v3

    const-string v8, "\u0634\u063a\u0651\u0644 \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:BLUETOOTH_ON"

    aput-object v8, v2, v6

    const/16 v8, 0x51

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0637\u0641\u064a \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:BLUETOOTH_OFF"

    aput-object v8, v2, v6

    const/16 v8, 0x52

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0634\u063a\u0651\u0644 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:WIFI_ON"

    aput-object v8, v2, v6

    const/16 v8, 0x53

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0627\u0637\u0641\u064a \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:WIFI_OFF"

    aput-object v8, v2, v6

    const/16 v8, 0x54

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0632\u0648\u0651\u062f \u0627\u0644\u0625\u0636\u0627\u0621\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:BRIGHT_UP"

    aput-object v8, v2, v6

    const/16 v8, 0x55

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0642\u0644\u0651\u0644 \u0627\u0644\u0625\u0636\u0627\u0621\u0629"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:BRIGHT_DOWN"

    aput-object v8, v2, v6

    const/16 v8, 0x56

    aput-object v2, v0, v8

    new-array v2, v1, [Ljava/lang/String;

    aput-object v4, v2, v3

    const-string v8, "\u0634\u063a\u0651\u0644 \u0627\u0644\u0643\u0634\u0627\u0641"

    aput-object v8, v2, v5

    aput-object v8, v2, v7

    const-string v8, "ACTION:FLASHLIGHT_ON"

    aput-object v8, v2, v6

    const/16 v8, 0x57

    aput-object v2, v0, v8

    new-array v1, v1, [Ljava/lang/String;

    aput-object v4, v1, v3

    const-string v2, "\u0627\u0637\u0641\u064a \u0627\u0644\u0643\u0634\u0627\u0641"

    aput-object v2, v1, v5

    aput-object v2, v1, v7

    const-string v2, "ACTION:FLASHLIGHT_OFF"

    aput-object v2, v1, v6

    const/16 v2, 0x58

    aput-object v1, v0, v2

    sput-object v0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->ACTIONS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->forms:Ljava/util/List;

    .line 142
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recording:Z

    return-void
.end method

.method private button(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 2

    .line 211
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 212
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 213
    const/high16 p2, 0x41900000    # 18.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    .line 214
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 218
    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->dp(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 219
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 197
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private synthetic lambda$renderList$0(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 254
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0627\u0642\u0641\u0644 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CLOSE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->renderTeach(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$renderList$1([Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 266
    const/4 p2, 0x1

    aget-object p2, p1, p2

    const/4 v0, 0x2

    aget-object v0, p1, v0

    const/4 v1, 0x3

    aget-object p1, p1, v1

    const/4 v1, 0x0

    invoke-direct {p0, p2, v0, p1, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->renderTeach(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$renderTeach$2(Landroid/view/View;)V
    .locals 0

    .line 287
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->onRecordTap()V

    return-void
.end method

.method private synthetic lambda$renderTeach$3(Landroid/view/View;)V
    .locals 0

    .line 288
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->onSave()V

    return-void
.end method

.method private synthetic lambda$renderTeach$4(ZLandroid/view/View;)V
    .locals 0

    .line 290
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->finish()V

    goto :goto_0

    .line 291
    :cond_0
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->renderList()V

    .line 292
    :goto_0
    return-void
.end method

.method public static offerClose(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 147
    if-nez p1, :cond_0

    :try_start_0
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 148
    :goto_0
    const-string v0, "\\s+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 149
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_3

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const-string v3, "\u0627\u0641\u062a\u062d"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 150
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 151
    nop

    :goto_1
    array-length v1, v0

    if-ge v2, v1, :cond_2

    .line 152
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/16 v1, 0x20

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 153
    :cond_1
    aget-object v1, v0, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 155
    :cond_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 157
    :cond_3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 158
    const-string v1, "closePackage"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    const-string p2, "closeName"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 161
    :catch_0
    move-exception p0

    :goto_2
    nop

    .line 162
    return-void
.end method

.method private onRecordTap()V
    .locals 4

    .line 296
    iget-boolean v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recording:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 297
    iput-boolean v1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recording:Z

    .line 298
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recordButton:Landroid/widget/Button;

    const-string v1, "\u0628\u062d\u0648\u0651\u0644\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 299
    sget-object v0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->INSTANCE:Lcom/ousha/voiceaccess/ui/VoiceTranscriber;

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recorder:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    new-instance v2, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;

    invoke-direct {v2, p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$1;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)V

    invoke-virtual {v0, v1, v2}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->stopAndTranscribe(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V

    .line 316
    return-void

    .line 318
    :cond_0
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 320
    new-array v2, v3, [Ljava/lang/String;

    aput-object v0, v2, v1

    const/16 v0, 0x1bc4

    invoke-virtual {p0, v2, v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 321
    const-string v0, "\u0627\u062f\u0651\u064a \u0635\u0644\u0627\u062d\u064a\u0629 \u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0627\u0644\u0623\u0648\u0644"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 322
    return-void

    .line 324
    :cond_1
    new-instance v0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    invoke-direct {v0, p0}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recorder:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    .line 325
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recorder:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->start(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 326
    iput-boolean v3, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recording:Z

    .line 327
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recordButton:Landroid/widget/Button;

    const-string v1, "\u0648\u0642\u0641 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 328
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0628\u0633\u062c\u0651\u0644\u2026 \u0642\u0648\u0644 \u0627\u0644\u062c\u0645\u0644\u0629 \u062f\u0644\u0648\u0642\u062a\u064a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 330
    :cond_2
    const-string v0, "\u0627\u0644\u0645\u064a\u0643\u0631\u0648\u0641\u0648\u0646 \u0645\u0634 \u0645\u062a\u0627\u062d"

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 332
    :goto_0
    return-void
.end method

.method private onSave()V
    .locals 5

    .line 335
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->phraseField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 337
    const-string v0, "\u0627\u0643\u062a\u0628 \u0627\u0644\u062c\u0645\u0644\u0629 \u0627\u0644\u0623\u0648\u0644"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 338
    return-void

    .line 340
    :cond_0
    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->forms:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 341
    const-string v0, "\u0633\u062c\u0651\u0644 \u0627\u0644\u062c\u0645\u0644\u0629 \u0628\u0635\u0648\u062a\u0643 \u0627\u0644\u0623\u0648\u0644"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 342
    return-void

    .line 344
    :cond_1
    new-instance v1, Lcom/ousha/voiceaccess/data/TaughtStore;

    invoke-direct {v1, p0}, Lcom/ousha/voiceaccess/data/TaughtStore;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->selectedCode:Ljava/lang/String;

    iget-object v4, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->forms:Ljava/util/List;

    .line 345
    invoke-static {v0, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->formsWithLabel(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 344
    invoke-virtual {v1, v0, v3, v4}, Lcom/ousha/voiceaccess/data/TaughtStore;->save(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)J

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u062a\u062d\u0641\u0638 \u00ab"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00bb \u2014 \u062c\u0631\u0651\u0628 \u062a\u0642\u0648\u0644\u0647\u0627 \u062f\u0644\u0648\u0642\u062a\u064a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 347
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 348
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->finish()V

    .line 349
    return-void
.end method

.method private renderList()V
    .locals 11

    .line 224
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->root()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 225
    const-string v1, "\u0639\u0644\u0651\u0645 \u0623\u0645\u0631"

    const/high16 v2, 0x41d00000    # 26.0f

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 226
    const-string v1, "\u0627\u062e\u062a\u0627\u0631 \u0627\u0644\u0623\u0645\u0631\u060c \u0648\u0628\u0639\u062f\u064a\u0646 \u0627\u0643\u062a\u0628 \u062c\u0645\u0644\u062a\u0643 \u0648\u0633\u062c\u0651\u0644\u0647\u0627 \u0628\u0635\u0648\u062a\u0643 4 \u0645\u0631\u0627\u062a \u0639\u0644\u0649 \u0627\u0644\u0623\u0642\u0644 \u0648\u0628\u0643\u0630\u0627 \u0635\u064a\u063a\u0629 \u2014 \u0648\u0644\u0648 \u0639\u0644\u0651\u0645\u062a \u0646\u0641\u0633 \u0627\u0644\u062c\u0645\u0644\u0629 \u062a\u0627\u0646\u064a \u0627\u0644\u0635\u064a\u063a \u0647\u062a\u062a\u0636\u0627\u0641 \u0639\u0644\u0649 \u0627\u0644\u0642\u062f\u064a\u0645\u0629. \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u0647\u064a\u0641\u0647\u0645\u0643 \u062d\u062a\u0649 \u0644\u0648 \u0646\u0637\u0642\u0643 \u0627\u062e\u062a\u0644\u0641 \u0634\u0648\u064a\u0629."

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v4, 0x0

    invoke-direct {p0, v0, v1, v2, v4}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 230
    const/high16 v1, 0x41a00000    # 20.0f

    :try_start_0
    new-instance v2, Lcom/ousha/voiceaccess/data/TaughtStore;

    invoke-direct {v2, p0}, Lcom/ousha/voiceaccess/data/TaughtStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/data/TaughtStore;->allRows()Ljava/util/List;

    move-result-object v2

    .line 231
    nop

    .line 232
    if-eqz v2, :cond_7

    .line 233
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 234
    invoke-virtual {v6}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 235
    if-eqz v7, :cond_0

    const-string v8, "ACTION:"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    const-string v8, "CLOSE:"

    .line 236
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    const-string v8, "NUMBER:"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    const-string v8, "WAKE_BATAL"

    .line 237
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_0

    .line 238
    :cond_1
    if-nez v5, :cond_2

    .line 239
    const-string v5, "\u0627\u0642\u0641\u0644 \u0628\u0631\u0646\u0627\u0645\u062c \u0639\u0644\u0651\u0645\u062a\u0647"

    invoke-direct {p0, v0, v5, v1, v3}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 240
    const/4 v5, 0x1

    .line 242
    :cond_2
    invoke-virtual {v6}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_3

    const-string v6, ""

    goto :goto_1

    :cond_3
    invoke-virtual {v6}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 243
    :goto_1
    const-string v8, "\\s+"

    invoke-virtual {v6, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 244
    array-length v9, v8

    if-le v9, v3, :cond_6

    aget-object v9, v8, v4

    const-string v10, "\u0627\u0641\u062a\u062d"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 245
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 246
    const/4 v9, 0x1

    :goto_2
    array-length v10, v8

    if-ge v9, v10, :cond_5

    .line 247
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_4

    const/16 v10, 0x20

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 248
    :cond_4
    aget-object v10, v8, v9

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 250
    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 252
    :cond_6
    nop

    .line 253
    nop

    .line 254
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0627\u0642\u0641\u0644 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda3;

    invoke-direct {v9, p0, v6, v7}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, v8, v9}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 257
    goto/16 :goto_0

    .line 259
    :catch_0
    move-exception v2

    :cond_7
    nop

    .line 260
    nop

    .line 261
    sget-object v2, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v5, v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v5, :cond_9

    aget-object v8, v2, v7

    .line 262
    aget-object v9, v8, v4

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_8

    .line 263
    aget-object v6, v8, v4

    .line 264
    invoke-direct {p0, v0, v6, v1, v3}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 266
    :cond_8
    aget-object v9, v8, v3

    new-instance v10, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda4;

    invoke-direct {v10, p0, v8}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;[Ljava/lang/String;)V

    invoke-direct {p0, v0, v9, v10}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 261
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 268
    :cond_9
    const-string v1, "\u0645\u0644\u062d\u0648\u0638\u0629: \u0633\u0631\u0639\u0629 \u0627\u0644\u0641\u064a\u062f\u064a\u0648 \u0646\u0641\u0633\u0647\u0627 \u0645\u0641\u064a\u0634 \u0644\u0647\u0627 \u0632\u0631\u0627\u0631 \u0646\u0638\u0627\u0645 \u2014 \u0627\u0644\u062a\u0642\u062f\u064a\u0645 \u0648\u0627\u0644\u062a\u0631\u062c\u064a\u0639 \u0648\u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u0648\u0627\u0644\u0625\u064a\u0642\u0627\u0641 \u0634\u063a\u0627\u0644\u064a\u0646."

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v0, v1, v2, v4}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 270
    return-void
.end method

.method private renderTeach(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 274
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->selectedName:Ljava/lang/String;

    .line 275
    iput-object p3, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->selectedCode:Ljava/lang/String;

    .line 276
    iget-object p3, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->forms:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->clear()V

    .line 277
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->root()Landroid/widget/LinearLayout;

    move-result-object p3

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0639\u0644\u0651\u0645: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41c00000    # 24.0f

    const/4 v1, 0x1

    invoke-direct {p0, p3, p1, v0, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 279
    const-string p1, "1. \u0627\u0643\u062a\u0628 \u0627\u0644\u062c\u0645\u0644\u0629 \u0627\u0644\u0644\u064a \u0647\u062a\u0642\u0648\u0644\u0647\u0627 (\u062a\u0642\u062f\u0631 \u062a\u0639\u062f\u0651\u0644\u0647\u0627):"

    const/high16 v0, 0x41800000    # 16.0f

    const/4 v1, 0x0

    invoke-direct {p0, p3, p1, v0, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 280
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->phraseField:Landroid/widget/EditText;

    .line 281
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->phraseField:Landroid/widget/EditText;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 282
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->phraseField:Landroid/widget/EditText;

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 283
    iget-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->phraseField:Landroid/widget/EditText;

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    const-string p1, "2. \u062f\u0648\u0633 \u00ab\u0633\u062c\u0651\u0644\u00bb \u0648\u0642\u0648\u0644 \u0627\u0644\u062c\u0645\u0644\u0629 \u0632\u064a \u0645\u0627 \u0628\u062a\u0642\u0648\u0644\u0647\u0627 \u0639\u0627\u062f\u064a. \u0633\u062c\u0651\u0644 4 \u0645\u0631\u0627\u062a \u0639\u0644\u0649 \u0627\u0644\u0623\u0642\u0644 \u0648\u0628\u0643\u0630\u0627 \u0635\u064a\u063a\u0629 \u2014 \u0643\u0644 \u062a\u0633\u062c\u064a\u0644\u0629 \u0647\u062a\u0638\u0647\u0631\u0644\u0643 \u0633\u0645\u0639\u0647\u0627 \u0625\u0632\u0627\u064a."

    invoke-direct {p0, p3, p1, v0, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    .line 286
    const-string p1, "\u0644\u0633\u0647 \u0645\u0641\u064a\u0634 \u062a\u0633\u062c\u064a\u0644"

    invoke-direct {p0, p3, p1, v0, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->statusText:Landroid/widget/TextView;

    .line 287
    new-instance p1, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)V

    const-string p2, "\u0633\u062c\u0651\u0644"

    invoke-direct {p0, p3, p2, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recordButton:Landroid/widget/Button;

    .line 288
    new-instance p1, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;)V

    const-string p2, "\u062d\u0641\u0638"

    invoke-direct {p0, p3, p2, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 289
    if-eqz p4, :cond_0

    const-string p1, "\u0645\u0634 \u062f\u0644\u0648\u0642\u062a\u064a"

    goto :goto_0

    :cond_0
    const-string p1, "\u0631\u062c\u0648\u0639 \u0644\u0644\u0642\u0627\u064a\u0645\u0629"

    :goto_0
    new-instance p2, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p4}, Lcom/ousha/voiceaccess/ui/TeachActionActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ousha/voiceaccess/ui/TeachActionActivity;Z)V

    invoke-direct {p0, p3, p1, p2}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 293
    return-void
.end method

.method private root()Landroid/widget/LinearLayout;
    .locals 3

    .line 185
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 186
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 187
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 188
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 189
    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->dp(I)I

    move-result v2

    .line 190
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 191
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 192
    invoke-virtual {p0, v0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->setContentView(Landroid/view/View;)V

    .line 193
    return-object v1
.end method

.method private text(Landroid/widget/LinearLayout;Ljava/lang/String;FZ)Landroid/widget/TextView;
    .locals 1

    .line 201
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 204
    if-eqz p4, :cond_0

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 205
    :cond_0
    const p2, 0x800003

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 206
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 166
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 169
    const-string p1, "android.permission.ANSWER_PHONE_CALLS"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 171
    new-array v0, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const/16 p1, 0x1bc3

    invoke-virtual {p0, v0, p1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 174
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "closePackage"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 175
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "closeName"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 176
    if-eqz p1, :cond_1

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0627\u0642\u0641\u0644 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CLOSE:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, v0, p1, v1}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->renderTeach(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 180
    :cond_1
    invoke-direct {p0}, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->renderList()V

    .line 182
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 353
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 354
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recorder:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionActivity;->recorder:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    invoke-virtual {v0}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->release()V

    .line 355
    :cond_0
    return-void
.end method
