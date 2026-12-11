.class public final synthetic Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;
.super Ljava/lang/Object;
.source "ActionDispatcher.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/service/ActionDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/ousha/voiceaccess/service/Direction;->values()[Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->BACK:Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/service/Direction;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    sput-object v0, Lcom/ousha/voiceaccess/service/ActionDispatcher$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
