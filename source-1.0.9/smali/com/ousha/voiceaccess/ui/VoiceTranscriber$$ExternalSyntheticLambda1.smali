.class public final synthetic Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;->f$0:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;->f$1:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;->f$0:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    iget-object p0, p0, Lcom/ousha/voiceaccess/ui/VoiceTranscriber$$ExternalSyntheticLambda1;->f$1:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, p0}, Lcom/ousha/voiceaccess/ui/VoiceTranscriber;->$r8$lambda$hS0QQokSX925i0MVGLMiwci5VcU(Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
