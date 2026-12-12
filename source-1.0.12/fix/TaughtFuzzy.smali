.class public final Lcom/ousha/voiceaccess/fix/TaughtFuzzy;
.super Ljava/lang/Object;
.source "TaughtFuzzy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;,
        Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;
    }
.end annotation


# static fields
.field private static final CLOSE_PREFIXES:[Ljava/lang/String;

.field private static inputsCache109:Ljava/util/List;

.field private static final ECHO_PREFIXES:[Ljava/lang/String;

.field public static final NEAR_MISS_LOW:D = 0.5

.field public static final NUMBER_THRESHOLD:D = 0.85

.field private static final OPEN_PREFIXES:[Ljava/lang/String;

.field private static final PHRASES:[[Ljava/lang/String;

.field public static final PHRASE_THRESHOLD:D = 0.78

.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field public static final TAUGHT_THRESHOLD:D = 0.62

.field private static final VARIANT_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final WAKE_PREFIXES:[Ljava/lang/String;

.field public static final WAKE_THRESHOLD:D = 0.75

.field public static volatile lastKind:Ljava/lang/String;

.field public static volatile lastScore:D

.field public static volatile lastTail:D

.field public static volatile lastUnderstood:Ljava/lang/String;

.field public static volatile lastUnderstoodAtMs:J

.field public static volatile lastWindowEnd:I

.field private static volatile nearMissAtMs:J

.field private static volatile nearMissTitle:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 23

    .line 45
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "\u0627\u0641\u062a\u062d"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\u0621\u0641\u062a\u062d"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "\u0646\u0641\u062a\u062d"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "\u0641\u062a\u062d"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sput-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->OPEN_PREFIXES:[Ljava/lang/String;

    .line 46
    const/16 v1, 0x9

    new-array v2, v1, [Ljava/lang/String;

    const-string v7, "\u0627\u0642\u0641\u0644"

    aput-object v7, v2, v3

    const-string v8, "\u0621\u0642\u0641\u0644"

    aput-object v8, v2, v4

    const-string v8, "\u0646\u0642\u0641\u0644"

    aput-object v8, v2, v5

    const-string v8, "\u0642\u0641\u0644"

    aput-object v8, v2, v6

    const-string v8, "\u0627\u063a\u0644\u0642"

    aput-object v8, v2, v0

    const-string v9, "\u0621\u063a\u0644\u0642"

    const/4 v10, 0x5

    aput-object v9, v2, v10

    const-string v9, "\u063a\u0644\u0642"

    const/4 v11, 0x6

    aput-object v9, v2, v11

    const-string v9, "\u062a\u063a\u0644\u0642"

    const/4 v12, 0x7

    aput-object v9, v2, v12

    const-string v9, "\u0627\u0643\u0641\u0644"

    const/16 v13, 0x8

    aput-object v9, v2, v13

    sput-object v2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->CLOSE_PREFIXES:[Ljava/lang/String;

    .line 48
    new-array v2, v12, [Ljava/lang/String;

    const-string v9, "\u064a\u0627\u0628\u0637\u0644"

    aput-object v9, v2, v3

    const-string v9, "\u064a\u0627\u0628\u0637\u0631"

    aput-object v9, v2, v4

    const-string v9, "\u064a\u0627\u0628\u0637\u0646"

    aput-object v9, v2, v5

    const-string v9, "\u064a\u0627\u0628\u062a"

    aput-object v9, v2, v6

    const-string v9, "\u064a\u0627\u0628\u0637"

    aput-object v9, v2, v0

    const-string v9, "\u064a\u0627\u0631\u0627\u062f\u0627\u0631"

    aput-object v9, v2, v10

    const-string v9, "\u064a\u0645\u064a\u0648\u0633"

    aput-object v9, v2, v11

    sput-object v2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->WAKE_PREFIXES:[Ljava/lang/String;

    .line 51
    const/16 v2, 0x19

    new-array v9, v2, [Ljava/lang/String;

    const-string v14, "\u064a\u062c\u0627\u0647\u0632"

    aput-object v14, v9, v3

    const-string v14, "\u062c\u0627\u0647\u0632"

    aput-object v14, v9, v4

    const-string v14, "\u062c\u0627\u062a\u0632"

    aput-object v14, v9, v5

    const-string v14, "\u064a\u0627\u062c\u0627\u0647\u0632"

    aput-object v14, v9, v6

    const-string v14, "\u0634\u0627\u0647\u0632"

    aput-object v14, v9, v0

    const-string v14, "\u062a\u062c\u0627\u0647\u0632"

    aput-object v14, v9, v10

    const-string v14, "\u062a\u0634\u0627\u0647\u0632"

    aput-object v14, v9, v11

    const-string v14, "\u064a\u0627\u0634\u0627\u0647\u0632"

    aput-object v14, v9, v12

    const-string v14, "\u062c\u0627\u0647\u0633"

    aput-object v14, v9, v13

    const-string v14, "\u0621\u064a\u0628\u062a\u062a\u0627\u0646"

    aput-object v14, v9, v1

    const-string v14, "\u064a\u0628\u062a\u062a\u0627\u0646"

    const/16 v15, 0xa

    aput-object v14, v9, v15

    const-string v14, "\u0639\u064a\u062f\u062a\u0627\u0646\u064a"

    const/16 v16, 0xb

    aput-object v14, v9, v16

    const-string v14, "\u0639\u064a\u062f\u062a\u0627\u0646"

    const/16 v17, 0xc

    aput-object v14, v9, v17

    const-string v14, "\u064a\u0639\u062f\u062a\u0627\u0646\u064a"

    const/16 v18, 0xd

    aput-object v14, v9, v18

    const-string v14, "\u062a\u0621\u062a\u0627\u0646\u064a"

    const/16 v19, 0xe

    aput-object v14, v9, v19

    const-string v14, "\u0621\u062a\u0627\u0646\u064a"

    const/16 v20, 0xf

    aput-object v14, v9, v20

    const/16 v14, 0x10

    const-string v21, "\u0621\u064a\u0628\u062a\u0627\u0646\u064a"

    aput-object v21, v9, v14

    const/16 v14, 0x11

    const-string v21, "\u064a\u0628\u062a\u0627\u0646\u064a"

    aput-object v21, v9, v14

    const/16 v14, 0x12

    const-string v21, "\u0628\u062a\u0627\u0646\u064a"

    aput-object v21, v9, v14

    const/16 v14, 0x13

    const-string v21, "\u0621\u064a\u062f\u062a\u0627\u0646\u064a"

    aput-object v21, v9, v14

    const/16 v14, 0x14

    const-string v21, "\u064a\u062f\u062a\u0627\u0646\u064a"

    aput-object v21, v9, v14

    const/16 v14, 0x15

    const-string v21, "\u0639\u064a\u062f\u062a\u0627\u062a\u064a"

    aput-object v21, v9, v14

    const/16 v14, 0x16

    const-string v21, "\u0645\u0627\u0641\u0647\u0645\u062a\u0634"

    aput-object v21, v9, v14

    const/16 v14, 0x17

    const-string v21, "\u062d\u0645\u0627\u0641\u062d\u0645\u062a\u0634"

    aput-object v21, v9, v14

    const/16 v14, 0x18

    const-string v21, "\u0645\u0627\u0641\u062d\u0645\u062a\u0634"

    aput-object v21, v9, v14

    sput-object v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->ECHO_PREFIXES:[Ljava/lang/String;

    .line 63
    const-string v9, "none"

    sput-object v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 64
    const-wide/16 v21, 0x0

    sput-wide v21, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 65
    sput-wide v21, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 66
    sput v3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastWindowEnd:I

    .line 67
    const-string v9, ""

    sput-object v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstood:Ljava/lang/String;

    .line 68
    const-wide/16 v21, 0x0

    sput-wide v21, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstoodAtMs:J

    .line 70
    const/4 v9, 0x0

    sput-object v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissTitle:Ljava/lang/String;

    .line 74
    new-instance v9, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v9}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->VARIANT_CACHE:Ljava/util/Map;

    .line 105
    sput-wide v21, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissAtMs:J

    .line 294
    const/16 v9, 0x59

    new-array v9, v9, [[Ljava/lang/String;

    new-array v14, v5, [Ljava/lang/String;

    aput-object v7, v14, v3

    const-string v7, "CLOSE_FOREGROUND"

    aput-object v7, v14, v4

    aput-object v14, v9, v3

    new-array v7, v5, [Ljava/lang/String;

    const-string v14, "\u0627\u0631\u062c\u0639 \u0644\u0644\u062e\u0644\u0641"

    aput-object v14, v7, v3

    const-string v14, "ACTION:BACK"

    aput-object v14, v7, v4

    aput-object v7, v9, v4

    new-array v7, v5, [Ljava/lang/String;

    const-string v21, "\u0627\u0631\u062c\u0639"

    aput-object v21, v7, v3

    aput-object v14, v7, v4

    aput-object v7, v9, v5

    new-array v7, v5, [Ljava/lang/String;

    const-string v21, "\u0627\u0631\u062c\u0639 \u0644\u0644\u062e\u0645\u0633"

    aput-object v21, v7, v3

    aput-object v14, v7, v4

    aput-object v7, v9, v6

    new-array v6, v5, [Ljava/lang/String;

    const-string v7, "\u0627\u0631\u062c\u0639 \u0644\u0644\u062e\u0645\u0641"

    aput-object v7, v6, v3

    aput-object v14, v6, v4

    aput-object v6, v9, v0

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0631\u062c\u0639 \u062e\u0645\u0633"

    aput-object v6, v0, v3

    aput-object v14, v0, v4

    aput-object v0, v9, v10

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0627\u0631\u062c\u0639 \u062e\u0645\u0633"

    aput-object v6, v0, v3

    aput-object v14, v0, v4

    aput-object v0, v9, v11

    new-array v0, v5, [Ljava/lang/String;

    aput-object v8, v0, v3

    const-string v6, "CLOSE_FOREGROUND"

    aput-object v6, v0, v4

    aput-object v0, v9, v12

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0647"

    aput-object v6, v0, v3

    const-string v6, "ACTION:HOME"

    aput-object v6, v0, v4

    aput-object v0, v9, v13

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0627\u0644\u0634\u0627\u0634\u0647 \u0627\u0644\u0631\u0626\u064a\u0633\u064a\u0647"

    aput-object v6, v0, v3

    const-string v6, "ACTION:HOME"

    aput-object v6, v0, v4

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u0627\u0634\u0639\u0627\u0631\u0627\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:NOTIFICATIONS"

    aput-object v1, v0, v4

    aput-object v0, v9, v15

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u0627\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:QUICK_SETTINGS"

    aput-object v1, v0, v4

    aput-object v0, v9, v16

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0627\u062e\u064a\u0631\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:RECENTS"

    aput-object v1, v0, v4

    aput-object v0, v9, v17

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0627\u0644\u0644\u064a \u0642\u0628\u0644\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:RECENTS"

    aput-object v1, v0, v4

    aput-object v0, v9, v18

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0642\u0641\u0644 \u0627\u0644\u0634\u0627\u0634\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:LOCK_SCREEN"

    aput-object v1, v0, v4

    aput-object v0, v9, v19

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0637\u0641\u064a \u0627\u0644\u062c\u0647\u0627\u0632"

    aput-object v1, v0, v3

    const-string v1, "ACTION:POWER_DIALOG"

    aput-object v1, v0, v4

    aput-object v0, v9, v20

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u062e\u062f \u0644\u0642\u0637\u0647 \u0634\u0627\u0634\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCREENSHOT"

    aput-object v1, v0, v4

    const/16 v1, 0x10

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:OPEN_APP_DRAWER"

    aput-object v1, v0, v4

    const/16 v1, 0x11

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0641\u062a\u062d \u0627\u0644\u0634\u0631\u062d"

    aput-object v1, v0, v3

    const-string v1, "ACTION:OPEN_TUTORIAL"

    aput-object v1, v0, v4

    const/16 v1, 0x12

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v1, v0, v3

    const-string v1, "ACTION:OPEN_SETTINGS"

    aput-object v1, v0, v4

    const/16 v1, 0x13

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0638\u0647\u0631 \u0643\u0644 \u0627\u0644\u0627\u0648\u0627\u0645\u0631"

    aput-object v1, v0, v3

    const-string v1, "ACTION:OPEN_COMMANDS"

    aput-object v1, v0, v4

    const/16 v1, 0x14

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0642\u0648\u0644 \u0627\u064a\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:OPEN_COMMANDS"

    aput-object v1, v0, v4

    const/16 v1, 0x15

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0648\u0642\u0641 \u0627\u0644\u0627\u0633\u062a\u0645\u0627\u0639"

    aput-object v1, v0, v3

    const-string v1, "ACTION:STOP_LISTENING"

    aput-object v1, v0, v4

    const/16 v1, 0x16

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u062a\u0627\u0646\u064a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:REPEAT_LAST"

    aput-object v1, v0, v4

    const/16 v1, 0x17

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u063a\u0627\u0621"

    aput-object v1, v0, v3

    const-string v1, "ACTION:CANCEL"

    aput-object v1, v0, v4

    const/16 v1, 0x18

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0631 \u0641\u0648\u0642"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCROLL_UP"

    aput-object v1, v0, v4

    aput-object v0, v9, v2

    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "\u0627\u0637\u0644\u0639 \u0644\u0641\u0648\u0642"

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    const/16 v2, 0x1a

    aput-object v0, v9, v2

    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "\u0637\u0644\u0639 \u0644\u0641\u0648\u0642"

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    const/16 v2, 0x1b

    aput-object v0, v9, v2

    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "\u0627\u0637\u0644\u0639 \u0644\u0641\u0648\u0643"

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    const/16 v1, 0x1c

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0631 \u062a\u062d\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCROLL_DOWN"

    aput-object v1, v0, v4

    const/16 v2, 0x1d

    aput-object v0, v9, v2

    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "\u0627\u0646\u0632\u0644 \u0644\u062a\u062d\u062a"

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    const/16 v2, 0x1e

    aput-object v0, v9, v2

    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "\u0646\u0632\u0644 \u0644\u062a\u062d\u062a"

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    const/16 v2, 0x1f

    aput-object v0, v9, v2

    new-array v0, v5, [Ljava/lang/String;

    const-string v2, "\u0627\u0646\u0632\u0644 \u0644\u062a\u062d\u0637"

    aput-object v2, v0, v3

    aput-object v1, v0, v4

    const/16 v1, 0x20

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0631 \u064a\u0645\u064a\u0646"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCROLL_RIGHT"

    aput-object v1, v0, v4

    const/16 v1, 0x21

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0631 \u0634\u0645\u0627\u0644"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCROLL_LEFT"

    aput-object v1, v0, v4

    const/16 v1, 0x22

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0631 \u0644\u0644\u0627\u062e\u0631 \u0641\u0648\u0642"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCROLL_END_UP"

    aput-object v1, v0, v4

    const/16 v1, 0x23

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0631 \u0644\u0644\u0627\u062e\u0631 \u062a\u062d\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SCROLL_END_DOWN"

    aput-object v1, v0, v4

    const/16 v1, 0x24

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0633\u062d\u0628 \u0644\u0642\u062f\u0627\u0645"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SWIPE_FORWARD"

    aput-object v1, v0, v4

    const/16 v1, 0x25

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u062e\u0634 \u0644\u0642\u062f\u0627\u0645"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SWIPE_FORWARD"

    aput-object v1, v0, v4

    const/16 v1, 0x26

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0633\u062d\u0628 \u0644\u0648\u0631\u0627"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SWIPE_BACK"

    aput-object v1, v0, v4

    const/16 v1, 0x27

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0631\u062c\u0639 \u0644\u0648\u0631\u0627"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SWIPE_BACK"

    aput-object v1, v0, v4

    const/16 v1, 0x28

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0642\u0631\u0628"

    aput-object v1, v0, v3

    const-string v1, "ACTION:PINCH_IN"

    aput-object v1, v0, v4

    const/16 v1, 0x29

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0628\u0639\u062f"

    aput-object v1, v0, v3

    const-string v1, "ACTION:PINCH_OUT"

    aput-object v1, v0, v4

    const/16 v1, 0x2a

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0627\u0631\u0642\u0627\u0645"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SHOW_NUMBERS"

    aput-object v1, v0, v4

    const/16 v1, 0x2b

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u062e\u0641\u064a \u0627\u0644\u0627\u0631\u0642\u0627\u0645"

    aput-object v1, v0, v3

    const-string v1, "ACTION:HIDE_NUMBERS"

    aput-object v1, v0, v4

    const/16 v1, 0x2c

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0638\u0647\u0631 \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SHOW_LABELS"

    aput-object v1, v0, v4

    const/16 v1, 0x2d

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u062e\u0641\u064a \u0627\u0644\u062a\u0633\u0645\u064a\u0627\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:HIDE_LABELS"

    aput-object v1, v0, v4

    const/16 v1, 0x2e

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0634\u0628\u0643\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SHOW_GRID"

    aput-object v1, v0, v4

    const/16 v1, 0x2f

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u062e\u0641\u064a \u0627\u0644\u0634\u0628\u0643\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:HIDE_GRID"

    aput-object v1, v0, v4

    const/16 v1, 0x30

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0643\u062a\u0631"

    aput-object v1, v0, v3

    const-string v1, "ACTION:GRID_MORE"

    aput-object v1, v0, v4

    const/16 v1, 0x31

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0642\u0644"

    aput-object v1, v0, v3

    const-string v1, "ACTION:GRID_FEWER"

    aput-object v1, v0, v4

    const/16 v1, 0x32

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0628\u062f\u0627 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MAGNIFY_START"

    aput-object v1, v0, v4

    const/16 v1, 0x33

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0648\u0642\u0641 \u0627\u0644\u062a\u0643\u0628\u064a\u0631"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MAGNIFY_STOP"

    aput-object v1, v0, v4

    const/16 v1, 0x34

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0643\u0628\u0631"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MAGNIFY_IN"

    aput-object v1, v0, v4

    const/16 v1, 0x35

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0635\u063a\u0631"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MAGNIFY_OUT"

    aput-object v1, v0, v4

    const/16 v1, 0x36

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0628\u062f\u0627 \u0627\u0644\u0643\u062a\u0627\u0628\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:START_DICTATION"

    aput-object v1, v0, v4

    const/16 v1, 0x37

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0648\u0642\u0641 \u0627\u0644\u0643\u062a\u0627\u0628\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:STOP_DICTATION"

    aput-object v1, v0, v4

    const/16 v1, 0x38

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u062a\u0631\u0627\u062c\u0639"

    aput-object v1, v0, v3

    const-string v1, "ACTION:UNDO"

    aput-object v1, v0, v4

    const/16 v1, 0x39

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0639\u0627\u062f\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:REDO"

    aput-object v1, v0, v4

    const/16 v1, 0x3a

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0645\u0633\u062d \u0627\u0644\u0643\u0644"

    aput-object v1, v0, v3

    const-string v1, "ACTION:DELETE_ALL"

    aput-object v1, v0, v4

    const/16 v1, 0x3b

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0645\u0633\u062d \u0627\u0644\u0645\u062d\u062f\u062f"

    aput-object v1, v0, v3

    const-string v1, "ACTION:DELETE_SELECTION"

    aput-object v1, v0, v4

    const/16 v1, 0x3c

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u062d\u062f\u062f \u0627\u0644\u0643\u0644"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SELECT_ALL"

    aput-object v1, v0, v4

    const/16 v1, 0x3d

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    aput-object v1, v0, v3

    const-string v1, "ACTION:CLEAR_SELECTION"

    aput-object v1, v0, v4

    const/16 v1, 0x3e

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0642\u0635"

    aput-object v1, v0, v3

    const-string v1, "ACTION:CUT"

    aput-object v1, v0, v4

    const/16 v1, 0x3f

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0646\u0633\u062e"

    aput-object v1, v0, v3

    const-string v1, "ACTION:COPY"

    aput-object v1, v0, v4

    const/16 v1, 0x40

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u0635\u0642"

    aput-object v1, v0, v3

    const-string v1, "ACTION:PASTE"

    aput-object v1, v0, v4

    const/16 v1, 0x41

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0638\u0647\u0631 \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    aput-object v1, v0, v3

    const-string v1, "ACTION:SHOW_KEYBOARD"

    aput-object v1, v0, v4

    const/16 v1, 0x42

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u062e\u0641\u064a \u0627\u0644\u0643\u064a\u0628\u0648\u0631\u062f"

    aput-object v1, v0, v3

    const-string v1, "ACTION:HIDE_KEYBOARD"

    aput-object v1, v0, v4

    const/16 v1, 0x43

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0639\u0644\u064a \u0627\u0644\u0635\u0648\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:VOLUME_UP"

    aput-object v1, v0, v4

    const/16 v1, 0x44

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0648\u0637\u064a \u0627\u0644\u0635\u0648\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:VOLUME_DOWN"

    aput-object v1, v0, v4

    const/16 v1, 0x45

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0643\u062a\u0645 \u0627\u0644\u0635\u0648\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:CALL_MUTE"

    aput-object v1, v0, v4

    const/16 v1, 0x46

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0634\u063a\u0644 \u0627\u0644\u0635\u0648\u062a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:UNMUTE"

    aput-object v1, v0, v4

    const/16 v1, 0x47

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0648\u0642\u0641 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_PAUSE"

    aput-object v1, v0, v4

    const/16 v1, 0x48

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u064a\u0642\u0627\u0641 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_PAUSE"

    aput-object v1, v0, v4

    const/16 v1, 0x49

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0634\u063a\u0644 \u0627\u0644\u0641\u064a\u062f\u064a\u0648"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_PLAY"

    aput-object v1, v0, v4

    const/16 v1, 0x4a

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u062c\u0631\u064a \u0644\u0642\u062f\u0627\u0645"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_FF"

    aput-object v1, v0, v4

    const/16 v1, 0x4b

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0642\u062f\u0645 \u0634\u0648\u064a\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_FF"

    aput-object v1, v0, v4

    const/16 v1, 0x4c

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0631\u062c\u0639 \u0634\u0648\u064a\u0647 \u0644\u0648\u0631\u0627"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_REW"

    aput-object v1, v0, v4

    const/16 v1, 0x4d

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0631\u062c\u0639 \u0634\u0648\u064a\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:MEDIA_REW"

    aput-object v1, v0, v4

    const/16 v1, 0x4e

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0631\u062f \u0639\u0644\u064a \u0627\u0644\u0645\u0643\u0627\u0644\u0645\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:CALL_ANSWER"

    aput-object v1, v0, v4

    const/16 v1, 0x4f

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0642\u0641\u0644\u0647\u0627"

    aput-object v1, v0, v3

    const-string v1, "ACTION:CALL_HANGUP"

    aput-object v1, v0, v4

    const/16 v1, 0x50

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0634\u063a\u0644 \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    aput-object v1, v0, v3

    const-string v1, "ACTION:BLUETOOTH_ON"

    aput-object v1, v0, v4

    const/16 v1, 0x51

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0637\u0641\u064a \u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b"

    aput-object v1, v0, v3

    const-string v1, "ACTION:BLUETOOTH_OFF"

    aput-object v1, v0, v4

    const/16 v1, 0x52

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0634\u063a\u0644 \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:WIFI_ON"

    aput-object v1, v0, v4

    const/16 v1, 0x53

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0637\u0641\u064a \u0627\u0644\u0648\u0627\u064a \u0641\u0627\u064a"

    aput-object v1, v0, v3

    const-string v1, "ACTION:WIFI_OFF"

    aput-object v1, v0, v4

    const/16 v1, 0x54

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0632\u0648\u062f \u0627\u0644\u0627\u0636\u0627\u0621\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:BRIGHT_UP"

    aput-object v1, v0, v4

    const/16 v1, 0x55

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0642\u0644\u0644 \u0627\u0644\u0627\u0636\u0627\u0621\u0647"

    aput-object v1, v0, v3

    const-string v1, "ACTION:BRIGHT_DOWN"

    aput-object v1, v0, v4

    const/16 v1, 0x56

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0634\u063a\u0644 \u0627\u0644\u0643\u0634\u0627\u0641"

    aput-object v1, v0, v3

    const-string v1, "ACTION:FLASHLIGHT_ON"

    aput-object v1, v0, v4

    const/16 v1, 0x57

    aput-object v0, v9, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627\u0637\u0641\u064a \u0627\u0644\u0643\u0634\u0627\u0641"

    aput-object v1, v0, v3

    const-string v1, "ACTION:FLASHLIGHT_OFF"

    aput-object v1, v0, v4

    const/16 v1, 0x58

    aput-object v0, v9, v1

    sput-object v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->PHRASES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1004
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 1005
    :cond_0
    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1006
    :cond_1
    return-void

    .line 1004
    :cond_2
    :goto_0
    return-void
.end method

.method private static addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 260
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 261
    :cond_0
    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    :cond_1
    return-void

    .line 260
    :cond_2
    :goto_0
    return-void
.end method

.method public static choose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 36

    invoke-static/range {p0 .. p2}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceMatch(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v35

    if-eqz v35, :fix112_choose_cont

    return-object v35

    :fix112_choose_cont

    invoke-static/range {p0 .. p2}, Lcom/ousha/voiceaccess/fix/Fix111;->preChoose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v35

    if-eqz v35, :fix111_choose_cont

    return-object v35

    :fix111_choose_cont

    .line 365
    move-object/from16 v0, p2

    const-string v1, ""

    if-nez p0, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    move-object/from16 v2, p0

    :goto_0
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 366
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isEchoOnly(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 367
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const-string v5, "none"

    const-wide/16 v6, 0x0

    invoke-static/range {v5 .. v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 368
    return-object v4

    .line 370
    :cond_1
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripWake(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isEchoOnly(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_echo109

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const-string v5, "none"

    const-wide/16 v6, 0x0

    invoke-static/range {v5 .. v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    return-object v4

    :cond_echo109
    .line 371
    invoke-static/range {p1 .. p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->learned(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Ljava/util/List;

    move-result-object v3

    .line 373
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 374
    nop

    .line 375
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 376
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v7, v4

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, "WAKE_BATAL"

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v8, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 377
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v12

    .line 378
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 379
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v7

    goto :goto_3

    .line 380
    :cond_2
    if-eqz v12, :cond_4

    const-string v9, "NUMBER:"

    invoke-virtual {v12, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 381
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v12, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 382
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v12

    if-eqz v12, :cond_3

    .line 383
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const/4 v13, 0x2

    new-array v13, v13, [Ljava/lang/String;

    aput-object v9, v13, v11

    aput-object v12, v13, v10

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 385
    :cond_3
    goto :goto_3

    .line 386
    :cond_4
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    :goto_3
    goto :goto_1

    .line 390
    :cond_5
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->hasCloseVerb(Ljava/lang/String;)Z

    move-result v3

    const/4 v13, 0x6

    const-string v14, "route decoded="

    const-string v15, "SoutakFix"

    .line 407
    :cond_7
    const-string v8, "\u0644\u0644\u062e\u0645\u0633"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3d

    const-string v8, "\u0644\u0644\u062e\u0645\u0641"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3d

    .line 408
    const-string v8, "\u0644\u062e\u0645\u0633"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3c

    const-string v8, "\u0644\u062e\u0645\u0641"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    move-object v12, v14

    move-object v1, v15

    goto/16 :goto_1a

    .line 419
    :cond_8
    nop

    .line 420
    nop

    .line 421
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-object v10, v4

    move-object v12, v10

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_12

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v11, v16

    check-cast v11, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 422
    invoke-static {v2, v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->scoreEntry(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;

    move-result-object v4

    .line 423
    if-eqz v4, :cond_c

    .line 424
    if-eqz v10, :cond_b

    iget-object v13, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v19, v8

    move-object/from16 v18, v9

    iget-wide v8, v13, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v13, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v20, v14

    iget-wide v13, v13, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v8, v8, v13

    if-lez v8, :cond_9

    goto :goto_5

    .line 426
    :cond_9
    if-eqz v12, :cond_a

    iget-object v8, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v13, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v13, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v8, v8, v13

    if-lez v8, :cond_d

    .line 427
    :cond_a
    goto :goto_6

    .line 424
    :cond_b
    move-object/from16 v19, v8

    move-object/from16 v18, v9

    move-object/from16 v20, v14

    .line 425
    :goto_5
    move-object/from16 v35, v10

    move-object v10, v4

    move-object/from16 v4, v35

    goto :goto_6

    .line 423
    :cond_c
    move-object/from16 v19, v8

    move-object/from16 v18, v9

    move-object/from16 v20, v14

    .line 430
    :cond_d
    move-object v4, v12

    :goto_6
    invoke-static {v2, v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->scoreDerivedClose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;

    move-result-object v8

    .line 431
    if-eqz v8, :cond_11

    .line 432
    if-eqz v10, :cond_10

    iget-object v9, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v11, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v9, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v9, v11, v13

    if-lez v9, :cond_e

    goto :goto_7

    .line 434
    :cond_e
    if-eqz v4, :cond_f

    iget-object v9, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v11, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v9, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v9, v11, v13

    if-lez v9, :cond_11

    .line 435
    :cond_f
    move-object v12, v8

    goto :goto_8

    .line 433
    :cond_10
    :goto_7
    move-object v12, v10

    move-object v10, v8

    goto :goto_8

    .line 438
    :cond_11
    move-object v12, v4

    :goto_8
    move-object/from16 v9, v18

    move-object/from16 v8, v19

    move-object/from16 v14, v20

    const/4 v4, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x6

    goto :goto_4

    .line 439
    :cond_12
    move-object/from16 v18, v9

    move-object/from16 v20, v14

    invoke-static {v2, v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreWake(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v4

    .line 440
    invoke-static {v2, v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreNumbers(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;

    move-result-object v6

    .line 441
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->scorePhrases(Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;

    move-result-object v7

    .line 447
    if-eqz v10, :cond_14

    const-string v11, "action"

    iget-object v13, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_13

    iget-object v11, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    .line 448
    const-string v13, "call"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14

    :cond_13
    const-wide v13, 0x3fe851eb851eb852L    # 0.76

    goto :goto_9

    :cond_14
    const-wide v13, 0x3fe3d70a3d70a3d7L    # 0.62

    .line 449
    :goto_9
    if-eqz v10, :cond_16

    iget-object v11, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v8, v8, v13

    if-ltz v8, :cond_16

    .line 450
    invoke-static {v2, v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->passesLengthGuard(Ljava/lang/String;Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;)Z

    move-result v8

    if-eqz v8, :cond_16

    iget-object v8, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    .line 451
    const-string v9, "taught"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_15

    iget-object v8, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    const-wide v13, 0x3fe3333333333333L    # 0.6

    cmpl-double v8, v8, v13

    if-ltz v8, :cond_16

    :cond_15
    const/4 v8, 0x1

    goto :goto_a

    :cond_16
    const/4 v8, 0x0

    .line 455
    :goto_a
    iget-wide v13, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide/high16 v23, 0x3fe8000000000000L    # 0.75

    cmpl-double v9, v13, v23

    if-ltz v9, :cond_17

    .line 456
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    iget-object v11, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v13, 0x6

    add-int/2addr v11, v13

    if-gt v9, v11, :cond_17

    const/4 v9, 0x1

    goto :goto_b

    :cond_17
    const/4 v9, 0x0

    .line 457
    :goto_b
    const-wide v13, 0x3feb333333333333L    # 0.85

    if-eqz v6, :cond_1a

    iget-object v11, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move/from16 v23, v9

    move-object/from16 v19, v10

    iget-wide v9, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v9, v9, v13

    if-ltz v9, :cond_1b

    iget-object v9, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v9, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v24, 0x3fee666666666666L    # 0.95

    cmpl-double v9, v9, v24

    if-gez v9, :cond_18

    iget-wide v9, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->margin:D

    const-wide v24, 0x3fb47ae147ae147bL    # 0.08

    cmpl-double v9, v9, v24

    if-ltz v9, :cond_1b

    .line 459
    :cond_18
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x3

    if-gt v9, v10, :cond_19

    iget-object v9, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v9, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v24, 0x3fed70a3d70a3d71L    # 0.92

    cmpg-double v9, v9, v24

    if-ltz v9, :cond_1b

    :cond_19
    const/4 v9, 0x1

    goto :goto_c

    .line 457
    :cond_1a
    move/from16 v23, v9

    move-object/from16 v19, v10

    .line 459
    :cond_1b
    const/4 v9, 0x0

    .line 460
    :goto_c
    if-eqz v7, :cond_1c

    iget-object v10, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v10, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v24, 0x3fe8f5c28f5c28f6L    # 0.78

    cmpl-double v10, v10, v24

    if-ltz v10, :cond_1c

    iget-object v10, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v10, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    const-wide v24, 0x3fe6666666666666L    # 0.7

    cmpl-double v10, v10, v24

    if-ltz v10, :cond_1c

    const/4 v10, 0x1

    goto :goto_d

    :cond_1c
    const/4 v10, 0x0

    .line 467
    :goto_d
    if-eqz v0, :cond_21

    invoke-static {v0, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isExactTaught(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/util/List;)Z

    move-result v11

    if-eqz v11, :cond_21

    .line 468
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->entryByLabel(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    move-result-object v11

    .line 469
    if-nez v11, :cond_1d

    const/4 v13, 0x0

    goto :goto_e

    :cond_1d
    invoke-virtual {v11}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v13, v24

    .line 470
    :goto_e
    if-eqz v13, :cond_1f

    const-string v14, "ACTION:"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1e

    .line 471
    const-string v14, "CLOSE:"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1f

    :cond_1e
    const/4 v14, 0x1

    goto :goto_f

    :cond_1f
    const/4 v14, 0x0

    .line 472
    :goto_f
    move-object/from16 p1, v4

    move-object/from16 p0, v5

    if-eqz v14, :cond_20

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v14

    .line 473
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->length()I

    move-result v24

    add-int/lit8 v4, v24, 0x8

    if-gt v14, v4, :cond_20

    .line 474
    invoke-static {v13}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const-wide/high16 v32, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v34

    const-wide/high16 v30, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v29 .. v34}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 475
    invoke-virtual {v11}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 476
    new-instance v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 477
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v1, v13, v3, v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 478
    const-string v0, "taught-exact-encoded"

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v1, v0, v3, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 479
    return-object v1

    .line 481
    :cond_20
    if-nez v3, :cond_22

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    .line 482
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x8

    if-gt v3, v4, :cond_22

    .line 483
    const-wide/high16 v32, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v34

    const-string v29, "taught-exact"

    const-wide/high16 v30, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v29 .. v34}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 484
    invoke-virtual {v11}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 485
    const-string v1, "taught-exact"

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v0, v1, v3, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 486
    return-object v0

    .line 467
    :cond_21
    move-object/from16 p1, v4

    move-object/from16 p0, v5

    .line 493
    :cond_22
    if-eqz v8, :cond_24

    if-eqz v12, :cond_24

    iget-object v3, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v3, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v13, 0x3fe3d70a3d70a3d7L    # 0.62

    cmpl-double v3, v3, v13

    if-ltz v3, :cond_24

    move-object/from16 v4, v19

    iget-object v3, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v3, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object v11, v6

    iget-wide v5, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v13, v5

    const-wide v5, 0x3f9eb851eb851eb8L    # 0.03

    cmpg-double v3, v13, v5

    if-gez v3, :cond_25

    iget-object v3, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v5, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v13, 0x3feb333333333333L    # 0.85

    cmpg-double v3, v5, v13

    if-gez v3, :cond_25

    .line 497
    invoke-static {v4, v12}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->sameApp(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;)Z

    move-result v3

    if-nez v3, :cond_23

    .line 498
    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget v10, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    const-string v5, "taught-ambiguous"

    invoke-static/range {v5 .. v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 500
    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->command:Ljava/lang/String;

    iget-object v3, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v3, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 502
    invoke-static {v3, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->command:Ljava/lang/String;

    iget-object v5, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v5, v5, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 504
    invoke-static {v5, v6}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v12, v20

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " action=none reason=taught-ambiguous best="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " score="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " second="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " score2="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 500
    invoke-static {v15, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    return-object v0

    .line 497
    :cond_23
    move-object/from16 v12, v20

    goto :goto_10

    .line 493
    :cond_24
    move-object v11, v6

    move-object/from16 v4, v19

    :cond_25
    move-object/from16 v12, v20

    .line 510
    :goto_10
    const-string v3, " form="

    const-string v5, " action="

    if-eqz v10, :cond_27

    if-eqz v8, :cond_26

    iget-object v6, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v6, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move/from16 v19, v9

    iget-wide v9, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v20, 0x3fa999999999999aL    # 0.05

    add-double v9, v9, v20

    cmpl-double v6, v13, v9

    if-gez v6, :cond_26

    .line 512
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v9, 0x6

    if-gt v6, v9, :cond_28

    const-string v6, "close"

    iget-object v9, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_28

    iget-object v6, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v9, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v6, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v20, 0x3f947ae147ae147bL    # 0.02

    sub-double v13, v13, v20

    cmpl-double v6, v9, v13

    if-ltz v6, :cond_28

    .line 514
    :cond_26
    iget-object v0, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->kind:Ljava/lang/String;

    iget-object v1, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v1, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v10, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iget-object v1, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget v1, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    move-object/from16 v24, v0

    move-wide/from16 v25, v8

    move-wide/from16 v27, v10

    move/from16 v29, v1

    invoke-static/range {v24 .. v29}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 516
    iget-object v0, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->clean:Ljava/lang/String;

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 517
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v1, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->code:Ljava/lang/String;

    iget-object v4, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->phrase:Ljava/lang/String;

    iget-object v6, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->phrase:Ljava/lang/String;

    .line 518
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-direct {v0, v1, v4, v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 519
    iget-object v1, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->code:Ljava/lang/String;

    iget-object v4, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->phrase:Ljava/lang/String;

    iget-object v6, v7, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 521
    invoke-static {v6, v7}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " reason=phrase-flex score="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 519
    invoke-static {v15, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    const/4 v1, 0x0

    sput-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissTitle:Ljava/lang/String;

    .line 523
    return-object v0

    .line 510
    :cond_27
    move/from16 v19, v9

    .line 526
    :cond_28
    if-eqz v8, :cond_2b

    invoke-static {v4, v0, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->taughtBeatsBuiltIn(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 527
    new-instance v6, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v7, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->command:Ljava/lang/String;

    iget-object v8, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->returnForm:Ljava/lang/String;

    iget-object v9, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->returnForm:Ljava/lang/String;

    .line 528
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    invoke-direct {v6, v7, v8, v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 529
    iget-object v7, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    iget-object v8, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v10, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v10, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iget-object v13, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget v13, v13, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    move-object/from16 v17, v7

    move-wide/from16 v18, v8

    move-wide/from16 v20, v10

    move/from16 v22, v13

    invoke-static/range {v17 .. v22}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 531
    iget-object v7, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->understood:Ljava/lang/String;

    if-eqz v7, :cond_29

    iget-object v7, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->understood:Ljava/lang/String;

    goto :goto_11

    .line 532
    :cond_29
    iget-object v7, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v7}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v7

    .line 531
    :goto_11
    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 533
    invoke-virtual {v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v7

    .line 534
    invoke-virtual {v6}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 535
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    iget-object v11, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 536
    invoke-static {v13, v14}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v11

    iget-object v13, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v13, v13, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    .line 537
    invoke-static {v13, v14}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v13

    iget-object v4, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v20, v15

    iget-wide v14, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    .line 538
    invoke-static {v14, v15}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v4

    .line 539
    if-eqz v0, :cond_2a

    .line 540
    nop

    .line 539
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v1

    .line 540
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v0

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, " over="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v14, "/"

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_12

    :cond_2a
    nop

    :goto_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " pkg="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "-flex score="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " whole="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " tail="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 533
    move-object/from16 v1, v20

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    const/4 v0, 0x0

    sput-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissTitle:Ljava/lang/String;

    .line 542
    return-object v6

    .line 526
    :cond_2b
    move-object v1, v15

    .line 545
    const-wide/16 v6, 0x0

    if-eqz v0, :cond_2e

    move-object/from16 v9, p0

    invoke-static {v0, v9}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isExactTaught(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/util/List;)Z

    move-result v9

    if-eqz v9, :cond_2e

    .line 546
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, 0x8

    if-le v9, v10, :cond_2e

    if-nez v8, :cond_2e

    .line 548
    if-nez v4, :cond_2c

    move-wide v9, v6

    goto :goto_13

    :cond_2c
    iget-object v0, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    move-wide v9, v0

    .line 549
    :goto_13
    if-nez v4, :cond_2d

    move-wide v11, v6

    goto :goto_14

    :cond_2d
    iget-object v0, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    move-wide v11, v0

    .line 548
    :goto_14
    const-string v8, "none"

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 550
    const-string v0, "long-embed-guard"

    const/4 v1, 0x0

    invoke-static {v2, v1, v0, v6, v7}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 551
    return-object v1

    .line 553
    :cond_2e
    const-string v9, "WAKE_"

    if-eqz v0, :cond_31

    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_31

    .line 554
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_30

    .line 555
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isWakeSuffixWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2f

    .line 559
    move-object/from16 v10, p1

    iget-wide v4, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v6, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    const/4 v8, 0x0

    const-string v3, "none"

    invoke-static/range {v3 .. v8}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 560
    const-string v0, "wake-suffix-word"

    iget-wide v3, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const/4 v1, 0x0

    invoke-static {v2, v1, v0, v3, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 561
    return-object v1

    .line 555
    :cond_2f
    move-object/from16 v10, p1

    goto :goto_15

    .line 554
    :cond_30
    move-object/from16 v10, p1

    goto :goto_15

    .line 553
    :cond_31
    move-object/from16 v10, p1

    .line 563
    :goto_15
    if-eqz v0, :cond_32

    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_32

    .line 564
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_32

    .line 565
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v14, 0x6

    add-int/2addr v13, v14

    if-le v9, v13, :cond_32

    if-nez v8, :cond_32

    .line 568
    iget-wide v0, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v3, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    const/16 v29, 0x0

    const-string v24, "none"

    move-wide/from16 v25, v0

    move-wide/from16 v27, v3

    invoke-static/range {v24 .. v29}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 569
    const-string v0, "wake-long-embed"

    iget-wide v3, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const/4 v1, 0x0

    invoke-static {v2, v1, v0, v3, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 570
    return-object v1

    .line 572
    :cond_32
    const-string v9, "built-in"

    if-eqz v0, :cond_34

    invoke-static {v0, v10, v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->flexibleOverridesBuiltIn(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;)Z

    move-result v13

    if-nez v13, :cond_34

    .line 573
    const-wide/high16 v27, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v29

    const-string v24, "built-in"

    const-wide/high16 v25, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v24 .. v29}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 574
    if-nez v4, :cond_33

    goto :goto_16

    :cond_33
    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    :goto_16
    invoke-static {v2, v0, v9, v6, v7}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 575
    invoke-static {v4, v8}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->recordNearMiss(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Z)V

    .line 576
    return-object v0

    .line 579
    :cond_34
    if-eqz v23, :cond_36

    if-eqz v19, :cond_35

    iget-wide v13, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v15, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v15, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v13, v6

    if-ltz v6, :cond_36

    .line 580
    :cond_35
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v3, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    iget-object v4, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    .line 581
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    move-object/from16 v5, v18

    invoke-direct {v0, v5, v3, v4}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 582
    iget-wide v14, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v3, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iget v5, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    const-string v13, "wake"

    move-wide/from16 v16, v3

    move/from16 v18, v5

    invoke-static/range {v13 .. v18}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 583
    const-string v3, "\u064a\u0627 \u0628\u0637\u0644"

    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 584
    iget-object v3, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    iget-wide v4, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 585
    invoke-static {v4, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " action=WAKE_BATAL form="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " reason=wake-flex score="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 584
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    return-object v0

    .line 589
    :cond_36
    if-eqz v19, :cond_37

    .line 590
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v4, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->number:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "NUM_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v6, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    iget-object v7, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v7, v7, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    .line 591
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-direct {v0, v4, v6, v7}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 592
    iget-object v4, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v14, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v4, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iget-object v4, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget v4, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    const-string v13, "number"

    move-wide/from16 v16, v6

    move/from16 v18, v4

    invoke-static/range {v13 .. v18}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 594
    iget-object v4, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->number:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0631\u0642\u0645 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 595
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v4

    .line 596
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v7, v7, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 597
    invoke-static {v7, v8}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v7

    iget-wide v8, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->margin:D

    .line 598
    invoke-static {v8, v9}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " reason=number-flex score="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " margin="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 595
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    return-object v0

    .line 602
    :cond_37
    invoke-static {v4, v8}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->recordNearMiss(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Z)V

    .line 603
    if-nez v4, :cond_38

    const-wide/16 v11, 0x0

    goto :goto_17

    :cond_38
    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v5, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    move-wide v11, v5

    .line 604
    :goto_17
    if-nez v4, :cond_39

    const-wide/16 v13, 0x0

    goto :goto_18

    :cond_39
    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v5, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    move-wide v13, v5

    .line 603
    :goto_18
    const-string v10, "none"

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 605
    if-nez v0, :cond_3a

    const-string v9, "no-match"

    .line 606
    :cond_3a
    if-nez v4, :cond_3b

    const-wide/16 v6, 0x0

    goto :goto_19

    :cond_3b
    iget-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 605
    :goto_19
    invoke-static {v2, v0, v9, v6, v7}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V

    .line 607
    return-object v0

    .line 408
    :cond_3c
    move-object v12, v14

    move-object v1, v15

    goto :goto_1a

    .line 407
    :cond_3d
    move-object v12, v14

    move-object v1, v15

    .line 409
    :goto_1a
    const-wide v16, 0x3fee666666666666L    # 0.95

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v18

    const-string v13, "phrase"

    const-wide v14, 0x3fee666666666666L    # 0.95

    invoke-static/range {v13 .. v18}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setLast(Ljava/lang/String;DDI)V

    .line 410
    const-string v0, "\u0627\u0631\u062c\u0639 \u0644\u0644\u062e\u0644\u0641"

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->setUnderstood(Ljava/lang/String;)V

    .line 411
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    const-string v3, "\u0627\u0631\u062c\u0639\u0644\u0644\u062e\u0644\u0641"

    const/16 v4, 0x9

    const-string v5, "ACTION:BACK"

    invoke-direct {v0, v5, v3, v4}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 413
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " action=ACTION:BACK reason=bare-lilkhams"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    return-object v0
.end method

.method public static cleanForCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1042
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 1043
    :cond_0
    const-string v1, "CLOSE_FOREGROUND"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "\u0627\u0642\u0641\u0644"

    return-object p0

    .line 1044
    :cond_1
    const-string v1, "WAKE_BATAL"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "\u064a\u0627 \u0628\u0637\u0644"

    return-object p0

    .line 1045
    :cond_2
    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->PHRASES:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v1, v4

    const/4 v6, 0x1

    aget-object v6, v5, v6

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    aget-object p0, v5, v3

    return-object p0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1046
    :cond_4
    return-object v0
.end method

.method private static closeVerbIndex(Ljava/lang/String;)I
    .locals 11

    .line 646
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->CLOSE_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 647
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 648
    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 649
    if-ltz v5, :cond_0

    if-gt v5, v4, :cond_0

    return v5

    .line 646
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 654
    :cond_1
    const-string v0, "\u0641\u0644\u0639\u0644\u064a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 655
    if-ltz v0, :cond_2

    if-gt v0, v4, :cond_2

    return v0

    .line 656
    :cond_2
    const-string v0, "\u0641\u0644"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :cond_3

    return v2

    .line 657
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    if-le v0, v1, :cond_4

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 658
    :cond_4
    const/4 v0, 0x4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_1
    const/4 v1, 0x3

    if-lt v0, v1, :cond_6

    .line 659
    nop

    .line 660
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 659
    const-string v4, "\u0627\u0642\u0641\u0644"

    const/4 v5, 0x0

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v10}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v1

    .line 661
    iget-wide v3, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    const-wide v5, 0x3fe70a3d70a3d70aL    # 0.72

    cmpl-double v1, v3, v5

    if-ltz v1, :cond_5

    return v2

    .line 658
    :cond_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 663
    :cond_6
    const/4 p0, -0x1

    return p0
.end method

.method private static entryByLabel(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;)",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;"
        }
    .end annotation

    .line 1010
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1011
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 1012
    invoke-virtual {v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 1013
    :cond_1
    goto :goto_0

    .line 1014
    :cond_2
    return-object v0
.end method

.method static expectedFor(Ljava/lang/String;I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 98
    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->VARIANT_CACHE:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 99
    if-nez v1, :cond_0

    .line 100
    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->expectedVariants(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    .line 101
    sget-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->VARIANT_CACHE:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    const/16 p1, 0x200

    if-ge p0, p1, :cond_0

    sget-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->VARIANT_CACHE:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    :cond_0
    return-object v1
.end method

.method private static flexibleOverridesBuiltIn(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;)Z
    .locals 6

    .line 977
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    .line 978
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "WAKE_"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 979
    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p0

    .line 980
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x2

    if-gt p0, v0, :cond_2

    .line 981
    iget-wide p0, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v2, 0x3feb333333333333L    # 0.85

    cmpl-double p0, p0, v2

    const/4 p1, 0x1

    if-ltz p0, :cond_1

    return p1

    .line 982
    :cond_1
    if-eqz p2, :cond_2

    iget-object p0, p2, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v4, 0x3fed70a3d70a3d71L    # 0.92

    cmpl-double p0, v2, v4

    if-ltz p0, :cond_2

    return p1

    .line 984
    :cond_2
    return v1
.end method

.method private static fmt(D)Ljava/lang/String;
    .locals 1

    .line 1065
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.3f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formsWithLabel(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 238
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 239
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 240
    if-eqz p0, :cond_0

    .line 241
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 242
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 243
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->variants(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 244
    invoke-static {v0, v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 245
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 246
    goto :goto_0

    .line 248
    :cond_0
    if-eqz p1, :cond_2

    .line 249
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 250
    if-nez p1, :cond_1

    goto :goto_1

    .line 251
    :cond_1
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 252
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 253
    goto :goto_1

    .line 255
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    const/16 p1, 0x18

    if-le p0, p1, :cond_3

    new-instance p0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    .line 256
    :cond_3
    return-object v0
.end method

.method private static hasCloseVerb(Ljava/lang/String;)Z
    .locals 0

    .line 640
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->closeVerbIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static hasOpenVerb(Ljava/lang/String;)Z
    .locals 7

    .line 713
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->OPEN_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 714
    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 715
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    return v6

    .line 716
    :cond_0
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 717
    if-ltz v4, :cond_1

    const/4 v5, 0x3

    if-gt v4, v5, :cond_1

    return v6

    .line 713
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 719
    :cond_2
    return v2
.end method

.method public static hintText()Ljava/lang/String;
    .locals 5

    .line 283
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissTitle:Ljava/lang/String;

    .line 284
    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissAtMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x3a98

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0642\u0635\u062f\u0643 \u00ab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00bb\u061f \u0642\u0648\u0644\u0647\u0627 \u062a\u0627\u0646\u064a \u0628\u0631\u0627\u062d\u0629"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 287
    :cond_0
    const-string v0, "\u062c\u0631\u0651\u0628 \u062a\u0642\u0648\u0644 \u00ab\u0627\u0636\u063a\u0637 7\u00bb \u0623\u0648 \u00ab\u0627\u0641\u062a\u062d \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627\u00bb"

    return-object v0
.end method

.method private static inputs(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 894
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 895
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 898
    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->ECHO_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 899
    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 900
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 901
    if-lez v5, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v5

    add-int/lit8 v7, v7, 0x2

    if-le v6, v7, :cond_0

    .line 902
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v5, v4

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 903
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 898
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 906
    :cond_1
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripWake(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 907
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 908
    :cond_2
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 909
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 910
    :cond_3
    return-object v0
.end method

.method public static isEchoOnly(Ljava/lang/String;)Z
    .locals 9

    .line 219
    const/4 v0, 0x1

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 220
    :cond_0
    nop

    .line 221
    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->ECHO_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x2

    if-ge v4, v2, :cond_3

    aget-object v6, v1, v4

    .line 222
    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 223
    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    return v0

    .line 224
    :cond_1
    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v5

    if-gt v7, v6, :cond_2

    return v0

    .line 221
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 226
    :cond_3
    const-string v1, "\u062a\u0627\u0646\u064a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 227
    if-lez v1, :cond_4

    const/4 v2, 0x7

    if-gt v1, v2, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v1, v1, 0x6

    if-gt v2, v1, :cond_4

    return v0

    .line 228
    :cond_4
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v4, "\u062c\u0627\u0647\u0632"

    aput-object v4, v2, v3

    const-string v4, "\u0634\u0627\u0647\u0632"

    aput-object v4, v2, v0

    const-string v4, "\u062c\u0627\u062a\u0632"

    aput-object v4, v2, v5

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_6

    aget-object v6, v2, v4

    .line 229
    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    .line 230
    if-ltz v7, :cond_5

    if-gt v7, v1, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v7, v6

    add-int/2addr v7, v5

    if-gt v8, v7, :cond_5

    .line 231
    return v0

    .line 228
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 234
    :cond_6
    return v3

    .line 219
    :cond_7
    :goto_2
    return v0
.end method

.method private static isExactTaught(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/util/List;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;)Z"
        }
    .end annotation

    .line 1019
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->entryByLabel(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isKeyPhrase(Ljava/lang/String;)Z
    .locals 1

    .line 958
    const-string v0, "ACTION:BACK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ACTION:SCROLL_UP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 959
    const-string v0, "ACTION:SCROLL_DOWN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "CLOSE_FOREGROUND"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 960
    const-string v0, "ACTION:CALL_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ACTION:MEDIA_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 961
    const-string v0, "ACTION:HOME"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ACTION:RECENTS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 962
    const-string v0, "ACTION:VOLUME_UP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ACTION:VOLUME_DOWN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 958
    :goto_1
    return p0
.end method

.method private static isStripMark(I)Z
    .locals 2

    .line 136
    const/16 v0, 0x640

    const/4 v1, 0x1

    if-ne p0, v0, :cond_0

    return v1

    .line 137
    :cond_0
    const/16 v0, 0x64b

    if-lt p0, v0, :cond_1

    const/16 v0, 0x660

    if-ge p0, v0, :cond_1

    return v1

    .line 138
    :cond_1
    const/16 v0, 0x670

    if-ne p0, v0, :cond_2

    return v1

    .line 139
    :cond_2
    const/16 v0, 0x6d6

    if-lt p0, v0, :cond_3

    const/16 v0, 0x6dd

    if-ge p0, v0, :cond_3

    return v1

    .line 140
    :cond_3
    const/16 v0, 0x6df

    if-lt p0, v0, :cond_4

    const/16 v0, 0x6e5

    if-ge p0, v0, :cond_4

    return v1

    .line 141
    :cond_4
    const/16 v0, 0x6e7

    if-lt p0, v0, :cond_5

    const/16 v0, 0x6e9

    if-ge p0, v0, :cond_5

    return v1

    .line 142
    :cond_5
    const/16 v0, 0x6ea

    if-lt p0, v0, :cond_6

    const/16 v0, 0x6ee

    if-ge p0, v0, :cond_6

    return v1

    .line 143
    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static isWakeSuffixWord(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 631
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-nez p0, :cond_0

    goto :goto_0

    .line 632
    :cond_0
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 633
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 634
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 635
    const-string p1, "\u0627\u0646"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "\u062a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "\u0647"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 636
    const-string p1, "\u064a\u0646"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "\u0627\u062a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    .line 635
    :cond_3
    return v0

    .line 631
    :cond_4
    :goto_0
    return v0
.end method

.method private static kindOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 695
    const-string v0, "taught"

    if-nez p0, :cond_0

    return-object v0

    .line 696
    :cond_0
    const-string v1, "CLOSE:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "close"

    return-object p0

    .line 697
    :cond_1
    const-string v1, "ACTION:CALL_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "call"

    return-object p0

    .line 698
    :cond_2
    const-string v1, "ACTION:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "action"

    return-object p0

    .line 699
    :cond_3
    return-object v0
.end method

.method static synthetic lambda$stripWake$0(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 161
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private static learned(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;",
            ")",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ">;"
        }
    .end annotation

    .line 1024
    if-nez p0, :cond_0

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1026
    :cond_0
    :try_start_0
    invoke-interface {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;->learnedForms()Ljava/util/List;

    move-result-object p0

    .line 1027
    if-nez p0, :cond_1

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object p0

    .line 1028
    :catch_0
    move-exception p0

    .line 1029
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static logRoute(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)V
    .locals 5

    .line 275
    if-nez p0, :cond_0

    const-string v0, "none"

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    .line 276
    :goto_0
    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p0

    .line 277
    :goto_1
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    sget-wide v2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 279
    invoke-static {v2, v3}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "route decoded="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " action="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " form="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " kind="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " score="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 277
    const-string p1, "SoutakFix"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    return-void
.end method

.method private static logRoute(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;D)V
    .locals 2

    .line 1058
    if-nez p1, :cond_0

    const-string v0, "none"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    .line 1059
    :goto_0
    if-nez p1, :cond_1

    const-string p1, ""

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p1

    .line 1060
    :goto_1
    nop

    .line 1061
    invoke-static {p3, p4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "route decoded="

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, " action="

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p4, " form="

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " reason="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " taughtScore="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1060
    const-string p1, "SoutakFix"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1062
    return-void
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 113
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 114
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->phonemeNormalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static openVerbIndex(Ljava/lang/String;)I
    .locals 5

    .line 667
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->OPEN_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 668
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 669
    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 670
    if-ltz v3, :cond_0

    const/16 v4, 0x8

    if-gt v3, v4, :cond_0

    return v3

    .line 667
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 672
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static passesLengthGuard(Ljava/lang/String;Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;)Z
    .locals 6

    .line 678
    const-string v0, "taught"

    iget-object v1, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x6

    if-ge v0, v2, :cond_0

    iget-object v0, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    const-wide v4, 0x3fe999999999999aL    # 0.8

    cmpg-double v0, v2, v4

    if-gez v0, :cond_0

    .line 679
    return v1

    .line 683
    :cond_0
    iget v0, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    if-lez v0, :cond_1

    iget p0, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    .line 684
    :goto_0
    iget-object p1, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object p1, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x5

    if-le p0, p1, :cond_2

    return v1

    .line 685
    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static phonemeNormalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 119
    nop

    .line 120
    const/4 v1, -0x1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_8

    .line 121
    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    .line 122
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    .line 123
    const/16 v4, 0x20

    if-eq v3, v4, :cond_0

    const/16 v4, 0xa0

    if-ne v3, v4, :cond_1

    goto :goto_0

    .line 124
    :cond_1
    const/16 v4, 0x6e5

    if-ne v3, v4, :cond_2

    const/16 v3, 0x648

    goto :goto_1

    .line 125
    :cond_2
    const/16 v4, 0x6e6

    if-ne v3, v4, :cond_3

    const/16 v3, 0x64a

    .line 126
    :cond_3
    :goto_1
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isStripMark(I)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_0

    .line 127
    :cond_4
    const/16 v4, 0x629

    if-eq v3, v4, :cond_5

    const/16 v4, 0x647

    if-ne v3, v4, :cond_6

    :cond_5
    const/16 v3, 0x62a

    .line 128
    :cond_6
    if-ne v3, v1, :cond_7

    goto :goto_0

    .line 129
    :cond_7
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 130
    nop

    .line 131
    move v1, v3

    goto :goto_0

    .line 132
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static recordNearMiss(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Z)V
    .locals 4

    .line 966
    if-nez p1, :cond_0

    if-eqz p0, :cond_0

    iget-object p1, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double p1, v0, v2

    if-ltz p1, :cond_0

    iget-object p1, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v2, 0x3fe3d70a3d70a3d7L    # 0.62

    cmpg-double p1, v0, v2

    if-gez p1, :cond_0

    .line 969
    iget-object p0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissTitle:Ljava/lang/String;

    .line 970
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->nearMissAtMs:J

    .line 972
    :cond_0
    return-void
.end method

.method private static sameApp(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;)Z
    .locals 1

    .line 689
    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 690
    invoke-virtual {v0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 691
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 689
    :goto_0
    return p0
.end method

.method private static scoreDerivedClose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;
    .locals 22

    .line 810
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 811
    const/4 v3, 0x0

    if-eqz v2, :cond_1e

    const-string v4, "ACTION:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "CLOSE:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1e

    .line 812
    const-string v5, "NUMBER:"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1d

    const-string v5, "WAKE_BATAL"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v0, v3

    goto/16 :goto_c

    .line 813
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    const-string v5, ""

    goto :goto_0

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 814
    :goto_0
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    return-object v3

    .line 815
    :cond_2
    nop

    .line 816
    const-string v6, "\\s+"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 817
    array-length v8, v7

    const-string v9, "\u0627\u0642\u0641\u0644"

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-le v8, v11, :cond_6

    aget-object v8, v7, v10

    const-string v12, "\u0627\u0641\u062a\u062d"

    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    aget-object v8, v7, v10

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 818
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 819
    move v8, v11

    :goto_1
    array-length v12, v7

    if-ge v8, v12, :cond_5

    .line 820
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    if-lez v12, :cond_4

    const/16 v12, 0x20

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 821
    :cond_4
    aget-object v12, v7, v8

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 819
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 823
    :cond_5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 825
    :cond_6
    aget-object v7, v7, v10

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    nop

    .line 829
    :cond_7
    :cond_8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0627\u0642\u0641\u0644 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 830
    invoke-virtual {v7, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 831
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 832
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    .line 833
    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v9, v12}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 834
    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->variants(Ljava/lang/String;)Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 835
    invoke-static {v8, v9, v13}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 836
    goto :goto_2

    .line 840
    :cond_9
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 841
    const/4 v12, 0x5

    new-array v13, v12, [Ljava/lang/String;

    const-string v14, "\u0642\u0641\u0644"

    aput-object v14, v13, v10

    const-string v14, "\u0627\u063a\u0644\u0642"

    aput-object v14, v13, v11

    const/4 v11, 0x2

    const-string v14, "\u063a\u0644\u0642"

    aput-object v14, v13, v11

    const/4 v11, 0x3

    const-string v14, "\u0641\u0644"

    aput-object v14, v13, v11

    const/4 v11, 0x4

    const-string v14, "\u0627\u0643\u0641\u0644"

    aput-object v14, v13, v11

    :goto_3
    if-ge v10, v12, :cond_a

    aget-object v11, v13, v10

    .line 842
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v9, v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 841
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 844
    :cond_a
    invoke-static {v8, v9, v1}, Lcom/ousha/voiceaccess/fix/Fix111;->addCloseForms(Ljava/util/List;Ljava/util/HashSet;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)V

    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputs(Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    sput-object v13, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputsCache109:Ljava/util/List;

    .line 846
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v8, v3

    move-object v10, v8

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 847
    sget-object v13, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputsCache109:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 848
    invoke-static {v14, v11, v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v15

    .line 849
    new-instance v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;

    invoke-direct {v12, v3}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;-><init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate-IA;)V

    .line 850
    iput-object v1, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 851
    iput-object v15, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    .line 852
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v3

    iput v3, v12, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    .line 853
    if-eqz v8, :cond_b

    move-object v3, v11

    move-object/from16 v17, v12

    iget-wide v11, v15, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    iget-wide v2, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v0, v11, v2

    if-lez v0, :cond_c

    goto :goto_6

    :cond_b
    move-object/from16 v18, v2

    move-object/from16 v19, v11

    move-object/from16 v17, v12

    :goto_6
    move-object/from16 v8, v17

    .line 854
    :cond_c
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v2, v15, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    add-int/2addr v2, v3

    if-gt v0, v2, :cond_e

    if-eqz v10, :cond_d

    iget-wide v2, v15, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v0, v10, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v11, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v0, v2, v11

    if-lez v0, :cond_e

    .line 856
    :cond_d
    move-object/from16 v10, v17

    .line 858
    :cond_e
    move-object/from16 v0, p0

    move-object/from16 v2, v18

    move-object/from16 v11, v19

    const/4 v3, 0x0

    const/4 v12, 0x5

    goto :goto_5

    .line 859
    :cond_f
    move-object/from16 v18, v2

    move-object/from16 v0, p0

    const/4 v3, 0x0

    const/4 v12, 0x5

    goto :goto_4

    .line 860
    :cond_10
    move-object/from16 v18, v2

    if-eqz v8, :cond_11

    iget v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    iget-object v2, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v2, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    add-int/2addr v2, v3

    if-le v0, v2, :cond_11

    if-eqz v10, :cond_11

    .line 861
    move-object v8, v10

    .line 862
    :cond_11
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    const-wide v2, 0x3fed70a3d70a3d71L    # 0.92

    const/4 v5, 0x5

    if-lt v0, v5, :cond_18

    if-eqz v8, :cond_12

    iget-object v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v10, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpg-double v0, v10, v2

    if-gez v0, :cond_18

    .line 863
    :cond_12
    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 864
    const/16 v5, 0x100

    invoke-static {v0, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->expectedFor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_18

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 865
    invoke-virtual {v9, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    goto :goto_7

    .line 866
    :cond_13
    invoke-static {v0, v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->variantPenalty(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v11

    .line 867
    sget-object v13, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputsCache109:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_17

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 868
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v17

    const/16 v16, 0x5

    add-int/lit8 v2, v17, 0x5

    if-le v15, v2, :cond_14

    const-wide v2, 0x3fed70a3d70a3d71L    # 0.92

    goto :goto_8

    .line 869
    :cond_14
    invoke-static {v14, v10, v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v2

    .line 870
    move-object v15, v5

    move-object v3, v6

    iget-wide v5, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v5, v11

    iput-wide v5, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 871
    if-eqz v8, :cond_16

    iget-wide v5, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    move-object/from16 v17, v0

    iget-object v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v21, v8

    move-object/from16 v20, v9

    iget-wide v8, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v0, v5, v8

    if-lez v0, :cond_15

    goto :goto_9

    :cond_15
    move-object/from16 v8, v21

    goto :goto_a

    :cond_16
    move-object/from16 v17, v0

    move-object/from16 v20, v9

    .line 872
    :goto_9
    new-instance v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;

    const/4 v5, 0x0

    invoke-direct {v0, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;-><init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate-IA;)V

    .line 873
    iput-object v1, v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    iput-object v2, v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v2

    iput v2, v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    .line 874
    move-object v8, v0

    .line 876
    :goto_a
    move-object v6, v3

    move-object v5, v15

    move-object/from16 v0, v17

    move-object/from16 v9, v20

    const-wide v2, 0x3fed70a3d70a3d71L    # 0.92

    goto :goto_8

    .line 877
    :cond_17
    move-object/from16 v17, v0

    move-object v15, v5

    move-object v3, v6

    move-object/from16 v21, v8

    move-object/from16 v20, v9

    const/16 v16, 0x5

    const-wide v2, 0x3fed70a3d70a3d71L    # 0.92

    goto/16 :goto_7

    .line 879
    :cond_18
    if-nez v8, :cond_19

    const/4 v0, 0x0

    return-object v0

    .line 882
    :cond_19
    const/4 v0, 0x0

    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->hasCloseVerb(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1a

    iget-object v2, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v5, 0x3fed70a3d70a3d71L    # 0.92

    cmpg-double v2, v2, v5

    if-gez v2, :cond_1a

    return-object v0

    .line 883
    :cond_1a
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->closeVerbIndex(Ljava/lang/String;)I

    move-result v0

    .line 884
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->openVerbIndex(Ljava/lang/String;)I

    move-result v2

    .line 885
    if-le v2, v0, :cond_1b

    if-ltz v2, :cond_1b

    const/4 v0, 0x0

    return-object v0

    .line 886
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v2, v18

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->command:Ljava/lang/String;

    .line 887
    const-string v0, "close"

    iput-object v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    .line 888
    iput-object v7, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->understood:Ljava/lang/String;

    .line 889
    invoke-static/range {p1 .. p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->storedForm(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->returnForm:Ljava/lang/String;

    .line 890
    return-object v8

    .line 828
    :cond_1c
    :goto_b
    const/4 v0, 0x0

    return-object v0

    .line 812
    :cond_1d
    move-object v0, v3

    goto :goto_c

    .line 811
    :cond_1e
    move-object v0, v3

    .line 812
    :goto_c
    return-object v0
.end method

.method private static scoreEntry(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;
    .locals 21

    invoke-static/range {p0 .. p1}, Lcom/ousha/voiceaccess/fix/Fix111;->skipEntry(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Z

    move-result v0

    if-eqz v0, :fix111_entry_cont

    const/4 v0, 0x0

    return-object v0

    :fix111_entry_cont
    .line 723
    move-object/from16 v0, p1

    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 724
    const-string v2, "CLOSE:"

    const-string v3, "ACTION:"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 725
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    move v6, v4

    goto :goto_0

    :cond_0
    move v6, v5

    .line 728
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->closeVerbIndex(Ljava/lang/String;)I

    move-result v7

    .line 729
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->openVerbIndex(Ljava/lang/String;)I

    .line 730
    const/4 v8, 0x0

    if-eqz v6, :cond_1

    if-ltz v7, :cond_1

    return-object v8

    .line 731
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2

    const-string v6, ""

    goto :goto_1

    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v6

    .line 732
    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    move-object v7, v8

    goto :goto_2

    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v9, "\\s+"

    invoke-virtual {v7, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 733
    :goto_2
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 734
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 735
    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 736
    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 737
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_5

    .line 738
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 739
    if-nez v12, :cond_4

    goto :goto_3

    .line 740
    :cond_4
    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v10, v13}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 741
    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v10, v12}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 742
    goto :goto_3

    .line 744
    :cond_5
    const-string v11, "ACTION:BACK"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 745
    const/4 v1, 0x4

    new-array v11, v1, [Ljava/lang/String;

    const-string v12, "\u0627\u0631\u062c\u0639\u0644\u0644\u062e\u0645\u0633"

    aput-object v12, v11, v5

    const-string v12, "\u0627\u0631\u062c\u0639\u0644\u0644\u062e\u0645\u0641"

    aput-object v12, v11, v4

    const/4 v4, 0x2

    const-string v12, "\u0631\u062c\u0639\u062e\u0645\u0633"

    aput-object v12, v11, v4

    const/4 v4, 0x3

    const-string v12, "\u0627\u0631\u062c\u0639\u062e\u0645\u0633"

    aput-object v12, v11, v4

    :goto_4
    if-ge v5, v1, :cond_6

    aget-object v4, v11, v5

    .line 746
    invoke-static {v9, v10, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->addCandidateForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 745
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 748
    :cond_6
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputs(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 749
    nop

    .line 750
    nop

    .line 751
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v8

    move-object v9, v5

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 752
    invoke-static {v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->variants(Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 753
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_7
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 754
    invoke-static {v15, v13, v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v12

    .line 755
    move-object/from16 v17, v4

    new-instance v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;

    invoke-direct {v4, v8}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;-><init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate-IA;)V

    .line 756
    iput-object v0, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 757
    iput-object v12, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    .line 758
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v8

    iput v8, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    .line 759
    if-eqz v5, :cond_8

    move-object v8, v13

    move-object/from16 v18, v14

    iget-wide v13, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    move-object/from16 v19, v4

    iget-object v4, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v20, v5

    iget-wide v4, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v4, v13, v4

    if-lez v4, :cond_7

    goto :goto_8

    :cond_7
    move-object/from16 v5, v20

    goto :goto_9

    :cond_8
    move-object/from16 v19, v4

    move-object v8, v13

    move-object/from16 v18, v14

    :goto_8
    move-object/from16 v5, v19

    .line 760
    :goto_9
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v13, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v14, 0x5

    add-int/2addr v13, v14

    if-gt v4, v13, :cond_a

    if-eqz v9, :cond_9

    iget-wide v12, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v4, v9, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v14, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v4, v12, v14

    if-lez v4, :cond_a

    .line 762
    :cond_9
    move-object/from16 v9, v19

    .line 764
    :cond_a
    move-object v13, v8

    move-object/from16 v4, v17

    move-object/from16 v14, v18

    const/4 v8, 0x0

    goto :goto_7

    .line 765
    :cond_b
    move-object/from16 v17, v4

    move-object/from16 v20, v5

    const/4 v8, 0x0

    goto :goto_6

    .line 766
    :cond_c
    move-object/from16 v17, v4

    const/4 v8, 0x0

    goto/16 :goto_5

    .line 767
    :cond_d
    if-eqz v5, :cond_e

    iget v4, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    iget-object v8, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v8, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v11, 0x5

    add-int/2addr v8, v11

    if-le v4, v8, :cond_e

    if-eqz v9, :cond_e

    .line 768
    move-object v5, v9

    .line 774
    :cond_e
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v8, 0x5

    if-lt v4, v8, :cond_15

    if-eqz v5, :cond_f

    iget-object v4, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v8, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v11, 0x3fed70a3d70a3d71L    # 0.92

    cmpg-double v4, v8, v11

    if-gez v4, :cond_15

    .line 775
    :cond_f
    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 776
    const/16 v8, 0x100

    invoke-static {v4, v8}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->expectedFor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_15

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 777
    invoke-virtual {v10, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10

    goto :goto_a

    .line 778
    :cond_10
    invoke-static {v4, v9}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->variantPenalty(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v11

    .line 779
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 780
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v17

    move-object/from16 v18, v1

    const/16 v16, 0x5

    add-int/lit8 v1, v17, 0x5

    if-le v15, v1, :cond_11

    move-object/from16 v1, v18

    goto :goto_b

    .line 781
    :cond_11
    invoke-static {v14, v9, v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v1

    .line 782
    move-object v15, v7

    move-object/from16 p0, v8

    iget-wide v7, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v7, v11

    iput-wide v7, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 783
    if-eqz v5, :cond_13

    iget-wide v7, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    move-object/from16 v17, v4

    iget-object v4, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v19, v5

    iget-wide v4, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v4, v7, v4

    if-lez v4, :cond_12

    goto :goto_c

    :cond_12
    move-object/from16 v5, v19

    goto :goto_d

    :cond_13
    move-object/from16 v17, v4

    .line 784
    :goto_c
    new-instance v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;-><init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate-IA;)V

    .line 785
    iput-object v0, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    iput-object v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v1

    iput v1, v4, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->inputLen:I

    .line 786
    move-object v5, v4

    .line 788
    :goto_d
    move-object/from16 v8, p0

    move-object v7, v15

    move-object/from16 v4, v17

    move-object/from16 v1, v18

    goto :goto_b

    .line 789
    :cond_14
    move-object/from16 v18, v1

    move-object/from16 v17, v4

    move-object/from16 v19, v5

    move-object v15, v7

    move-object/from16 p0, v8

    const/16 v16, 0x5

    goto/16 :goto_a

    .line 791
    :cond_15
    if-nez v5, :cond_16

    const/4 v0, 0x0

    return-object v0

    .line 792
    :cond_16
    invoke-virtual/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 793
    if-eqz v1, :cond_18

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_17

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 794
    :cond_17
    iput-object v1, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->command:Ljava/lang/String;

    .line 795
    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->kindOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    goto :goto_e

    .line 797
    :cond_18
    iput-object v6, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->command:Ljava/lang/String;

    .line 798
    const-string v1, "taught"

    iput-object v1, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->kind:Ljava/lang/String;

    .line 800
    :goto_e
    invoke-static/range {p1 .. p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->storedForm(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->returnForm:Ljava/lang/String;

    .line 801
    return-object v5
.end method

.method private static scorePhrases(Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;
    .locals 24

    invoke-static {}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->begin()V

    .line 922
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 923
    :cond_0
    nop

    .line 924
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->PHRASES:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v3, 0x0

    move-object v5, v2

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_a

    aget-object v6, v0, v4

    .line 925
    aget-object v7, v6, v3

    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 928
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, 0x6

    if-le v8, v9, :cond_1

    goto/16 :goto_3

    .line 929
    :cond_1
    aget-object v8, v6, v3

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    const-string v9, "\\s+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v18

    .line 930
    const/4 v13, 0x0

    const-wide/high16 v14, 0x3fd0000000000000L    # 0.25

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    move-object/from16 v8, p0

    move-object v9, v7

    move-object/from16 v10, v18

    invoke-static/range {v8 .. v15}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v8

    .line 931
    const/4 v9, 0x1

    aget-object v10, v6, v9

    invoke-static {v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isKeyPhrase(Ljava/lang/String;)Z

    move-result v10

    const-wide v19, 0x3fa999999999999aL    # 0.05

    if-eqz v10, :cond_5

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x5

    if-lt v10, v11, :cond_5

    iget-wide v10, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v12, 0x3fdccccccccccccdL    # 0.45

    cmpl-double v10, v10, v12

    if-ltz v10, :cond_5

    iget-wide v10, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v12, 0x3fee666666666666L    # 0.95

    cmpg-double v10, v10, v12

    if-gez v10, :cond_5

    const/4 v10, 0x1

    aget-object v10, v6, v10

    iget-wide v11, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    invoke-static {v10, v11, v12}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->shouldScan(Ljava/lang/String;D)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 932
    const/16 v10, 0x80

    invoke-static {v7, v10}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->expectedFor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_1
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Ljava/lang/String;

    .line 933
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v11

    add-int/lit8 v11, v11, 0x6

    if-le v10, v11, :cond_2

    goto :goto_1

    .line 934
    :cond_2
    const/16 v16, 0x0

    const-wide/high16 v22, 0x3fd0000000000000L    # 0.25

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    move-object/from16 v10, p0

    move-object v11, v15

    move-object/from16 v12, v18

    move-object v9, v15

    move/from16 v15, v16

    move-wide/from16 v16, v22

    invoke-static/range {v10 .. v17}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v10

    .line 936
    iget-wide v11, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    sub-double v11, v11, v19

    iget-wide v13, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v11, v11, v13

    if-lez v11, :cond_3

    iget-wide v11, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    sub-double v11, v11, v19

    iput-wide v11, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 937
    :cond_3
    iget-wide v11, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    invoke-static {v7, v9}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->variantPenalty(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v13

    sub-double/2addr v11, v13

    iput-wide v11, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 938
    iget-wide v11, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v13, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v9, v11, v13

    if-lez v9, :cond_4

    move-object v8, v10

    .line 939
    :cond_4
    const/4 v9, 0x1

    goto :goto_1

    .line 943
    :cond_5
    iget-wide v11, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    invoke-static {v11, v12}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->record(D)V

    iget-wide v9, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    sub-double v9, v9, v19

    iget-wide v11, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v9, v9, v11

    if-lez v9, :cond_6

    iget-wide v9, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    sub-double v9, v9, v19

    iput-wide v9, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 944
    :cond_6
    if-eqz v5, :cond_7

    iget-wide v9, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v11, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v11, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v9, v9, v11

    if-lez v9, :cond_9

    .line 945
    :cond_7
    new-instance v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;

    invoke-direct {v5, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;-><init>(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit-IA;)V

    .line 946
    iput-object v7, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->phrase:Ljava/lang/String;

    .line 947
    aget-object v7, v6, v3

    iput-object v7, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->clean:Ljava/lang/String;

    .line 948
    const/4 v7, 0x1

    aget-object v9, v6, v7

    iput-object v9, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->code:Ljava/lang/String;

    .line 949
    aget-object v6, v6, v7

    const-string v7, "ACTION:CALL_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v6, "call"

    goto :goto_2

    :cond_8
    const-string v6, "phrase"

    :goto_2
    iput-object v6, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->kind:Ljava/lang/String;

    .line 950
    iput-object v8, v5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    .line 924
    :cond_9
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 953
    :cond_a
    return-object v5
.end method

.method private static setLast(Ljava/lang/String;DDI)V
    .locals 0

    .line 1050
    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 1051
    sput-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 1052
    sput-wide p3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 1053
    sput p5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastWindowEnd:I

    .line 1054
    return-void
.end method

.method public static setUnderstood(Ljava/lang/String;)V
    .locals 2

    .line 1034
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1035
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstood:Ljava/lang/String;

    .line 1036
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstoodAtMs:J

    .line 1038
    :cond_0
    return-void
.end method

.method private static storedForm(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Ljava/lang/String;
    .locals 3

    .line 704
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 705
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 706
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 707
    :cond_0
    goto :goto_0

    .line 709
    :cond_1
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string p0, ""

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stripEcho(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 176
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 177
    :cond_0
    nop

    .line 178
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_7

    .line 179
    nop

    .line 180
    sget-object v3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->ECHO_PREFIXES:[Ljava/lang/String;

    array-length v4, v3

    move v5, v0

    :goto_1
    const/4 v6, 0x1

    if-ge v5, v4, :cond_2

    aget-object v7, v3, v5

    .line 181
    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 182
    invoke-virtual {p0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v2

    if-le v8, v9, :cond_1

    .line 183
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 184
    nop

    .line 185
    move v3, v6

    goto :goto_2

    .line 180
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move v3, v0

    .line 188
    :goto_2
    if-nez v3, :cond_3

    .line 192
    const-string v4, "\u062a\u0627\u0646\u064a"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 193
    if-ltz v4, :cond_3

    const/4 v5, 0x7

    if-gt v4, v5, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v7, v4, 0x7

    if-le v5, v7, :cond_3

    .line 194
    add-int/lit8 v4, v4, 0x4

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 195
    move v3, v6

    .line 198
    :cond_3
    if-nez v3, :cond_5

    .line 201
    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/String;

    const-string v7, "\u062c\u0627\u0647\u0632"

    aput-object v7, v5, v0

    const-string v7, "\u0634\u0627\u0647\u0632"

    aput-object v7, v5, v6

    const-string v7, "\u062c\u0627\u062a\u0632"

    aput-object v7, v5, v2

    move v7, v0

    :goto_3
    if-ge v7, v4, :cond_5

    aget-object v8, v5, v7

    .line 202
    invoke-virtual {p0, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    .line 203
    if-lez v9, :cond_4

    if-gt v9, v4, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v11, v9

    add-int/2addr v11, v2

    if-le v10, v11, :cond_4

    .line 204
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v9, v2

    invoke-virtual {p0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 205
    nop

    .line 206
    goto :goto_4

    .line 201
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 210
    :cond_5
    move v6, v3

    :goto_4
    if-nez v6, :cond_6

    goto :goto_5

    .line 178
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 212
    :cond_7
    :goto_5
    return-object p0
.end method

.method public static stripOpen(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 147
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 148
    :cond_0
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->OPEN_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 149
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, 0x2

    if-le v4, v5, :cond_1

    .line 150
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 148
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 153
    :cond_2
    return-object p0
.end method

.method private static stripWake(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 157
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 160
    :cond_0
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->WAKE_PREFIXES:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 161
    new-instance v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 162
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 163
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 164
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, 0x2

    if-le v4, v5, :cond_2

    .line 165
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 166
    const-string v4, "\u0627\u0646"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "\u064a\u0646"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "\u0627\u062a"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 167
    const-string v4, "\u062a"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "\u0644\u0627\u0646"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 168
    :cond_1
    return-object v3

    .line 162
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 171
    :cond_3
    return-object p0
.end method

.method private static taughtBeatsBuiltIn(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z
    .locals 5

    invoke-static/range {p0 .. p2}, Lcom/ousha/voiceaccess/fix/Fix111;->taughtBeatsBuiltIn(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 990
    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 991
    :cond_0
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v1

    .line 992
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    const-string v3, "WAKE_"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 993
    iget-object p0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide p0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v3, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double p0, p0, v3

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    return v0

    .line 995
    :cond_2
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p1

    .line 996
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x6

    if-lt v1, v3, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 997
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    int-to-double v3, p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    int-to-double p1, p1

    div-double/2addr v3, p1

    const-wide p1, 0x3fe6666666666666L    # 0.7

    cmpl-double p1, v3, p1

    if-ltz p1, :cond_4

    .line 998
    iget-object p0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide p0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v3, 0x3fed70a3d70a3d71L    # 0.92

    cmpl-double p0, p0, v3

    if-ltz p0, :cond_3

    goto :goto_1

    :cond_3
    move v0, v2

    :goto_1
    return v0

    .line 1000
    :cond_4
    return v0
.end method

.method public static teachStatus(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 265
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 266
    :goto_0
    const/4 v0, 0x3

    const-string v1, "\u0633\u0645\u0639\u062a\u0647\u0627 \u0643\u062f\u0647: "

    if-ge p1, v0, :cond_1

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u2014 \u062a\u0633\u062c\u064a\u0644\u0629 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0645\u0646 3. \u0633\u062c\u0651\u0644 \u062a\u0627\u0646\u064a \u0639\u0634\u0627\u0646 \u0627\u0644\u0628\u0631\u0646\u0627\u0645\u062c \u064a\u0641\u0647\u0645\u0643 \u0641\u064a \u0643\u0644 \u0627\u0644\u0638\u0631\u0648\u0641\u060c \u0648\u0644\u0648 \u063a\u0644\u0637 \u0633\u062c\u0651\u0644 \u0645\u0646 \u062c\u062f\u064a\u062f"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 270
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u2014 \u0627\u062a\u0633\u062c\u0651\u0644 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0635\u064a\u063a\u0629. \u0644\u0648 \u063a\u0644\u0637 \u0633\u062c\u0651\u0644 \u062a\u0627\u0646\u064a\u060c \u0648\u0644\u0648 \u0635\u062d \u062f\u0648\u0633 \u062d\u0641\u0638"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static variantPenalty(Ljava/lang/String;Ljava/lang/String;)D
    .locals 13

    .line 81
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 82
    add-int/lit8 v2, v1, 0x1

    new-array v3, v2, [I

    .line 83
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-gt v5, v1, :cond_0

    aput v5, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 84
    :cond_0
    const/4 v5, 0x1

    move v6, v5

    :goto_1
    if-gt v6, v0, :cond_3

    .line 85
    new-array v7, v2, [I

    .line 86
    aput v6, v7, v4

    .line 87
    move v8, v5

    :goto_2
    if-gt v8, v1, :cond_2

    .line 88
    aget v9, v3, v8

    add-int/2addr v9, v5

    add-int/lit8 v10, v8, -0x1

    aget v11, v7, v10

    add-int/2addr v11, v5

    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    aget v11, v3, v10

    .line 89
    add-int/lit8 v12, v6, -0x1

    invoke-virtual {p0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v12, v10, :cond_1

    move v10, v4

    goto :goto_3

    :cond_1
    move v10, v5

    :goto_3
    add-int/2addr v11, v10

    .line 88
    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    aput v9, v7, v8

    .line 87
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 91
    :cond_2
    nop

    .line 84
    add-int/lit8 v6, v6, 0x1

    move-object v3, v7

    goto :goto_1

    .line 93
    :cond_3
    aget p0, v3, v1

    int-to-double p0, p0

    const-wide v0, 0x3fa47ae147ae147bL    # 0.04

    mul-double/2addr p0, v0

    const-wide v0, 0x3fb999999999999aL    # 0.1

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static wakeMatch(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 6

    .line 613
    if-nez p0, :cond_0

    const-string p0, ""

    .line 612
    :cond_0
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 614
    nop

    .line 615
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->learned(Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "WAKE_BATAL"

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 616
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v1

    .line 617
    :cond_1
    goto :goto_0

    .line 618
    :cond_2
    invoke-static {p0, v1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreWake(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object p1

    .line 619
    iget-wide v1, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide/high16 v4, 0x3fe8000000000000L    # 0.75

    cmpl-double v1, v1, v4

    if-ltz v1, :cond_3

    .line 620
    iget-object v0, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    iget-wide v1, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 621
    invoke-static {v1, v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->fmt(D)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "route decoded="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " action=WAKE_BATAL form="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " reason=wake-flex-flush score="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 620
    const-string v0, "SoutakFix"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    new-instance p0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v0, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    iget-object p1, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-direct {p0, v3, v0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object p0

    .line 624
    :cond_3
    return-object v0
.end method
