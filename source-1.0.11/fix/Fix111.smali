.class public final Lcom/ousha/voiceaccess/fix/Fix111;
.super Ljava/lang/Object;
.source "Fix111.java"


# static fields
.field private static final CLOSE_PREFIXES:[Ljava/lang/String;

.field private static final OPEN_PREFIXES:[Ljava/lang/String;

.field private static final RADAR_FORMS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SoutakFix"

.field private static final WAKE_PREFIXES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 17
    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u064a\u0627\u0631\u0627\u062f\u0627\u0631"

    aput-object v3, v1, v2

    const-string v4, "\u064a\u0627\u0631\u0627\u062f\u0631"

    const/4 v5, 0x1

    aput-object v4, v1, v5

    const-string v4, "\u064a\u0627\u0631\u0627\u062f\u0627"

    const/4 v6, 0x2

    aput-object v4, v1, v6

    const-string v4, "\u064a\u0627\u0644\u0627\u062f\u0627\u0631"

    const/4 v7, 0x3

    aput-object v4, v1, v7

    const-string v4, "\u064a\u0631\u0627\u062f\u0627\u0631"

    const/4 v8, 0x4

    aput-object v4, v1, v8

    const-string v4, "\u064a\u0627\u0631\u0627\u062f\u0627\u0631\u0631"

    const/4 v9, 0x5

    aput-object v4, v1, v9

    sput-object v1, Lcom/ousha/voiceaccess/fix/Fix111;->RADAR_FORMS:[Ljava/lang/String;

    .line 19
    new-array v1, v8, [Ljava/lang/String;

    const-string v4, "\u0627\u0641\u062a\u062d"

    aput-object v4, v1, v2

    const-string v4, "\u0621\u0641\u062a\u062d"

    aput-object v4, v1, v5

    const-string v4, "\u0646\u0641\u062a\u062d"

    aput-object v4, v1, v6

    const-string v4, "\u0641\u062a\u062d"

    aput-object v4, v1, v7

    sput-object v1, Lcom/ousha/voiceaccess/fix/Fix111;->OPEN_PREFIXES:[Ljava/lang/String;

    .line 20
    const/16 v1, 0x9

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "\u0627\u0642\u0641\u0644"

    aput-object v4, v1, v2

    const-string v4, "\u0621\u0642\u0641\u0644"

    aput-object v4, v1, v5

    const-string v4, "\u0646\u0642\u0641\u0644"

    aput-object v4, v1, v6

    const-string v4, "\u0642\u0641\u0644"

    aput-object v4, v1, v7

    const-string v4, "\u0627\u063a\u0644\u0642"

    aput-object v4, v1, v8

    const-string v4, "\u0621\u063a\u0644\u0642"

    aput-object v4, v1, v9

    const-string v4, "\u063a\u0644\u0642"

    aput-object v4, v1, v0

    const-string v4, "\u062a\u063a\u0644\u0642"

    const/4 v10, 0x7

    aput-object v4, v1, v10

    const/16 v4, 0x8

    const-string v11, "\u0627\u0643\u0641\u0644"

    aput-object v11, v1, v4

    sput-object v1, Lcom/ousha/voiceaccess/fix/Fix111;->CLOSE_PREFIXES:[Ljava/lang/String;

    .line 22
    new-array v1, v10, [Ljava/lang/String;

    const-string v4, "\u064a\u0627\u0628\u0637\u0644"

    aput-object v4, v1, v2

    const-string v2, "\u064a\u0627\u0628\u0637\u0631"

    aput-object v2, v1, v5

    const-string v2, "\u064a\u0627\u0628\u0637\u0646"

    aput-object v2, v1, v6

    const-string v2, "\u064a\u0627\u0628\u062a"

    aput-object v2, v1, v7

    const-string v2, "\u064a\u0627\u0628\u0637"

    aput-object v2, v1, v8

    aput-object v3, v1, v9

    const-string v2, "\u064a\u0645\u064a\u0648\u0633"

    aput-object v2, v1, v0

    sput-object v1, Lcom/ousha/voiceaccess/fix/Fix111;->WAKE_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addCloseForms(Ljava/util/List;Ljava/util/HashSet;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;",
            ")V"
        }
    .end annotation

    .line 83
    if-eqz p0, :cond_1be

    if-eqz p1, :cond_1be

    if-nez p2, :cond_8

    goto/16 :goto_1be

    .line 84
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 85
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_16

    const-string v1, ""

    goto :goto_1a

    :cond_16
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v1

    :goto_1a
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2a

    invoke-virtual {p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 87
    :cond_2a
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2e
    :goto_2e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1bd

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 88
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_43

    goto :goto_2e

    .line 89
    :cond_43
    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    sget-object v1, Lcom/ousha/voiceaccess/fix/Fix111;->CLOSE_PREFIXES:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/fix/Fix111;->stripVerb(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 92
    const-string v2, "\u0642\u0641\u0644"

    const-string v3, "\u0627\u0642\u0641\u0644"

    if-eqz v1, :cond_7f

    .line 93
    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 96
    goto :goto_c7

    .line 98
    :cond_7f
    sget-object v1, Lcom/ousha/voiceaccess/fix/Fix111;->OPEN_PREFIXES:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ousha/voiceaccess/fix/Fix111;->stripVerb(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 99
    if-eqz v1, :cond_88

    move-object v0, v1

    .line 100
    :cond_88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 101
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0641\u0644"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    move-object v1, v0

    .line 105
    :goto_c7
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-lt v0, v4, :cond_10b

    .line 106
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 107
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 109
    :cond_10b
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v4, 0x6

    if-lt v0, v4, :cond_1bb

    .line 110
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 111
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 112
    const/4 v0, 0x0

    :goto_14f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_1bb

    .line 113
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 114
    const/16 v6, 0x633

    if-eq v4, v6, :cond_161

    const/16 v6, 0x635

    if-ne v4, v6, :cond_1b8

    .line 115
    :cond_161
    invoke-virtual {v1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v6, v0, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 116
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, p1, v6}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 117
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, p1, v4}, Lcom/ousha/voiceaccess/fix/Fix111;->addForm(Ljava/util/List;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 112
    :cond_1b8
    add-int/lit8 v0, v0, 0x1

    goto :goto_14f

    .line 121
    :cond_1bb
    goto/16 :goto_2e

    .line 122
    :cond_1bd
    return-void

    .line 83
    :cond_1be
    :goto_1be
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

    .line 78
    if-eqz p2, :cond_12

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_12

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    :cond_12
    return-void
.end method

.method public static earlyTaughtCloseOk()Z
    .registers 9

    .line 299
    sget-object v0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 300
    sget-wide v1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 301
    sget-wide v3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 302
    const-string v5, "close"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-wide v7, 0x3fe6666666666666L    # 0.7

    if-eqz v0, :cond_25

    cmpl-double v0, v1, v7

    if-ltz v0, :cond_23

    const-wide v0, 0x3fe3333333333333L    # 0.6

    cmpl-double v2, v3, v0

    if-ltz v2, :cond_23

    goto :goto_24

    :cond_23
    const/4 v5, 0x0

    :goto_24
    return v5

    .line 303
    :cond_25
    cmpl-double v0, v1, v7

    if-ltz v0, :cond_33

    const-wide v0, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double v2, v3, v0

    if-ltz v2, :cond_33

    goto :goto_34

    :cond_33
    const/4 v5, 0x0

    :goto_34
    return v5
.end method

.method private static hasCloseVerb(Ljava/lang/String;)Z
    .registers 8

    .line 180
    sget-object v0, Lcom/ousha/voiceaccess/fix/Fix111;->CLOSE_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    const/16 v4, 0x8

    const/4 v5, 0x1

    if-ge v3, v1, :cond_1c

    aget-object v6, v0, v3

    .line 181
    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 182
    if-ltz v6, :cond_19

    if-gt v6, v4, :cond_19

    return v5

    .line 180
    :cond_19
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 184
    :cond_1c
    const-string v0, "\u0641\u0644\u0639\u0644\u064a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 185
    if-ltz v0, :cond_27

    if-gt v0, v4, :cond_27

    return v5

    .line 186
    :cond_27
    const-string v0, "\u0641\u0644"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x6

    if-le p0, v0, :cond_37

    const/4 v2, 0x1

    :cond_37
    return v2
.end method

.method public static mergeForms(Lcom/ousha/voiceaccess/data/TaughtStore;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ousha/voiceaccess/data/TaughtStore;",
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

    .line 263
    if-eqz p0, :cond_af

    if-eqz p1, :cond_af

    if-eqz p2, :cond_af

    if-nez p3, :cond_a

    goto/16 :goto_af

    .line 264
    :cond_a
    :try_start_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 266
    invoke-virtual {p0}, Lcom/ousha/voiceaccess/data/TaughtStore;->queryRows()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;

    .line 267
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_35

    const-string v4, ""

    goto :goto_3d

    :cond_35
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getLabel()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    :goto_3d
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    .line 268
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7d

    .line 269
    invoke-virtual {v2}, Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;->getForms()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 270
    if-eqz v3, :cond_7c

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7c

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7c

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    :cond_7c
    goto :goto_5b

    .line 273
    :cond_7d
    goto :goto_1c

    .line 274
    :cond_7e
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_82
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 275
    if-eqz p1, :cond_a3

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a3

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a3

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    :cond_a3
    goto :goto_82

    .line 277
    :cond_a4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a8} :catch_ad

    if-eqz p0, :cond_ab

    goto :goto_ac

    :cond_ab
    move-object p3, v0

    :goto_ac
    return-object p3

    .line 278
    :catch_ad
    move-exception p0

    .line 279
    return-object p3

    .line 263
    :cond_af
    :goto_af
    return-object p3
.end method

.method public static onUpgradeSafe(Landroid/database/sqlite/SQLiteDatabase;II)V
    .registers 4

    .line 285
    const-string v0, "CREATE TABLE IF NOT EXISTS alias (id INTEGER PRIMARY KEY AUTOINCREMENT, label TEXT NOT NULL, packageName TEXT NOT NULL, forms TEXT NOT NULL, useCount INTEGER NOT NULL DEFAULT 0)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 289
    :try_start_5
    const-string v0, "ALTER TABLE alias ADD COLUMN useCount INTEGER NOT NULL DEFAULT 0"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_b

    .line 292
    goto :goto_c

    .line 290
    :catch_b
    move-exception p0

    .line 293
    :goto_c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "taught store upgrade "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "->"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " rows preserved"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SoutakFix"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return-void
.end method

.method public static preChoose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .registers 22

    .line 205
    const/4 v1, 0x0

    if-eqz p2, :cond_195

    if-nez p1, :cond_7

    goto/16 :goto_195

    .line 206
    :cond_7
    const-string v0, ""

    if-nez p0, :cond_d

    move-object v2, v0

    goto :goto_f

    :cond_d
    move-object/from16 v2, p0

    :goto_f
    :try_start_f
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 207
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isEchoOnly(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    return-object v1

    .line 208
    :cond_1a
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/Fix111;->stripWake(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->stripEcho(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 209
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->isEchoOnly(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2d

    return-object v1

    .line 210
    :cond_2d
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    .line 211
    invoke-virtual/range {p2 .. p2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v4

    .line 212
    if-eqz v3, :cond_192

    if-nez v4, :cond_3b

    goto/16 :goto_192

    .line 213
    :cond_3b
    invoke-interface/range {p1 .. p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedProvider;->learnedForms()Ljava/util/List;

    move-result-object v5

    .line 214
    if-nez v5, :cond_42

    return-object v1

    .line 215
    :cond_42
    nop

    .line 216
    nop

    .line 217
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v6, v1

    move-object v7, v6

    :goto_4a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_4e} :catch_193

    const-string v9, "WAKE_BATAL"

    if-eqz v8, :cond_73

    :try_start_52
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 218
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_67

    .line 219
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getForms()Ljava/util/List;

    move-result-object v6

    goto :goto_72

    .line 220
    :cond_67
    invoke-virtual {v8}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_6f} :catch_193

    if-eqz v9, :cond_72

    .line 221
    move-object v7, v8

    .line 223
    :cond_72
    :goto_72
    goto :goto_4a

    .line 225
    :cond_73
    const-string v3, "route decoded="

    const-string v5, "SoutakFix"

    if-eqz v6, :cond_dd

    :try_start_79
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, 0x6

    if-gt v8, v10, :cond_dd

    .line 226
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_89
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_dd

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 227
    if-eqz v8, :cond_dc

    invoke-static {v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_dc

    .line 228
    const-string v10, "built-in"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v15

    const-string v16, "\u064a\u0627 \u0631\u0627\u062f\u0627\u0631"

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v10 .. v16}, Lcom/ousha/voiceaccess/fix/Fix111;->setLast(Ljava/lang/String;DDILjava/lang/String;)V

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " action=WAKE_BATAL reason=built-in-wake-learned form="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 232
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v0, v9, v4, v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 231
    return-object v0

    .line 234
    :cond_dc
    goto :goto_89

    .line 237
    :cond_dd
    if-eqz v7, :cond_191

    .line 238
    invoke-virtual {v7}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v6
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_e3} :catch_193

    .line 239
    const/4 v8, 0x1

    const-string v10, "CLOSE:"

    const/4 v11, 0x0

    if-eqz v6, :cond_107

    :try_start_e9
    const-string v12, "ACTION:"

    invoke-virtual {v6, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_107

    .line 240
    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_107

    const-string v12, "NUMBER:"

    invoke-virtual {v6, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_107

    .line 241
    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_107

    const/4 v9, 0x1

    goto :goto_108

    :cond_107
    const/4 v9, 0x0

    .line 242
    :goto_108
    invoke-virtual {v7}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_10f

    goto :goto_117

    :cond_10f
    invoke-virtual {v7}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 243
    :goto_117
    const-string v7, "\u0627\u0642\u0641\u0644"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_129

    const-string v7, "\u0627\u063a\u0644\u0642"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_128

    goto :goto_129

    :cond_128
    const/4 v8, 0x0

    .line 244
    :cond_129
    :goto_129
    if-eqz v9, :cond_191

    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/Fix111;->hasCloseVerb(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_133

    if-eqz v8, :cond_191

    .line 245
    :cond_133
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, 0x8

    if-gt v7, v8, :cond_191

    .line 246
    const-string v12, "close"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v17

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    move-object/from16 v18, v0

    invoke-static/range {v12 .. v18}, Lcom/ousha/voiceaccess/fix/Fix111;->setLast(Ljava/lang/String;DDILjava/lang/String;)V

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " action=CLOSE:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " reason=taught-close-exact form="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    new-instance v0, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 250
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {v0, v2, v4, v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;-><init>(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_190
    .catch Ljava/lang/Exception; {:try_start_e9 .. :try_end_190} :catch_193

    .line 249
    return-object v0

    .line 253
    :cond_191
    return-object v1

    .line 212
    :cond_192
    :goto_192
    return-object v1

    .line 254
    :catch_193
    move-exception v0

    .line 255
    return-object v1

    .line 205
    :cond_195
    :goto_195
    return-object v1
.end method

.method public static scoreWake(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;"
        }
    .end annotation

    .line 29
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    move-object v0, p0

    .line 30
    nop

    .line 31
    const/16 p0, 0x628

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const/4 v8, 0x0

    const/4 v1, 0x0

    if-ltz p0, :cond_4a

    .line 32
    const/16 p0, 0x637

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_28

    const/16 p0, 0x62a

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_28

    const/16 p0, 0x643

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_4a

    .line 33
    :cond_28
    sget-object p0, Lcom/ousha/voiceaccess/fix/FlexMatch;->WAKE_FORMS:[Ljava/lang/String;

    array-length v9, p0

    move-object v10, v1

    const/4 v11, 0x0

    :goto_2d
    if-ge v11, v9, :cond_49

    aget-object v1, p0, v11

    .line 34
    const/4 v5, 0x1

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const/4 v2, 0x0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v0 .. v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v1

    .line 35
    if-eqz v10, :cond_45

    iget-wide v2, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v4, v10, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v2, v4

    if-lez v6, :cond_46

    :cond_45
    move-object v10, v1

    .line 33
    :cond_46
    add-int/lit8 v11, v11, 0x1

    goto :goto_2d

    :cond_49
    move-object v1, v10

    .line 38
    :cond_4a
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v9, 0x6

    if-lt p0, v9, :cond_93

    const/16 p0, 0x631

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_93

    const/16 p0, 0x62f

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_93

    .line 39
    const-string p0, "\u064a\u0627"

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_71

    const-string p0, "\u064a\u0631"

    invoke-virtual {v0, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_93

    .line 40
    :cond_71
    sget-object p0, Lcom/ousha/voiceaccess/fix/Fix111;->RADAR_FORMS:[Ljava/lang/String;

    array-length v10, p0

    move-object v11, v1

    const/4 v12, 0x0

    :goto_76
    if-ge v12, v10, :cond_92

    aget-object v1, p0, v12

    .line 41
    const/4 v5, 0x1

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const/4 v2, 0x0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v0 .. v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v1

    .line 42
    if-eqz v11, :cond_8e

    iget-wide v2, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v4, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v2, v4

    if-lez v6, :cond_8f

    :cond_8e
    move-object v11, v1

    .line 40
    :cond_8f
    add-int/lit8 v12, v12, 0x1

    goto :goto_76

    :cond_92
    move-object v1, v11

    .line 45
    :cond_93
    if-eqz p1, :cond_d8

    .line 46
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object p1, v1

    :goto_9a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 47
    if-nez v1, :cond_a9

    goto :goto_9a

    .line 48
    :cond_a9
    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 49
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_d6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v9, :cond_c1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x5

    if-gt v2, v3, :cond_d6

    .line 50
    :cond_c1
    const/4 v5, 0x1

    const-wide/high16 v6, 0x3fd0000000000000L    # 0.25

    const/4 v2, 0x0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    invoke-static/range {v0 .. v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v1

    .line 51
    if-eqz p1, :cond_d5

    iget-wide v2, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v4, p1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v2, v4

    if-lez v6, :cond_d6

    :cond_d5
    move-object p1, v1

    .line 53
    :cond_d6
    goto :goto_9a

    .line 46
    :cond_d7
    move-object v1, p1

    .line 55
    :cond_d8
    if-nez v1, :cond_f0

    .line 56
    new-instance p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;-><init>()V

    .line 57
    sget-object p1, Lcom/ousha/voiceaccess/fix/FlexMatch;->WAKE_FORMS:[Ljava/lang/String;

    aget-object p1, p1, v8

    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    .line 58
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    .line 59
    return-object p0

    .line 61
    :cond_f0
    return-object v1
.end method

.method private static setLast(Ljava/lang/String;DDILjava/lang/String;)V
    .registers 7

    .line 191
    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastKind:Ljava/lang/String;

    .line 192
    sput-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    .line 193
    sput-wide p3, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastTail:D

    .line 194
    sput p5, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastWindowEnd:I

    .line 195
    if-eqz p6, :cond_20

    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_20

    .line 196
    invoke-virtual {p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstood:Ljava/lang/String;

    .line 197
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sput-wide p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastUnderstoodAtMs:J

    .line 199
    :cond_20
    return-void
.end method

.method public static skipEntry(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Z
    .registers 6

    .line 127
    const/4 v0, 0x0

    if-eqz p0, :cond_62

    if-nez p1, :cond_6

    goto :goto_62

    .line 128
    :cond_6
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 129
    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    const-string v3, "ACTION:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 130
    const-string v3, "CLOSE:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2f

    const-string v3, "NUMBER:"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2f

    .line 131
    const-string v3, "WAKE_BATAL"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    const/4 v1, 0x1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    .line 132
    :goto_30
    if-nez v1, :cond_33

    return v0

    .line 133
    :cond_33
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3c

    const-string p1, ""

    goto :goto_44

    :cond_3c
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 134
    :goto_44
    const-string v1, "\u0627\u0642\u0641\u0644"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_57

    const-string v1, "\u0627\u063a\u0644\u0642"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_55

    goto :goto_57

    :cond_55
    const/4 p1, 0x0

    goto :goto_58

    :cond_57
    :goto_57
    const/4 p1, 0x1

    .line 135
    :goto_58
    if-eqz p1, :cond_61

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/Fix111;->hasCloseVerb(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_61

    const/4 v0, 0x1

    :cond_61
    return v0

    .line 127
    :cond_62
    :goto_62
    return v0
.end method

.method private static stripVerb(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 66
    nop

    .line 67
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    :goto_5
    if-ge v2, v0, :cond_2f

    aget-object v4, p1, v2

    .line 68
    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 69
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x2

    if-le v5, v6, :cond_2c

    if-eqz v3, :cond_2b

    .line 70
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-le v5, v6, :cond_2c

    .line 71
    :cond_2b
    move-object v3, v4

    .line 67
    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 74
    :cond_2f
    if-nez v3, :cond_32

    goto :goto_3a

    :cond_32
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :goto_3a
    return-object v1
.end method

.method private static stripWake(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 162
    nop

    .line 163
    sget-object v0, Lcom/ousha/voiceaccess/fix/Fix111;->WAKE_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_30

    aget-object v4, v0, v3

    .line 164
    invoke-static {v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 165
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x2

    if-le v5, v6, :cond_2d

    if-eqz v2, :cond_2c

    .line 166
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-le v5, v6, :cond_2d

    .line 167
    :cond_2c
    move-object v2, v4

    .line 163
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 170
    :cond_30
    if-nez v2, :cond_33

    return-object p0

    .line 171
    :cond_33
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 172
    const-string v1, "\u0627\u0646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "\u064a\u0646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "\u0627\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    .line 173
    const-string v1, "\u062a"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "\u0644\u0627\u0646"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    goto :goto_65

    .line 176
    :cond_64
    return-object v0

    .line 174
    :cond_65
    :goto_65
    return-object p0
.end method

.method public static taughtBeatsBuiltIn(Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z
    .registers 8

    .line 142
    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    .line 143
    :cond_4
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v1

    .line 144
    const/4 v2, 0x0

    if-eqz v1, :cond_23

    const-string v3, "WAKE_"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 145
    iget-object p0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide p0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v3, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double p2, p0, v3

    if-ltz p2, :cond_21

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    return v0

    .line 147
    :cond_23
    iget-object v3, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    if-eqz v3, :cond_36

    if-eqz v1, :cond_36

    iget-object v3, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->entry:Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;

    .line 148
    invoke-virtual {v3}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 149
    return v0

    .line 151
    :cond_36
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object p1

    .line 152
    if-eqz p1, :cond_74

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x6

    if-lt v1, v3, :cond_74

    if-eqz p2, :cond_74

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_74

    .line 153
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    int-to-double v3, p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    int-to-double p1, p1

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, p1

    const-wide p1, 0x3fe6666666666666L    # 0.7

    cmpg-double v1, v3, p1

    if-ltz v1, :cond_74

    iget-object p0, p0, Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide p0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v3, 0x3fed70a3d70a3d71L    # 0.92

    cmpl-double p2, p0, v3

    if-ltz p2, :cond_73

    goto :goto_74

    .line 157
    :cond_73
    return v2

    .line 155
    :cond_74
    :goto_74
    return v0
.end method
