.class final Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SetupWizardActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ousha/voiceaccess/ui/SetupWizardActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        "Lkotlin/jvm/functions/Function1<",
        "-",
        "Ljava/lang/String;",
        "+",
        "Lkotlin/Unit;",
        ">;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0014\u0010\u0004\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0006\u0012\u0004\u0012\u00020\u00010\u0005H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "rec",
        "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
        "cb",
        "Lkotlin/Function1;",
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


# static fields
.field public static final INSTANCE:Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;-><init>()V

    sput-object v0, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;->INSTANCE:Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 66
    check-cast p1, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    check-cast p2, Lkotlin/jvm/functions/Function1;

    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/ui/SetupWizardActivity$enrollment$1;->invoke(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string p0, "rec"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cb"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    sget-object p0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->INSTANCE:Lcom/ousha/voiceaccess/ui/VoiceTranscriber;

    invoke-virtual {p0, p1, p2}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->stopAndTranscribe(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
