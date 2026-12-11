.class public final synthetic Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/media/AudioRecord;

.field public final synthetic f$1:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/media/AudioRecord;Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;->f$0:Landroid/media/AudioRecord;

    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;->f$1:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    iput p3, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;->f$0:Landroid/media/AudioRecord;

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;->f$1:Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;

    iget p0, p0, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder$$ExternalSyntheticLambda0;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;->$r8$lambda$k2RcIuWdHrD12RW-UsU9Y5qzHrQ(Landroid/media/AudioRecord;Lcom/ousha/voiceaccess/ui/VoiceSampleRecorder;I)V

    return-void
.end method
