.class public final Lcom/ousha/voiceaccess/ui/TeachActionLauncher;
.super Ljava/lang/Object;
.source "TeachActionLauncher.java"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/ousha/voiceaccess/ui/TeachActionLauncher;->context:Landroid/content/Context;

    .line 14
    return-void
.end method


# virtual methods
.method public invoke()Ljava/lang/Object;
    .locals 4

    .line 18
    iget-object v0, p0, Lcom/ousha/voiceaccess/ui/TeachActionLauncher;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/ousha/voiceaccess/ui/TeachActionLauncher;->context:Landroid/content/Context;

    const-class v3, Lcom/ousha/voiceaccess/ui/TeachActionActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 19
    const/4 v0, 0x0

    return-object v0
.end method
