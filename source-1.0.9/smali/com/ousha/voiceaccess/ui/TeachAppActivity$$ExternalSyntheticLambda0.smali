.class public final synthetic Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

.field public final synthetic f$1:Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;->f$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    iput-object p2, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;->f$1:Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;->f$0:Lcom/ousha/voiceaccess/ui/TeachAppActivity;

    iget-object v1, p0, Lcom/ousha/voiceaccess/ui/TeachAppActivity$$ExternalSyntheticLambda0;->f$1:Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-static/range {v0 .. v6}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->$r8$lambda$_JZWEFVb7V5flDBWTwrKQkOQVXg(Lcom/ousha/voiceaccess/ui/TeachAppActivity;Lcom/ousha/voiceaccess/ui/TeachAppActivity$AppAdapter;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
