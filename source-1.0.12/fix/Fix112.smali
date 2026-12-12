.class public final Lcom/ousha/voiceaccess/fix/Fix112;
.super Ljava/lang/Object;
.source "Fix112.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;,
        Lcom/ousha/voiceaccess/fix/Fix112$Hit;
    }
.end annotation


# static fields
.field private static final CLOSE_NAME_PREFIXES:[Ljava/lang/String;

.field private static final CLOSE_PREFIXES:[Ljava/lang/String;

.field private static final CLOSE_VERB_ONLY:[Ljava/lang/String;

.field private static final ECHO_PREFIXES:[Ljava/lang/String;

.field private static final OPEN_NAME_PREFIXES:[Ljava/lang/String;

.field private static final OPEN_PREFIXES:[Ljava/lang/String;

.field private static final OPEN_VERB_ONLY:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field private static final WAKE_PREFIXES:[Ljava/lang/String;

.field public static volatile closePass:Z = false

.field public static volatile lastRefHit:Z = false

.field public static volatile lastRefMargin:D = 0.0

.field public static volatile lastRefScore:D = 0.0

.field public static volatile lastRefTail:D = 0.0

.field private static volatile lastRoutedAtMs:J = 0x0L

.field private static volatile lastRoutedCommand:Ljava/lang/String; = null

.field public static volatile lastSeenRaw:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .registers 24

    const/4 v0, 0x4

    .line 53
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0627\u0641\u062a\u062d"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "\u0621\u0641\u062a\u062d"

    aput-object v5, v1, v4

    const/4 v6, 0x2

    const-string v7, "\u0646\u0641\u062a\u062d"

    aput-object v7, v1, v6

    const/4 v8, 0x3

    const-string v9, "\u0641\u062a\u062d"

    aput-object v9, v1, v8

    sput-object v1, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_PREFIXES:[Ljava/lang/String;

    const/16 v1, 0x9

    .line 54
    new-array v10, v1, [Ljava/lang/String;

    const-string v11, "\u0627\u0642\u0641\u0644"

    aput-object v11, v10, v2

    const-string v12, "\u0621\u0642\u0641\u0644"

    aput-object v12, v10, v4

    const-string v13, "\u0646\u0642\u0641\u0644"

    aput-object v13, v10, v6

    const-string v14, "\u0642\u0641\u0644"

    aput-object v14, v10, v8

    const-string v15, "\u0627\u063a\u0644\u0642"

    aput-object v15, v10, v0

    const-string v16, "\u0621\u063a\u0644\u0642"

    const/16 v17, 0x5

    aput-object v16, v10, v17

    const-string v16, "\u063a\u0644\u0642"

    const/16 v18, 0x6

    aput-object v16, v10, v18

    const-string v16, "\u062a\u063a\u0644\u0642"

    const/16 v19, 0x4

    const/4 v0, 0x7

    aput-object v16, v10, v0

    const-string v16, "\u0627\u0643\u0641\u0644"

    const/16 v20, 0x9

    const/16 v1, 0x8

    aput-object v16, v10, v1

    sput-object v10, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_PREFIXES:[Ljava/lang/String;

    .line 56
    new-array v10, v0, [Ljava/lang/String;

    const-string v16, "\u064a\u0627\u0628\u0637\u0644"

    aput-object v16, v10, v2

    const-string v16, "\u064a\u0627\u0628\u0637\u0631"

    aput-object v16, v10, v4

    const-string v16, "\u064a\u0627\u0628\u0637\u0646"

    aput-object v16, v10, v6

    const-string v16, "\u064a\u0627\u0628\u062a"

    aput-object v16, v10, v8

    const-string v16, "\u064a\u0627\u0628\u0637"

    aput-object v16, v10, v19

    const-string v16, "\u064a\u0627\u0631\u0627\u062f\u0627\u0631"

    aput-object v16, v10, v17

    const-string v16, "\u064a\u0645\u064a\u0648\u0633"

    aput-object v16, v10, v18

    sput-object v10, Lcom/ousha/voiceaccess/fix/Fix112;->WAKE_PREFIXES:[Ljava/lang/String;

    const/16 v10, 0xb

    const/16 v16, 0x7

    .line 59
    new-array v0, v10, [Ljava/lang/String;

    const-string v21, "\u0627\u0641\u062a\u062d\u064a\u0627\u0648\u0627\u062f\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v21, v0, v2

    const-string v22, "\u0627\u0641\u062a\u062d\u064a\u0627\u0627\u0628\u0646\u0649"

    aput-object v22, v0, v4

    const-string v22, "\u0627\u0641\u062a\u062d\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v22, v0, v6

    const-string v22, "\u0627\u0641\u062a\u062d\u0639\u0644\u0649"

    aput-object v22, v0, v8

    aput-object v3, v0, v19

    aput-object v5, v0, v17

    aput-object v7, v0, v18

    aput-object v9, v0, v16

    const-string v22, "\u0634\u063a\u0644"

    aput-object v22, v0, v1

    const-string v22, "\u0639\u0644\u0649"

    aput-object v22, v0, v20

    const-string v22, "\u0639\u0644\u0627"

    const/16 v23, 0x0

    const/16 v2, 0xa

    aput-object v22, v0, v2

    sput-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_NAME_PREFIXES:[Ljava/lang/String;

    const/16 v0, 0xc

    .line 62
    new-array v0, v0, [Ljava/lang/String;

    const-string v22, "\u0627\u0642\u0641\u0644\u064a\u0627\u0648\u0627\u062f\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v22, v0, v23

    const-string v22, "\u0627\u0642\u0641\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v22, v0, v4

    const-string v22, "\u0627\u0642\u0641\u0644\u064a\u0627\u0627\u0628\u0646\u0649"

    aput-object v22, v0, v6

    const-string v22, "\u0627\u0642\u0641\u0644\u0639\u0644\u0649"

    aput-object v22, v0, v8

    aput-object v11, v0, v19

    aput-object v12, v0, v17

    aput-object v13, v0, v18

    const-string v22, "\u0642\u0641\u0644\u0639\u0644\u0649"

    aput-object v22, v0, v16

    aput-object v14, v0, v1

    aput-object v15, v0, v20

    const-string v22, "\u0641\u0644\u0639\u0644\u064a"

    aput-object v22, v0, v2

    const-string v22, "\u0641\u0644"

    aput-object v22, v0, v10

    sput-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_NAME_PREFIXES:[Ljava/lang/String;

    .line 144
    new-array v0, v1, [Ljava/lang/String;

    aput-object v21, v0, v23

    const-string v21, "\u0627\u0641\u062a\u062d\u064a\u0627\u0627\u0628\u0646\u0649"

    aput-object v21, v0, v4

    const-string v21, "\u0627\u0641\u062a\u062d\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v21, v0, v6

    aput-object v3, v0, v8

    aput-object v5, v0, v19

    aput-object v7, v0, v17

    aput-object v9, v0, v18

    const-string v3, "\u0634\u063a\u0644"

    aput-object v3, v0, v16

    sput-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_VERB_ONLY:[Ljava/lang/String;

    .line 147
    new-array v0, v2, [Ljava/lang/String;

    const-string v3, "\u0627\u0642\u0641\u0644\u064a\u0627\u0648\u0627\u062f\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v3, v0, v23

    const-string v3, "\u0627\u0642\u0641\u0644\u0628\u0631\u0646\u0627\u0645\u062c"

    aput-object v3, v0, v4

    const-string v3, "\u0627\u0642\u0641\u0644\u064a\u0627\u0627\u0628\u0646\u0649"

    aput-object v3, v0, v6

    aput-object v11, v0, v8

    aput-object v12, v0, v19

    aput-object v13, v0, v17

    aput-object v14, v0, v18

    aput-object v15, v0, v16

    const-string v3, "\u0641\u0644\u0639\u0644\u064a"

    aput-object v3, v0, v1

    const-string v3, "\u0641\u0644"

    aput-object v3, v0, v20

    sput-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_VERB_ONLY:[Ljava/lang/String;

    const/16 v0, 0x19

    .line 298
    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "\u064a\u062c\u0627\u0647\u0632"

    aput-object v3, v0, v23

    const-string v3, "\u062c\u0627\u0647\u0632"

    aput-object v3, v0, v4

    const-string v3, "\u062c\u0627\u062a\u0632"

    aput-object v3, v0, v6

    const-string v3, "\u064a\u0627\u062c\u0627\u0647\u0632"

    aput-object v3, v0, v8

    const-string v3, "\u0634\u0627\u0647\u0632"

    aput-object v3, v0, v19

    const-string v3, "\u062a\u062c\u0627\u0647\u0632"

    aput-object v3, v0, v17

    const-string v3, "\u062a\u0634\u0627\u0647\u0632"

    aput-object v3, v0, v18

    const-string v3, "\u064a\u0627\u0634\u0627\u0647\u0632"

    aput-object v3, v0, v16

    const-string v3, "\u062c\u0627\u0647\u0633"

    aput-object v3, v0, v1

    const-string v1, "\u0621\u064a\u0628\u062a\u062a\u0627\u0646"

    aput-object v1, v0, v20

    const-string v1, "\u064a\u0628\u062a\u062a\u0627\u0646"

    aput-object v1, v0, v2

    const-string v1, "\u0639\u064a\u062f\u062a\u0627\u0646\u064a"

    aput-object v1, v0, v10

    const/16 v1, 0xc

    const-string v2, "\u0639\u064a\u062f\u062a\u0627\u0646"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "\u064a\u0639\u062f\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "\u062a\u0621\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "\u0621\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "\u0621\u064a\u0628\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "\u064a\u0628\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "\u0628\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "\u0621\u064a\u062f\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "\u064a\u062f\u062a\u0627\u0646\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "\u0639\u064a\u062f\u062a\u0627\u062a\u064a"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "\u0645\u0627\u0641\u0647\u0645\u062a\u0634"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "\u062d\u0645\u0627\u0641\u062d\u0645\u062a\u0634"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "\u0645\u0627\u0641\u062d\u0645\u062a\u0634"

    aput-object v2, v0, v1

    sput-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->ECHO_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V
    .registers 5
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

    if-nez p2, :cond_3

    goto :goto_17

    .line 177
    :cond_3
    invoke-static {p2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 178
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_17

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_17
    :goto_17
    return-void
.end method

.method private static addVariants(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;Z)V
    .registers 12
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
            "Z)V"
        }
    .end annotation

    .line 184
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    if-lt v0, v1, :cond_13

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p2, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_13
    move-object v0, p2

    .line 185
    :goto_14
    const-string v1, "\u0642\u0641\u0644"

    const-string v3, "\u0627\u0642\u0641\u0644"

    const-string v4, "\u0627\u0641\u062a\u062d"

    if-eqz p3, :cond_ba

    .line 186
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 187
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 188
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0642\u0641\u0644 \u0639\u0644\u0649"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 189
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u063a\u0644\u0642"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 190
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0642\u0641\u0644 \u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 191
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0642\u0641\u0644 \u064a\u0627\u0627\u0628\u0646\u0649"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 192
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0642\u0641\u0644 \u064a\u0627 \u0648\u0627\u062f \u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 193
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u0642\u0641\u0644 \u0639\u0644\u0649"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    goto/16 :goto_149

    .line 196
    :cond_ba
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 197
    invoke-static {p0, p1, p2}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 198
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0641\u062a\u062d \u064a\u0627\u0627\u0628\u0646\u0649"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 199
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0641\u062a\u062d \u0639\u0644\u0649"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 200
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0639\u0644\u0649"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 201
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0641\u062a\u062d \u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 202
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0627\u0641\u062a\u062d \u064a\u0627 \u0648\u0627\u062f \u0628\u0631\u0646\u0627\u0645\u062c"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 203
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0634\u063a\u0644"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 204
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 207
    :goto_149
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v5, 0x6

    if-lt v0, v5, :cond_1b6

    const/4 v0, 0x0

    .line 208
    :goto_151
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v0, v5, :cond_1b6

    .line 209
    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x633

    if-eq v5, v6, :cond_163

    const/16 v6, 0x635

    if-ne v5, v6, :cond_1b3

    .line 211
    :cond_163
    invoke-virtual {p2, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {p2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 212
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v5, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    if-eqz p3, :cond_18c

    move-object v6, v3

    goto :goto_18d

    :cond_18c
    move-object v6, v4

    .line 213
    :goto_18d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, p1, v6}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    if-eqz p3, :cond_1b3

    .line 214
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, p1, v5}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    :cond_1b3
    add-int/lit8 v0, v0, 0x1

    goto :goto_151

    :cond_1b6
    return-void
.end method

.method public static allowInWake(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x1

    .line 565
    :try_start_1
    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/MediaAudioGuard;->allowInWake(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_5} :catch_8

    if-eqz p0, :cond_9

    return v0

    :catch_8
    nop

    :cond_9
    const/4 p0, 0x0

    if-nez p1, :cond_d

    return p0

    .line 570
    :cond_d
    const-string v1, "none"

    sget-object v2, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    return p0

    .line 571
    :cond_18
    sget-object v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 572
    sget-boolean v2, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefHit:Z

    if-nez v2, :cond_38

    const-string v2, "taught"

    .line 573
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    const-string v2, "close"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    const-string v2, "taught-exact"

    .line 574
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    goto :goto_38

    :cond_37
    return p0

    .line 576
    :cond_38
    :goto_38
    sget-wide v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    const-wide v3, 0x3feb333333333333L    # 0.85

    cmpg-double v5, v1, v3

    if-ltz v5, :cond_d4

    sget-wide v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    const-wide v3, 0x3fe3333333333333L    # 0.6

    cmpg-double v5, v1, v3

    if-gez v5, :cond_50

    goto/16 :goto_d4

    .line 577
    :cond_50
    sget-boolean v1, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefHit:Z

    if-eqz v1, :cond_60

    sget-wide v1, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefMargin:D

    const-wide v3, 0x3f9eb851eb851eb8L    # 0.03

    cmpg-double v5, v1, v3

    if-gez v5, :cond_60

    return p0

    .line 588
    :cond_60
    const-string v1, "CLOSE:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_bd

    const-string v1, "ACTION:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_bd

    const-string v1, "WAKE_"

    .line 589
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_bd

    const-string v1, "NUM_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_bd

    const-string v1, "OPEN_"

    .line 590
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_bd

    .line 592
    sget-object v1, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_VERB_ONLY:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_8c
    if-ge v3, v2, :cond_9d

    aget-object v4, v1, v3

    .line 593
    sget-object v5, Lcom/ousha/voiceaccess/fix/Fix112;->lastSeenRaw:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9a

    const/4 v1, 0x1

    goto :goto_9e

    :cond_9a
    add-int/lit8 v3, v3, 0x1

    goto :goto_8c

    :cond_9d
    const/4 v1, 0x0

    :goto_9e
    if-nez v1, :cond_ba

    .line 598
    sget-object v2, Lcom/ousha/voiceaccess/fix/Fix112;->lastSeenRaw:Ljava/lang/String;

    const-string v3, "\u0641\u062a\u062d"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 599
    sget-object v3, Lcom/ousha/voiceaccess/fix/Fix112;->lastSeenRaw:Ljava/lang/String;

    const-string v4, "\u0634\u063a\u0644"

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    if-ltz v2, :cond_b5

    if-le v2, v4, :cond_b9

    :cond_b5
    if-ltz v3, :cond_ba

    if-gt v3, v4, :cond_ba

    :cond_b9
    const/4 v1, 0x1

    :cond_ba
    if-nez v1, :cond_bd

    return p0

    .line 607
    :cond_bd
    sget-object v1, Lcom/ousha/voiceaccess/fix/Fix112;->lastRoutedCommand:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d3

    .line 608
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/ousha/voiceaccess/fix/Fix112;->lastRoutedAtMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xbb8

    cmp-long p1, v1, v3

    if-gez p1, :cond_d3

    return p0

    :cond_d3
    return v0

    :cond_d4
    :goto_d4
    return p0
.end method

.method private static baseNames(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 7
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

    .line 157
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 158
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 159
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_14

    .line 160
    invoke-interface {v2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    if-eqz p1, :cond_19

    .line 161
    invoke-interface {v2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 162
    :cond_19
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1d
    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_70

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_1d

    .line 163
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    goto :goto_1d

    .line 164
    :cond_32
    invoke-static {p1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 165
    sget-object v2, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_VERB_ONLY:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 166
    invoke-static {p1, v2, v3}, Lcom/ousha/voiceaccess/fix/Fix112;->stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_VERB_ONLY:[Ljava/lang/String;

    .line 165
    invoke-static {v2, v4, v3}, Lcom/ousha/voiceaccess/fix/Fix112;->stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    .line 167
    sget-object v3, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_NAME_PREFIXES:[Ljava/lang/String;

    const/4 v4, 0x1

    .line 168
    invoke-static {p1, v3, v4}, Lcom/ousha/voiceaccess/fix/Fix112;->stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    sget-object v3, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_NAME_PREFIXES:[Ljava/lang/String;

    .line 167
    invoke-static {p1, v3, v4}, Lcom/ousha/voiceaccess/fix/Fix112;->stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 169
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_60

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_60

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    :cond_60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v4, :cond_1d

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_70
    return-object v0
.end method

.method private static bestOver(Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;"
        }
    .end annotation

    .line 329
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Fix112;->inputs(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 331
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move-object v1, v0

    :cond_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 332
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->variants(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 333
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2e
    :goto_2e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 334
    invoke-static {v5, v3, p2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v6

    if-nez v6, :cond_41

    goto :goto_2e

    :cond_41
    if-eqz v0, :cond_4d

    .line 336
    iget-wide v7, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v9, v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v9, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v11, v7, v9

    if-lez v11, :cond_56

    .line 337
    :cond_4d
    new-instance v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    invoke-direct {v0, v6, v7}, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;-><init>(Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;I)V

    .line 339
    :cond_56
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, 0x5

    if-gt v7, v8, :cond_2e

    if-eqz v1, :cond_70

    iget-wide v7, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v9, v1, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v9, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v11, v7, v9

    if-lez v11, :cond_2e

    .line 341
    :cond_70
    new-instance v1, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-direct {v1, v6, v5}, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;-><init>(Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;I)V

    goto :goto_2e

    :cond_7a
    if-eqz v0, :cond_8d

    .line 346
    iget p0, v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->inputLen:I

    iget-object p1, v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object p1, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x5

    if-le p0, p1, :cond_8d

    if-eqz v1, :cond_8d

    return-object v1

    :cond_8d
    return-object v0
.end method

.method public static brightGate(Lcom/ousha/voiceaccess/service/SoutakService;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "package:"

    const/4 v1, 0x0

    if-eqz p0, :cond_4d

    if-nez p1, :cond_8

    goto :goto_4d

    .line 632
    :cond_8
    :try_start_8
    const-string v2, "ACTION:BRIGHT_"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_11

    return v1

    .line 633
    :cond_11
    invoke-static {p0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_18

    return v1

    .line 634
    :cond_18
    new-instance p1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 635
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/service/SoutakService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 636
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 637
    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->startActivity(Landroid/content/Intent;)V

    .line 638
    const-string p1, "\u0644\u0627\u0632\u0645 \u0635\u0644\u0627\u062d\u064a\u0629 \u062a\u0639\u062f\u064a\u0644 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645 \u2014 \u0641\u0639\u0651\u0644\u0647\u0627 \u0648\u0627\u0631\u062c\u0639 \u0642\u0648\u0644 \u0627\u0644\u0623\u0645\u0631 \u062a\u0627\u0646\u064a"

    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/service/SoutakService;->showFeedback(Ljava/lang/String;)V

    .line 639
    const-string p0, "SoutakFix"

    const-string p1, "bright gate: WRITE_SETTINGS requested, command blocked until granted"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_4b} :catch_4d

    const/4 p0, 0x1

    return p0

    :catch_4d
    :cond_4d
    :goto_4d
    return v1
.end method

.method public static closeLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "\u0627\u0642\u0641\u0644 "

    .line 274
    :try_start_2
    sget-boolean v1, Lcom/ousha/voiceaccess/fix/Fix112;->closePass:Z

    if-nez v1, :cond_7

    goto :goto_6f

    :cond_7
    const/4 v1, 0x0

    .line 275
    sput-boolean v1, Lcom/ousha/voiceaccess/fix/Fix112;->closePass:Z

    if-nez p0, :cond_d

    goto :goto_6f

    .line 277
    :cond_d
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 278
    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/Fix112;->isCloseTaught(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    return-object v1

    .line 279
    :cond_18
    const-string v2, "\u0627\u0641\u062a\u062d "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_29

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 280
    :cond_29
    const-string v2, "\u0639\u0644\u0649 "

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x4

    if-eqz v2, :cond_3a

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 281
    :cond_3a
    const-string v2, "\u0627\u0641\u062a\u062d"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 282
    :cond_4a
    const-string v2, "\u0639\u0644\u0649"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5b

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 283
    :cond_5b
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_62

    goto :goto_6f

    .line 284
    :cond_62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6f} :catch_6f

    :catch_6f
    :goto_6f
    return-object p0
.end method

.method public static expandForms(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_7e

    if-nez p2, :cond_6

    goto/16 :goto_7e

    .line 251
    :cond_6
    :try_start_6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 252
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 253
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_14

    .line 254
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_14

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 256
    :cond_36
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Fix112;->isCloseTaught(Ljava/lang/String;)Z

    move-result v1

    .line 257
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 258
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 259
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/Fix112;->baseNames(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 260
    invoke-static {v2, v3, v4, v1}, Lcom/ousha/voiceaccess/fix/Fix112;->addVariants(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;Z)V

    goto :goto_4c

    .line 262
    :cond_5c
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_60
    :goto_60
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_76

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 263
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_60

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 265
    :cond_76
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_7a} :catch_7e

    if-eqz p0, :cond_7d

    goto :goto_7e

    :cond_7d
    return-object p1

    :catch_7e
    :cond_7e
    :goto_7e
    return-object p2
.end method

.method private static expectedPass(Ljava/lang/String;Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;Ljava/lang/String;[Ljava/lang/String;Ljava/util/HashSet;)Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 356
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    if-lt v2, v3, :cond_8e

    if-eqz v0, :cond_1a

    iget-object v2, v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v4, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v6, 0x3fed70a3d70a3d71L    # 0.92

    cmpg-double v2, v4, v6

    if-gez v2, :cond_8e

    .line 357
    :cond_1a
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/Fix112;->inputs(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    const/16 v4, 0x100

    .line 358
    invoke-static {v1, v4}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->expectedFor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_28
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    move-object/from16 v6, p4

    .line 359
    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3d

    goto :goto_28

    .line 360
    :cond_3d
    invoke-static {v1, v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->variantPenalty(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v7

    .line 361
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_45
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 362
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v12, v3

    if-le v11, v12, :cond_5f

    move-object/from16 v11, p3

    goto :goto_45

    :cond_5f
    move-object/from16 v11, p3

    .line 363
    invoke-static {v10, v5, v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v12

    if-nez v12, :cond_68

    goto :goto_45

    .line 365
    :cond_68
    iget-wide v13, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v13, v7

    iput-wide v13, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    if-eqz v0, :cond_7c

    .line 366
    iget-wide v13, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v15, v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 p0, v4

    iget-wide v3, v15, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v15, v13, v3

    if-lez v15, :cond_87

    goto :goto_7e

    :cond_7c
    move-object/from16 p0, v4

    .line 367
    :goto_7e
    new-instance v0, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {v0, v12, v3}, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;-><init>(Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;I)V

    :cond_87
    move-object/from16 v4, p0

    const/4 v3, 0x5

    goto :goto_45

    :cond_8b
    move-object/from16 v11, p3

    goto :goto_28

    :cond_8e
    return-object v0
.end method

.method private static generatedForms(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5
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

    .line 222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 223
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 224
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Fix112;->isCloseTaught(Ljava/lang/String;)Z

    move-result v2

    .line 225
    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/Fix112;->baseNames(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 226
    invoke-static {v0, v1, p1, v2}, Lcom/ousha/voiceaccess/fix/Fix112;->addVariants(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;Z)V

    goto :goto_16

    :cond_26
    return-object v0
.end method

.method private static generatedFormsApp(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 5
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

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 235
    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/Fix112;->baseNames(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 v2, 0x0

    .line 236
    invoke-static {v0, v1, p1, v2}, Lcom/ousha/voiceaccess/fix/Fix112;->addVariants(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;Z)V

    const/4 v2, 0x1

    .line 237
    invoke-static {v0, v1, p1, v2}, Lcom/ousha/voiceaccess/fix/Fix112;->addVariants(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;Z)V

    goto :goto_12

    :cond_27
    return-object v0
.end method

.method private static hasCloseVerb(Ljava/lang/String;)Z
    .registers 8

    .line 88
    sget-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/16 v4, 0x8

    const/4 v5, 0x1

    if-ge v3, v1, :cond_1c

    aget-object v6, v0, v3

    .line 89
    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_19

    if-gt v6, v4, :cond_19

    return v5

    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 92
    :cond_1c
    const-string v0, "\u0641\u0644\u0639\u0644\u064a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_27

    if-gt v0, v4, :cond_27

    return v5

    .line 94
    :cond_27
    const-string v0, "\u0641\u0644"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x6

    if-le p0, v0, :cond_37

    return v5

    :cond_37
    return v2
.end method

.method private static inputs(Ljava/lang/String;)Ljava/util/List;
    .registers 9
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

    .line 304
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 305
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 306
    sget-object v1, Lcom/ousha/voiceaccess/fix/Fix112;->ECHO_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_3c

    aget-object v4, v1, v3

    .line 307
    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 308
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_39

    .line 309
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v5

    add-int/lit8 v7, v7, 0x2

    if-le v6, v7, :cond_39

    .line 310
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v5, v4

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 311
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_39

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 314
    :cond_3c
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Fix112;->stripWake(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 315
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    :cond_49
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 317
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5c

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5c

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5c
    return-object v0
.end method

.method private static isAppPkg(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_24

    .line 104
    const-string v0, "ACTION:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "CLOSE:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "NUMBER:"

    .line 105
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "WAKE_BATAL"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private static isCloseTaught(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 99
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 100
    const-string v1, "\u0627\u0642\u0641\u0644"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "\u0627\u063a\u0644\u0642"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1a

    :cond_19
    return v0

    :cond_1a
    :goto_1a
    const/4 p0, 0x1

    return p0
.end method

.method public static noteRouted(Ljava/lang/String;)V
    .registers 3

    .line 47
    sput-object p0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRoutedCommand:Ljava/lang/String;

    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRoutedAtMs:J

    return-void
.end method

.method public static onCloseRecordTap(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V
    .registers 2

    const/4 v0, 0x1

    .line 292
    sput-boolean v0, Lcom/ousha/voiceaccess/fix/Fix112;->closePass:Z

    if-eqz p0, :cond_8

    .line 293
    invoke-static {p0}, Lcom/ousha/voiceaccess/ui/TeachAppActivity;->access$onRecordTap(Lcom/ousha/voiceaccess/ui/TeachAppActivity;)V

    :cond_8
    return-void
.end method

.method public static referenceEarlyOk()Z
    .registers 5

    .line 620
    sget-boolean v0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefHit:Z

    if-eqz v0, :cond_1c

    sget-wide v0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefScore:D

    const-wide v2, 0x3feb333333333333L    # 0.85

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_1c

    sget-wide v0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefMargin:D

    const-wide v2, 0x3f9eb851eb851eb8L    # 0.03

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public static referenceMatch(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .registers 28

    const/4 v0, 0x0

    .line 396
    sput-boolean v0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefHit:Z

    const-wide/16 v1, 0x0

    .line 397
    sput-wide v1, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefScore:D

    .line 398
    sput-wide v1, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefTail:D

    .line 399
    sput-wide v1, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefMargin:D

    const/4 v3, 0x0

    if-nez p1, :cond_f

    return-object v3

    :cond_f
    if-eqz p2, :cond_39

    .line 402
    :try_start_11
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_39

    .line 403
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v4

    .line 404
    const-string v5, "WAKE_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    return-object v3

    .line 408
    :cond_24
    const-string v5, "NUM_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_34

    const-string v5, "OPEN_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_32} :catch_35

    if-eqz v4, :cond_39

    :cond_34
    return-object v3

    :catch_35
    const/16 v16, 0x0

    goto/16 :goto_3d4

    .line 410
    :cond_39
    const-string v4, ""

    if-nez p0, :cond_3f

    move-object v5, v4

    goto :goto_41

    :cond_3f
    move-object/from16 v5, p0

    :goto_41
    :try_start_41
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 411
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isEchoOnly(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4c

    return-object v3

    .line 412
    :cond_4c
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/Fix112;->stripWake(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 413
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isEchoOnly(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5f

    return-object v3

    .line 418
    :cond_5f
    sput-object v5, Lcom/ousha/voiceaccess/fix/Fix112;->lastSeenRaw:Ljava/lang/String;

    .line 419
    invoke-interface/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;->learnedForms()Ljava/util/List;

    move-result-object v6

    if-nez v6, :cond_68

    return-object v3

    .line 421
    :cond_68
    invoke-static {v5}, Lcom/ousha/voiceaccess/fix/Fix112;->hasCloseVerb(Ljava/lang/String;)Z

    move-result v7

    .line 423
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v8, v3

    move-object v9, v8

    :goto_72
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_76} :catch_35

    const-string v11, "close"

    if-eqz v10, :cond_2dc

    :try_start_7a
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-nez v10, :cond_8c

    :cond_82
    :goto_82
    move-object/from16 p2, v4

    move-object/from16 v19, v6

    move/from16 p1, v7

    const/16 v16, 0x0

    goto/16 :goto_2d0

    .line 425
    :cond_8c
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_82

    .line 426
    const-string v14, "WAKE_BATAL"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_82

    const-string v14, "NUMBER:"

    .line 427
    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_a3

    goto :goto_82

    .line 430
    :cond_a3
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_ab

    move-object v14, v4

    goto :goto_af

    :cond_ab
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v14

    .line 431
    :goto_af
    invoke-static {v14}, Lcom/ousha/voiceaccess/fix/Fix112;->isCloseTaught(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_b8

    if-nez v7, :cond_b8

    goto :goto_82

    .line 434
    :cond_b8
    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_c0} :catch_35

    if-eqz v16, :cond_c6

    move-object v0, v3

    const/16 v16, 0x0

    goto :goto_d2

    :cond_c6
    const/16 v16, 0x0

    .line 435
    :try_start_c8
    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 436
    :goto_d2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 437
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 438
    invoke-static {v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 439
    invoke-static {v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 440
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_11d

    .line 441
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_fc
    :goto_fc
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_11d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/String;

    if-eqz v18, :cond_fc

    .line 443
    invoke-static/range {v18 .. v18}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v1, v2, v12}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 445
    invoke-static/range {v18 .. v18}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripOpen(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 444
    invoke-static {v1, v2, v12}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    goto :goto_fc

    .line 449
    :cond_11d
    invoke-static {v13}, Lcom/ousha/voiceaccess/fix/Fix112;->isAppPkg(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13f

    .line 450
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/ousha/voiceaccess/fix/Fix112;->generatedFormsApp(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_12f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_13f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 451
    invoke-static {v1, v2, v12}, Lcom/ousha/voiceaccess/fix/Fix112;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    goto :goto_12f

    .line 454
    :cond_13f
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_14d

    :goto_145
    move-object/from16 p2, v4

    move-object/from16 v19, v6

    move/from16 p1, v7

    goto/16 :goto_2d0

    .line 455
    :cond_14d
    invoke-static {v5, v1, v0}, Lcom/ousha/voiceaccess/fix/Fix112;->bestOver(Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;

    move-result-object v1

    .line 456
    invoke-static {v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v1, v3, v0, v2}, Lcom/ousha/voiceaccess/fix/Fix112;->expectedPass(Ljava/lang/String;Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;Ljava/lang/String;[Ljava/lang/String;Ljava/util/HashSet;)Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;

    move-result-object v1

    if-nez v1, :cond_15c

    goto :goto_145

    .line 465
    :cond_15c
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/ousha/voiceaccess/fix/Fix112;->baseNames(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 466
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1af

    .line 467
    sget-object v3, Lcom/ousha/voiceaccess/fix/Fix112;->OPEN_NAME_PREFIXES:[Ljava/lang/String;

    const/4 v12, 0x1

    .line 468
    invoke-static {v5, v3, v12}, Lcom/ousha/voiceaccess/fix/Fix112;->stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    move-object/from16 p0, v2

    sget-object v2, Lcom/ousha/voiceaccess/fix/Fix112;->CLOSE_NAME_PREFIXES:[Ljava/lang/String;

    .line 467
    invoke-static {v3, v2, v12}, Lcom/ousha/voiceaccess/fix/Fix112;->stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    .line 471
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v18, 0x0

    :goto_17f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    move-object/from16 p0, v3

    const/4 v3, 0x0

    .line 472
    invoke-static {v2, v12, v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v12

    if-eqz v12, :cond_1a1

    move-object/from16 p1, v2

    .line 473
    iget-wide v2, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    cmpl-double v20, v2, v18

    if-lez v20, :cond_1a3

    iget-wide v2, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    move-wide/from16 v18, v2

    goto :goto_1a3

    :cond_1a1
    move-object/from16 p1, v2

    :cond_1a3
    :goto_1a3
    move-object/from16 v3, p0

    move-object/from16 v2, p1

    goto :goto_17f

    :cond_1a8
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v12, v18, v2

    if-gez v12, :cond_1af

    goto :goto_145

    .line 479
    :cond_1af
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 480
    invoke-static {v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 481
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_1df

    .line 482
    invoke-virtual {v10}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1c9
    :goto_1c9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1df

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_1c9

    .line 483
    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c9

    .line 488
    :cond_1df
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v12, 0x0

    :goto_1e5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_236

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 p0, v2

    move-object/from16 v2, v18

    check-cast v2, Ljava/lang/String;

    move-object/from16 p2, v4

    .line 489
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 490
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 491
    invoke-static {v5, v4, v0}, Lcom/ousha/voiceaccess/fix/Fix112;->bestOver(Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;

    move-result-object v4

    if-eqz v4, :cond_225

    if-eqz v3, :cond_21c

    move-object/from16 v18, v0

    .line 492
    iget-object v0, v4, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-object/from16 v19, v6

    move/from16 p1, v7

    iget-wide v6, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v0, v3, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-wide/from16 v20, v6

    iget-wide v6, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v0, v20, v6

    if-lez v0, :cond_22b

    goto :goto_222

    :cond_21c
    move-object/from16 v18, v0

    move-object/from16 v19, v6

    move/from16 p1, v7

    :goto_222
    move-object v12, v2

    move-object v3, v4

    goto :goto_22b

    :cond_225
    move-object/from16 v18, v0

    move-object/from16 v19, v6

    move/from16 p1, v7

    :cond_22b
    :goto_22b
    move-object/from16 v2, p0

    move/from16 v7, p1

    move-object/from16 v4, p2

    move-object/from16 v0, v18

    move-object/from16 v6, v19

    goto :goto_1e5

    :cond_236
    move-object/from16 p2, v4

    move-object/from16 v19, v6

    move/from16 p1, v7

    if-eqz v3, :cond_2d0

    if-nez v12, :cond_242

    goto/16 :goto_2d0

    .line 498
    :cond_242
    new-instance v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/ousha/voiceaccess/fix/Fix112$Hit;-><init>(Lcom/ousha/voiceaccess/fix/Fix112-IA;)V

    .line 499
    iput-object v10, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 500
    iget-object v1, v1, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iput-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    .line 501
    iget-object v1, v3, Lcom/ousha/voiceaccess/fix/Fix112$ScoredInput;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iput-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestStored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    .line 502
    iput-object v12, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestStoredForm:Ljava/lang/String;

    .line 503
    const-string v1, "ACTION:"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_25a
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_25a} :catch_3d4

    const-string v2, "CLOSE:"

    if-nez v1, :cond_287

    :try_start_25e
    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_265

    goto :goto_287

    :cond_265
    if-nez p1, :cond_271

    if-eqz v15, :cond_26a

    goto :goto_271

    .line 513
    :cond_26a
    iput-object v14, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->command:Ljava/lang/String;

    .line 514
    const-string v1, "taught"

    iput-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->kind:Ljava/lang/String;

    goto :goto_29f

    .line 508
    :cond_271
    :goto_271
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->command:Ljava/lang/String;

    .line 509
    iput-object v11, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->kind:Ljava/lang/String;

    goto :goto_29f

    .line 504
    :cond_287
    :goto_287
    iput-object v13, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->command:Ljava/lang/String;

    .line 505
    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_290

    goto :goto_29d

    .line 506
    :cond_290
    const-string v1, "ACTION:CALL_"

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29b

    const-string v11, "call"

    goto :goto_29d

    :cond_29b
    const-string v11, "action"

    :goto_29d
    iput-object v11, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->kind:Ljava/lang/String;

    :goto_29f
    if-eqz v8, :cond_2c4

    .line 516
    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v1, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v3, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v3, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v1, v3

    if-lez v6, :cond_2ae

    goto :goto_2c4

    .line 519
    :cond_2ae
    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    iget-object v2, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-eq v1, v2, :cond_2d0

    if-eqz v9, :cond_2c2

    iget-object v1, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v1, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v3, v9, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v3, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v1, v3

    if-lez v6, :cond_2d0

    :cond_2c2
    move-object v9, v0

    goto :goto_2d0

    :cond_2c4
    :goto_2c4
    if-eqz v8, :cond_2cd

    .line 517
    iget-object v1, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    iget-object v2, v0, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-eq v1, v2, :cond_2cd

    goto :goto_2ce

    :cond_2cd
    move-object v8, v9

    :goto_2ce
    move-object v9, v8

    move-object v8, v0

    :cond_2d0
    :goto_2d0
    move/from16 v7, p1

    move-object/from16 v4, p2

    move-object/from16 v6, v19

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_72

    :cond_2dc
    const/16 v16, 0x0

    if-eqz v8, :cond_3d1

    .line 524
    iget-object v0, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v2, 0x3fe6666666666666L    # 0.7

    cmpg-double v4, v0, v2

    if-gez v4, :cond_2ef

    goto/16 :goto_3d1

    :cond_2ef
    if-nez v9, :cond_2f6

    .line 526
    iget-object v0, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    goto :goto_2ff

    .line 527
    :cond_2f6
    iget-object v0, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v2, v9, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v0, v2

    :goto_2ff
    const-wide v2, 0x3f9eb851eb851eb8L    # 0.03

    cmpg-double v4, v0, v2

    if-gez v4, :cond_30b

    const/16 v17, 0x0

    return-object v17

    :cond_30b
    const/4 v12, 0x1

    .line 529
    sput-boolean v12, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefHit:Z

    .line 530
    iget-object v2, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sput-wide v2, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefScore:D

    .line 531
    iget-object v2, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    sput-wide v2, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefTail:D

    .line 532
    sput-wide v0, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefMargin:D

    .line 536
    iget-object v2, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestStoredForm:Ljava/lang/String;

    .line 537
    iget-object v3, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v3

    .line 538
    iget-object v4, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->kind:Ljava/lang/String;

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_349

    .line 539
    iget-object v3, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/Fix112;->isCloseTaught(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33f

    .line 540
    iget-object v3, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v3

    goto :goto_349

    :cond_33f
    iget-object v3, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/Fix112;->closeLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_349
    :goto_349
    move-object/from16 v24, v3

    .line 542
    iget-object v3, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->kind:Ljava/lang/String;

    iget-object v4, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v4, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v10, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iget-object v4, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget v4, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    move-object/from16 v18, v3

    move/from16 v23, v4

    move-wide/from16 v19, v6

    move-wide/from16 v21, v10

    invoke-static/range {v18 .. v24}, Lcom/ousha/voiceaccess/fix/Fix112;->setLast(Ljava/lang/String;DDILjava/lang/String;)V

    .line 544
    const-string v3, "SoutakFix"

    iget-object v4, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->command:Ljava/lang/String;

    iget-object v6, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v6, v6, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    if-nez v9, :cond_371

    .line 546
    const-string v9, "-"

    goto :goto_379

    :cond_371
    iget-object v9, v9, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->bestAny:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v9, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    :goto_379
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "route decoded="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, " action="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " reason=reference best="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " second="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " margin="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " form="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 544
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    iget-object v1, v8, Lcom/ousha/voiceaccess/fix/Fix112$Hit;->command:Ljava/lang/String;

    .line 549
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_3d0
    .catch Ljava/lang/Exception; {:try_start_25e .. :try_end_3d0} :catch_3d4

    return-object v0

    :cond_3d1
    :goto_3d1
    const/16 v17, 0x0

    return-object v17

    .line 551
    :catch_3d4
    :goto_3d4
    sput-boolean v16, Lcom/ousha/voiceaccess/fix/Fix112;->lastRefHit:Z

    const/16 v17, 0x0

    return-object v17
.end method

.method private static setLast(Ljava/lang/String;DDILjava/lang/String;)V
    .registers 7

    .line 110
    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 111
    sput-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 112
    sput-wide p3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 113
    sput p5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastWindowEnd:I

    if-eqz p6, :cond_20

    .line 114
    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_20

    .line 115
    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstood:Ljava/lang/String;

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstoodAtMs:J

    :cond_20
    return-void
.end method

.method private static stripNamePrefix(Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;
    .registers 9

    .line 123
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_2d

    aget-object v3, p1, v2

    .line 124
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 125
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, 0x2

    if-le v4, v5, :cond_2a

    if-eqz v1, :cond_29

    .line 126
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-le v4, v5, :cond_2a

    :cond_29
    move-object v1, v3

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2d
    if-nez v1, :cond_30

    return-object p0

    .line 131
    :cond_30
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_61

    .line 134
    const-string p1, "\u0639\u0644\u064a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x3

    const/4 v0, 0x4

    if-eqz p1, :cond_4f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-le p1, v0, :cond_4f

    .line 135
    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :cond_4f
    const-string p1, "\u0639\u0644\u0627"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_61

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-le p1, v0, :cond_61

    .line 137
    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_61
    return-object p0
.end method

.method private static stripWake(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 71
    sget-object v0, Lcom/ousha/voiceaccess/fix/Fix112;->WAKE_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_2f

    aget-object v4, v0, v3

    .line 72
    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 73
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x2

    if-le v5, v6, :cond_2c

    if-eqz v2, :cond_2b

    .line 74
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-le v5, v6, :cond_2c

    :cond_2b
    move-object v2, v4

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_2f
    if-nez v2, :cond_32

    goto :goto_64

    .line 79
    :cond_32
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 80
    const-string v1, "\u0627\u0646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    const-string v1, "\u064a\u0646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    const-string v1, "\u0627\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    const-string v1, "\u062a"

    .line 81
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    const-string v1, "\u0644\u0627\u0646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    goto :goto_64

    :cond_63
    return-object v0

    :cond_64
    :goto_64
    return-object p0
.end method
