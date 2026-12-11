.class public final enum Lcom/ousha/voiceaccess/service/Direction;
.super Ljava/lang/Enum;
.source "SoutakService.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ousha/voiceaccess/service/Direction;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0008\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/service/Direction;",
        "",
        "(Ljava/lang/String;I)V",
        "UP",
        "DOWN",
        "LEFT",
        "RIGHT",
        "FORWARD",
        "BACK",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/ousha/voiceaccess/service/Direction;

.field public static final enum BACK:Lcom/ousha/voiceaccess/service/Direction;

.field public static final enum DOWN:Lcom/ousha/voiceaccess/service/Direction;

.field public static final enum FORWARD:Lcom/ousha/voiceaccess/service/Direction;

.field public static final enum LEFT:Lcom/ousha/voiceaccess/service/Direction;

.field public static final enum RIGHT:Lcom/ousha/voiceaccess/service/Direction;

.field public static final enum UP:Lcom/ousha/voiceaccess/service/Direction;


# direct methods
.method private static final synthetic $values()[Lcom/ousha/voiceaccess/service/Direction;
    .locals 6

    sget-object v0, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    sget-object v1, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    sget-object v2, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    sget-object v3, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    sget-object v4, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    sget-object v5, Lcom/ousha/voiceaccess/service/Direction;->BACK:Lcom/ousha/voiceaccess/service/Direction;

    filled-new-array/range {v0 .. v5}, [Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 47
    new-instance v0, Lcom/ousha/voiceaccess/service/Direction;

    const-string v1, "UP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->UP:Lcom/ousha/voiceaccess/service/Direction;

    new-instance v0, Lcom/ousha/voiceaccess/service/Direction;

    const-string v1, "DOWN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->DOWN:Lcom/ousha/voiceaccess/service/Direction;

    new-instance v0, Lcom/ousha/voiceaccess/service/Direction;

    const-string v1, "LEFT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->LEFT:Lcom/ousha/voiceaccess/service/Direction;

    new-instance v0, Lcom/ousha/voiceaccess/service/Direction;

    const-string v1, "RIGHT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->RIGHT:Lcom/ousha/voiceaccess/service/Direction;

    new-instance v0, Lcom/ousha/voiceaccess/service/Direction;

    const-string v1, "FORWARD"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->FORWARD:Lcom/ousha/voiceaccess/service/Direction;

    new-instance v0, Lcom/ousha/voiceaccess/service/Direction;

    const-string v1, "BACK"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/service/Direction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->BACK:Lcom/ousha/voiceaccess/service/Direction;

    invoke-static {}, Lcom/ousha/voiceaccess/service/Direction;->$values()[Lcom/ousha/voiceaccess/service/Direction;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->$VALUES:[Lcom/ousha/voiceaccess/service/Direction;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/service/Direction;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/ousha/voiceaccess/service/Direction;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ousha/voiceaccess/service/Direction;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ousha/voiceaccess/service/Direction;
    .locals 1

    const-class v0, Lcom/ousha/voiceaccess/service/Direction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ousha/voiceaccess/service/Direction;

    return-object p0
.end method

.method public static values()[Lcom/ousha/voiceaccess/service/Direction;
    .locals 1

    sget-object v0, Lcom/ousha/voiceaccess/service/Direction;->$VALUES:[Lcom/ousha/voiceaccess/service/Direction;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ousha/voiceaccess/service/Direction;

    return-object v0
.end method
