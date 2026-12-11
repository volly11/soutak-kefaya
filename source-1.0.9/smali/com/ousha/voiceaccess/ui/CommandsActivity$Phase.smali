.class public final enum Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;
.super Ljava/lang/Enum;
.source "CommandsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ousha/voiceaccess/ui/CommandsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Phase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;",
        "",
        "(Ljava/lang/String;I)V",
        "FIRST",
        "SECOND",
        "NEVER",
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

.field private static final synthetic $VALUES:[Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

.field public static final enum FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

.field public static final enum NEVER:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

.field public static final enum SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;


# direct methods
.method private static final synthetic $values()[Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;
    .locals 3

    sget-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    sget-object v1, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    sget-object v2, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->NEVER:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    filled-new-array {v0, v1, v2}, [Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 64
    new-instance v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v1, "FIRST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->FIRST:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    new-instance v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v1, "SECOND"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->SECOND:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    new-instance v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    const-string v1, "NEVER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->NEVER:Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    invoke-static {}, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->$values()[Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->$VALUES:[Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 64
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;
    .locals 1

    const-class v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    return-object p0
.end method

.method public static values()[Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;
    .locals 1

    sget-object v0, Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;->$VALUES:[Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ousha/voiceaccess/ui/CommandsActivity$Phase;

    return-object v0
.end method
