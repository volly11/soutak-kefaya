.class public final Lcom/ousha/voiceaccess/fix/FlexMatch;
.super Ljava/lang/Object;
.source "FlexMatch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ousha/voiceaccess/fix/FlexMatch$Align;,
        Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;,
        Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;
    }
.end annotation


# static fields
.field public static final ANCHOR_CAP:D = 0.5

.field public static final ANCHOR_MIN:D = 0.6

.field private static final CONFUSIONS:[[Ljava/lang/String;

.field public static final NUMBER_FORMS:[[Ljava/lang/String;

.field public static final WAKE_FORMS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    .line 313
    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "\u064a\u0627\u0628\u0637\u0644"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\u064a\u0627\u0628\u0637\u0631"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "\u064a\u0627\u0628\u0637\u0646"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "\u064a\u0627\u0628\u062a"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "\u064a\u0627\u0628\u0637"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "\u062a\u0628\u0637\u0644"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "\u062a\u0628\u0637\u0631"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    sput-object v1, Lcom/ousha/voiceaccess/fix/FlexMatch;->WAKE_FORMS:[Ljava/lang/String;

    .line 346
    const/16 v1, 0xe

    new-array v2, v1, [[Ljava/lang/String;

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "3"

    aput-object v11, v10, v3

    const-string v11, "\u0642\u0644\u0627\u062a\u0627"

    aput-object v11, v10, v4

    aput-object v10, v2, v3

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "4"

    aput-object v11, v10, v3

    const-string v11, "\u0627\u0631\u0628\u0639\u062a"

    aput-object v11, v10, v4

    aput-object v10, v2, v4

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "5"

    aput-object v11, v10, v3

    const-string v12, "\u0639\u0645\u0633\u062a"

    aput-object v12, v10, v4

    aput-object v10, v2, v5

    new-array v10, v5, [Ljava/lang/String;

    aput-object v11, v10, v3

    const-string v11, "\u0645\u0633\u062a"

    aput-object v11, v10, v4

    aput-object v10, v2, v6

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "6"

    aput-object v11, v10, v3

    const-string v11, "\u0633\u062a\u062a"

    aput-object v11, v10, v4

    aput-object v10, v2, v7

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "7"

    aput-object v11, v10, v3

    const-string v11, "\u0633\u0628\u0639\u062a"

    aput-object v11, v10, v4

    aput-object v10, v2, v8

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "8"

    aput-object v11, v10, v3

    const-string v11, "\u062a\u062a\u0645\u0627\u0646\u064a\u062a"

    aput-object v11, v10, v4

    aput-object v10, v2, v9

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "9"

    aput-object v11, v10, v3

    const-string v11, "\u0643\u0633"

    aput-object v11, v10, v4

    aput-object v10, v2, v0

    new-array v10, v5, [Ljava/lang/String;

    const-string v11, "10"

    aput-object v11, v10, v3

    const-string v11, "\u0639\u0634\u0631\u062a"

    aput-object v11, v10, v4

    const/16 v11, 0x8

    aput-object v10, v2, v11

    new-array v10, v5, [Ljava/lang/String;

    const-string v12, "20"

    aput-object v12, v10, v3

    const-string v12, "\u0634\u0631\u064a\u0646"

    aput-object v12, v10, v4

    const/16 v12, 0x9

    aput-object v10, v2, v12

    new-array v10, v5, [Ljava/lang/String;

    const-string v13, "30"

    aput-object v13, v10, v3

    const-string v13, "\u062a\u0644\u0627\u062a\u064a\u0646"

    aput-object v13, v10, v4

    const/16 v13, 0xa

    aput-object v10, v2, v13

    new-array v10, v5, [Ljava/lang/String;

    const-string v14, "40"

    aput-object v14, v10, v3

    const-string v14, "\u0627\u0631\u0628\u0639\u064a\u0646"

    aput-object v14, v10, v4

    const/16 v14, 0xb

    aput-object v10, v2, v14

    new-array v10, v5, [Ljava/lang/String;

    const-string v15, "50"

    aput-object v15, v10, v3

    const-string v15, "\u0645\u0633\u064a\u0646"

    aput-object v15, v10, v4

    const/16 v15, 0xc

    aput-object v10, v2, v15

    new-array v10, v5, [Ljava/lang/String;

    const-string v16, "60"

    aput-object v16, v10, v3

    const-string v16, "\u0633\u0643\u064a\u0646"

    aput-object v16, v10, v4

    const/16 v16, 0xd

    aput-object v10, v2, v16

    sput-object v2, Lcom/ousha/voiceaccess/fix/FlexMatch;->NUMBER_FORMS:[[Ljava/lang/String;

    .line 405
    const/16 v2, 0x1d

    new-array v2, v2, [[Ljava/lang/String;

    new-array v10, v5, [Ljava/lang/String;

    const-string v17, "\u0642"

    aput-object v17, v10, v3

    const-string v17, "\u0621\u0643\u063a"

    aput-object v17, v10, v4

    aput-object v10, v2, v3

    new-array v10, v5, [Ljava/lang/String;

    const-string v17, "\u0643"

    aput-object v17, v10, v3

    const-string v17, "\u0621\u0642\u062a"

    aput-object v17, v10, v4

    aput-object v10, v2, v4

    new-array v10, v5, [Ljava/lang/String;

    const-string v17, "\u063a"

    aput-object v17, v10, v3

    const-string v17, "\u0642\u0642\u062e"

    aput-object v17, v10, v4

    aput-object v10, v2, v5

    new-array v10, v5, [Ljava/lang/String;

    const-string v17, "\u062e"

    aput-object v17, v10, v3

    const-string v18, "\u0639\u062d\u0645"

    aput-object v18, v10, v4

    aput-object v10, v2, v6

    new-array v6, v5, [Ljava/lang/String;

    const-string v10, "\u0644"

    aput-object v10, v6, v3

    const-string v10, "\u0631\u0645\u064a\u0646"

    aput-object v10, v6, v4

    aput-object v6, v2, v7

    new-array v6, v5, [Ljava/lang/String;

    const-string v7, "\u0645"

    aput-object v7, v6, v3

    const-string v7, "\u0646\u0628\u0644"

    aput-object v7, v6, v4

    aput-object v6, v2, v8

    new-array v6, v5, [Ljava/lang/String;

    const-string v7, "\u0646"

    aput-object v7, v6, v3

    const-string v7, "\u0645\u0644"

    aput-object v7, v6, v4

    aput-object v6, v2, v9

    new-array v6, v5, [Ljava/lang/String;

    const-string v7, "\u0628"

    aput-object v7, v6, v3

    const-string v7, "\u0641\u0645"

    aput-object v7, v6, v4

    aput-object v6, v2, v0

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0641"

    aput-object v6, v0, v3

    const-string v6, "\u0628\u0633\u0642\u062e"

    aput-object v6, v0, v4

    aput-object v0, v2, v11

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0633"

    aput-object v6, v0, v3

    const-string v7, "\u0635\u0641\u0632\u062a"

    aput-object v7, v0, v4

    aput-object v0, v2, v12

    new-array v0, v5, [Ljava/lang/String;

    const-string v7, "\u0635"

    aput-object v7, v0, v3

    const-string v7, "\u0633\u0641"

    aput-object v7, v0, v4

    aput-object v0, v2, v13

    new-array v0, v5, [Ljava/lang/String;

    const-string v7, "\u062f"

    aput-object v7, v0, v3

    const-string v8, "\u0636\u062a"

    aput-object v8, v0, v4

    aput-object v0, v2, v14

    new-array v0, v5, [Ljava/lang/String;

    const-string v8, "\u0636"

    aput-object v8, v0, v3

    aput-object v7, v0, v4

    aput-object v0, v2, v15

    new-array v0, v5, [Ljava/lang/String;

    const-string v7, "\u062a"

    aput-object v7, v0, v3

    const-string v8, "\u0637\u062f\u064a\u0633"

    aput-object v8, v0, v4

    aput-object v0, v2, v16

    new-array v0, v5, [Ljava/lang/String;

    const-string v8, "\u0637"

    aput-object v8, v0, v3

    const-string v8, "\u062a\u0631"

    aput-object v8, v0, v4

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0639"

    aput-object v1, v0, v3

    const-string v1, "\u0621\u062e\u0634"

    aput-object v1, v0, v4

    const/16 v1, 0xf

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0634"

    aput-object v1, v0, v3

    const-string v8, "\u062c\u0633\u0639"

    aput-object v8, v0, v4

    const/16 v8, 0x10

    aput-object v0, v2, v8

    new-array v0, v5, [Ljava/lang/String;

    const-string v8, "\u062c"

    aput-object v8, v0, v3

    aput-object v1, v0, v4

    const/16 v1, 0x11

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0631"

    aput-object v1, v0, v3

    const-string v1, "\u0644\u0646\u0637"

    aput-object v1, v0, v4

    const/16 v1, 0x12

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u062d"

    aput-object v1, v0, v3

    aput-object v17, v0, v4

    const/16 v1, 0x13

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0632"

    aput-object v1, v0, v3

    const-string v8, "\u0630\u0633\u062f"

    aput-object v8, v0, v4

    const/16 v8, 0x14

    aput-object v0, v2, v8

    new-array v0, v5, [Ljava/lang/String;

    const-string v8, "\u062b"

    aput-object v8, v0, v3

    aput-object v6, v0, v4

    const/16 v6, 0x15

    aput-object v0, v2, v6

    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u0630"

    aput-object v6, v0, v3

    aput-object v1, v0, v4

    const/16 v1, 0x16

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u064a"

    aput-object v1, v0, v3

    const-string v1, "\u062a\u0627"

    aput-object v1, v0, v4

    const/16 v1, 0x17

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0627"

    aput-object v1, v0, v3

    const-string v1, "\u0621\u064a"

    aput-object v1, v0, v4

    const/16 v1, 0x18

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0621"

    aput-object v1, v0, v3

    const-string v1, "\u0639\u0642\u0627\u0643"

    aput-object v1, v0, v4

    const/16 v1, 0x19

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0648"

    aput-object v1, v0, v3

    const-string v1, "\u0621"

    aput-object v1, v0, v4

    const/16 v1, 0x1a

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0647"

    aput-object v1, v0, v3

    aput-object v7, v0, v4

    const/16 v1, 0x1b

    aput-object v0, v2, v1

    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "\u0629"

    aput-object v1, v0, v3

    aput-object v7, v0, v4

    const/16 v1, 0x1c

    aput-object v0, v2, v1

    sput-object v2, Lcom/ousha/voiceaccess/fix/FlexMatch;->CONFUSIONS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static align(Ljava/lang/String;Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Align;
    .locals 7

    .line 139
    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide v2, 0x3fc3333333333333L    # 0.15

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->align(Ljava/lang/String;Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Align;

    move-result-object p0

    return-object p0
.end method

.method public static align(Ljava/lang/String;Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Align;
    .locals 24

    .line 152
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    new-instance v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;

    invoke-direct {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;-><init>()V

    .line 153
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v5

    .line 154
    const/4 v8, 0x0

    if-eqz v5, :cond_b

    if-nez v4, :cond_0

    goto/16 :goto_9

    .line 155
    :cond_0
    nop

    .line 156
    move v9, v8

    const-wide/16 v10, 0x0

    :goto_0
    if-ge v9, v5, :cond_1

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->delCost(C)D

    move-result-wide v12

    add-double/2addr v10, v12

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 157
    :cond_1
    add-int/lit8 v9, v5, 0x1

    add-int/lit8 v12, v4, 0x1

    const/4 v13, 0x2

    new-array v13, v13, [I

    const/4 v14, 0x1

    aput v12, v13, v14

    aput v9, v13, v8

    sget-object v9, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v13}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[D

    .line 158
    move v13, v14

    :goto_1
    if-gt v13, v4, :cond_2

    .line 159
    aget-object v15, v9, v8

    aget-object v16, v9, v8

    add-int/lit8 v6, v13, -0x1

    aget-wide v17, v16, v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->insCost(C)D

    move-result-wide v6

    mul-double v6, v6, p5

    add-double v17, v17, v6

    aput-wide v17, v15, v13

    .line 158
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 161
    :cond_2
    move v6, v14

    :goto_2
    move-object v13, v9

    if-gt v6, v5, :cond_4

    .line 162
    add-int/lit8 v15, v6, -0x1

    invoke-virtual {v1, v15}, Ljava/lang/String;->charAt(I)C

    move-result v16

    invoke-static/range {v16 .. v16}, Lcom/ousha/voiceaccess/fix/FlexMatch;->delCost(C)D

    move-result-wide v7

    .line 163
    if-eqz v2, :cond_3

    if-ne v6, v14, :cond_3

    move/from16 p6, v15

    const-wide v14, 0x3feccccccccccccdL    # 0.9

    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    goto :goto_3

    :cond_3
    move/from16 p6, v15

    .line 164
    :goto_3
    aget-object v14, v13, v6

    aget-object v15, v13, p6

    const/16 v16, 0x0

    aget-wide v17, v15, v16

    add-double v17, v17, v7

    aput-wide v17, v14, v16

    .line 161
    add-int/lit8 v6, v6, 0x1

    move-object v9, v13

    const/4 v8, 0x0

    const/4 v14, 0x1

    goto :goto_2

    .line 166
    :cond_4
    const/4 v6, 0x1

    :goto_4
    if-gt v6, v5, :cond_7

    .line 167
    add-int/lit8 v8, v6, -0x1

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->delCost(C)D

    move-result-wide v14

    .line 168
    if-eqz v2, :cond_5

    const/4 v9, 0x1

    if-ne v6, v9, :cond_5

    move-wide/from16 v19, v10

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    invoke-static {v14, v15, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v14

    goto :goto_5

    :cond_5
    move-wide/from16 v19, v10

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    .line 169
    :goto_5
    const/4 v7, 0x1

    :goto_6
    if-gt v7, v4, :cond_6

    .line 170
    aget-object v17, v13, v8

    add-int/lit8 v9, v7, -0x1

    aget-wide v17, v17, v9

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v10, v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->subCost(CC)D

    move-result-wide v10

    add-double v10, v17, v10

    .line 171
    aget-object v17, v13, v8

    aget-wide v17, v17, v7

    add-double v1, v17, v14

    .line 172
    aget-object v17, v13, v6

    aget-wide v17, v17, v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Lcom/ousha/voiceaccess/fix/FlexMatch;->insCost(C)D

    move-result-wide v21

    move/from16 v23, v8

    add-double v8, v17, v21

    .line 173
    aget-object v17, v13, v6

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v10, v11, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    aput-wide v1, v17, v7

    .line 169
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v8, v23

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    goto :goto_6

    .line 166
    :cond_6
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p4

    move-wide/from16 v10, v19

    goto :goto_4

    .line 177
    :cond_7
    move-wide/from16 v19, v10

    new-array v1, v12, [D

    .line 178
    add-int/lit8 v2, v4, -0x1

    :goto_7
    if-ltz v2, :cond_8

    add-int/lit8 v6, v2, 0x1

    aget-wide v6, v1, v6

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->insCost(C)D

    move-result-wide v8

    add-double/2addr v6, v8

    aput-wide v6, v1, v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_7

    .line 179
    :cond_8
    nop

    .line 180
    nop

    .line 181
    const-wide v6, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/4 v2, 0x0

    const/4 v8, 0x0

    :goto_8
    if-gt v8, v4, :cond_a

    .line 182
    aget-object v9, v13, v5

    aget-wide v9, v9, v8

    aget-wide v11, v1, v8

    mul-double v11, v11, p2

    add-double/2addr v9, v11

    .line 183
    cmpg-double v11, v9, v6

    if-gez v11, :cond_9

    move v2, v8

    move-wide v6, v9

    .line 181
    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    .line 185
    :cond_a
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    div-double v6, v6, v19

    sub-double/2addr v4, v6

    const-wide/16 v6, 0x0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    iput-wide v4, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->score:D

    .line 186
    iput v2, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->windowEnd:I

    .line 187
    move-object/from16 v1, p1

    move/from16 v4, p4

    move-object v9, v13

    invoke-static {v0, v1, v9, v2, v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->tracebackCoverage(Ljava/lang/String;Ljava/lang/String;[[DIZ)D

    move-result-wide v0

    iput-wide v0, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->coverage:D

    .line 188
    return-object v3

    .line 154
    :cond_b
    :goto_9
    const-wide/16 v0, 0x0

    iput-wide v0, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->score:D

    const/4 v2, 0x0

    iput v2, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->windowEnd:I

    iput-wide v0, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->coverage:D

    return-object v3
.end method

.method private static confusionTargets(C)Ljava/lang/String;
    .locals 6

    .line 415
    sget-object v0, Lcom/ousha/voiceaccess/fix/FlexMatch;->CONFUSIONS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, p0, :cond_0

    const/4 p0, 0x1

    aget-object p0, v4, p0

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 416
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method public static countExpected(Ljava/lang/String;)I
    .locals 2

    .line 469
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 470
    invoke-virtual {v0, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 471
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->neighbours(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 472
    invoke-virtual {v0, p0}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 473
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->neighbours(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 474
    :cond_0
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result p0

    return p0
.end method

.method private static delCost(C)D
    .locals 2

    .line 106
    const-wide v0, 0x3fd6666666666666L    # 0.35

    sparse-switch p0, :sswitch_data_0

    .line 115
    const-wide v0, 0x3feccccccccccccdL    # 0.9

    return-wide v0

    .line 111
    :sswitch_0
    return-wide v0

    .line 114
    :sswitch_1
    const-wide v0, 0x3fe3333333333333L    # 0.6

    return-wide v0

    .line 108
    :sswitch_2
    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    return-wide v0

    .line 109
    :sswitch_3
    return-wide v0

    .line 112
    :sswitch_4
    const-wide v0, 0x3fd999999999999aL    # 0.4

    return-wide v0

    .line 113
    :sswitch_5
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    return-wide v0

    .line 110
    :sswitch_6
    const-wide v0, 0x3fd3333333333333L    # 0.3

    return-wide v0

    .line 107
    :sswitch_7
    const-wide v0, 0x3fc999999999999aL    # 0.2

    return-wide v0

    :sswitch_data_0
    .sparse-switch
        0x621 -> :sswitch_7
        0x627 -> :sswitch_6
        0x631 -> :sswitch_5
        0x639 -> :sswitch_4
        0x642 -> :sswitch_3
        0x643 -> :sswitch_2
        0x644 -> :sswitch_5
        0x645 -> :sswitch_1
        0x646 -> :sswitch_1
        0x648 -> :sswitch_0
        0x64a -> :sswitch_0
    .end sparse-switch
.end method

.method public static distinctiveToken(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 266
    nop

    .line 267
    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 268
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 269
    if-nez v3, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 271
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    if-lt v4, v5, :cond_2

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-le v4, v5, :cond_2

    :cond_1
    move-object v0, v3

    .line 268
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 274
    :cond_3
    if-eqz v0, :cond_5

    .line 278
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le p1, v1, :cond_4

    .line 279
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 281
    :cond_4
    return-object v0

    .line 284
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x7

    if-le p1, v0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 285
    :cond_6
    return-object p0
.end method

.method public static expectedVariants(Ljava/lang/String;I)Ljava/util/List;
    .locals 6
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

    .line 448
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 449
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 450
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->neighbours(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 451
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 452
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v4, p1, :cond_0

    return-object v0

    .line 453
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    :cond_1
    goto :goto_0

    .line 455
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 456
    invoke-static {v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->neighbours(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 457
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-lt v4, p1, :cond_3

    return-object v0

    .line 460
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_4

    goto :goto_2

    .line 461
    :cond_4
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    :cond_5
    goto :goto_2

    .line 463
    :cond_6
    goto :goto_1

    .line 464
    :cond_7
    return-object v0
.end method

.method private static insCost(C)D
    .locals 2

    .line 121
    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isWeak(C)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v0, 0x3fd3333333333333L    # 0.3

    return-wide v0

    .line 122
    :cond_0
    const/16 v0, 0x644

    if-eq p0, v0, :cond_2

    const/16 v0, 0x631

    if-eq p0, v0, :cond_2

    const/16 v0, 0x646

    if-ne p0, v0, :cond_1

    goto :goto_0

    .line 123
    :cond_1
    const-wide v0, 0x3fe6666666666666L    # 0.7

    return-wide v0

    .line 122
    :cond_2
    :goto_0
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    return-wide v0
.end method

.method private static isStripMark(I)Z
    .locals 2

    .line 53
    const/16 v0, 0x640

    const/4 v1, 0x1

    if-ne p0, v0, :cond_0

    return v1

    .line 54
    :cond_0
    const/16 v0, 0x64b

    if-lt p0, v0, :cond_1

    const/16 v0, 0x660

    if-ge p0, v0, :cond_1

    return v1

    .line 55
    :cond_1
    const/16 v0, 0x670

    if-ne p0, v0, :cond_2

    return v1

    .line 56
    :cond_2
    const/16 v0, 0x6d6

    if-lt p0, v0, :cond_3

    const/16 v0, 0x6dd

    if-ge p0, v0, :cond_3

    return v1

    .line 57
    :cond_3
    const/16 v0, 0x6df

    if-lt p0, v0, :cond_4

    const/16 v0, 0x6e5

    if-ge p0, v0, :cond_4

    return v1

    .line 58
    :cond_4
    const/16 v0, 0x6e7

    if-lt p0, v0, :cond_5

    const/16 v0, 0x6e9

    if-ge p0, v0, :cond_5

    return v1

    .line 59
    :cond_5
    const/16 v0, 0x6ea

    if-lt p0, v0, :cond_6

    const/16 v0, 0x6ee

    if-ge p0, v0, :cond_6

    return v1

    .line 60
    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static isWeak(C)Z
    .locals 1

    .line 101
    const/16 v0, 0x627

    if-eq p0, v0, :cond_1

    const/16 v0, 0x64a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x648

    if-eq p0, v0, :cond_1

    const/16 v0, 0x621

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static neighbours(Ljava/lang/String;)Ljava/util/List;
    .locals 10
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

    .line 421
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 422
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 423
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 424
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->confusionTargets(C)Ljava/lang/String;

    move-result-object v4

    .line 425
    move v5, v1

    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 426
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    add-int/lit8 v8, v2, 0x1

    .line 427
    invoke-virtual {p0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 428
    invoke-interface {v0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 425
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 431
    :cond_1
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isWeak(C)Z

    move-result v4

    if-nez v4, :cond_2

    const/16 v4, 0x643

    if-eq v3, v4, :cond_2

    const/16 v4, 0x642

    if-eq v3, v4, :cond_2

    const/16 v4, 0x644

    if-eq v3, v4, :cond_2

    if-nez v2, :cond_3

    .line 432
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-le v3, v4, :cond_3

    .line 433
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 434
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 438
    :cond_4
    return-object v0
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 30
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 32
    nop

    .line 33
    const/4 v1, -0x1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_e

    .line 34
    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    .line 35
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    .line 36
    const/16 v4, 0x20

    if-eq v3, v4, :cond_1

    const/16 v4, 0xa0

    if-ne v3, v4, :cond_2

    goto :goto_0

    .line 37
    :cond_2
    const/16 v4, 0x6e5

    const/16 v5, 0x648

    const/16 v6, 0x64a

    if-ne v3, v4, :cond_3

    move v3, v5

    goto :goto_1

    .line 38
    :cond_3
    const/16 v4, 0x6e6

    if-ne v3, v4, :cond_4

    move v3, v6

    .line 39
    :cond_4
    :goto_1
    invoke-static {v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isStripMark(I)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_0

    .line 40
    :cond_5
    const/16 v4, 0x629

    if-eq v3, v4, :cond_b

    const/16 v4, 0x647

    if-ne v3, v4, :cond_6

    goto :goto_3

    .line 41
    :cond_6
    const/16 v4, 0x649

    if-ne v3, v4, :cond_7

    move v3, v6

    goto :goto_4

    .line 42
    :cond_7
    const/16 v4, 0x623

    if-eq v3, v4, :cond_a

    const/16 v4, 0x625

    if-eq v3, v4, :cond_a

    const/16 v4, 0x622

    if-ne v3, v4, :cond_8

    goto :goto_2

    .line 43
    :cond_8
    const/16 v4, 0x624

    if-ne v3, v4, :cond_9

    move v3, v5

    goto :goto_4

    .line 44
    :cond_9
    const/16 v4, 0x626

    if-ne v3, v4, :cond_c

    move v3, v6

    goto :goto_4

    .line 42
    :cond_a
    :goto_2
    const/16 v3, 0x627

    goto :goto_4

    .line 40
    :cond_b
    :goto_3
    const/16 v3, 0x62a

    .line 45
    :cond_c
    :goto_4
    if-ne v3, v1, :cond_d

    goto :goto_0

    .line 46
    :cond_d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 47
    nop

    .line 48
    move v1, v3

    goto :goto_0

    .line 49
    :cond_e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pair(CCCC)Z
    .locals 0

    .line 97
    if-ne p0, p2, :cond_0

    if-eq p1, p3, :cond_1

    :cond_0
    if-ne p0, p3, :cond_2

    if-ne p1, p2, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;
    .locals 8

    .line 235
    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const-wide v3, 0x3fc3333333333333L    # 0.15

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object p0

    return-object p0
.end method

.method public static scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;
    .locals 8

    .line 241
    new-instance v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    invoke-direct {v0}, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;-><init>()V

    .line 242
    iput-object p1, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    .line 243
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p3

    move v5, p5

    move-wide v6, p6

    invoke-static/range {v1 .. v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->align(Ljava/lang/String;Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Align;

    move-result-object p5

    .line 244
    iget-wide v1, p5, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->score:D

    iput-wide v1, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    .line 245
    iget-wide v1, p5, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->coverage:D

    iput-wide v1, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    .line 246
    iget p5, p5, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->windowEnd:I

    iput p5, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->windowEnd:I

    .line 247
    invoke-static {p1, p2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->distinctiveToken(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 248
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p5, 0x3

    if-lt p2, p5, :cond_1

    .line 249
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge p2, p1, :cond_1

    .line 250
    const/4 v5, 0x0

    move-object v1, p0

    move-wide v3, p3

    move-wide v6, p6

    invoke-static/range {v1 .. v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->align(Ljava/lang/String;Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Align;

    move-result-object p0

    .line 251
    iget-wide p0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Align;->score:D

    iput-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    .line 252
    const-wide p0, 0x3fe199999999999aL    # 0.55

    iget-wide p2, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    mul-double/2addr p2, p0

    const-wide p0, 0x3fdccccccccccccdL    # 0.45

    iget-wide p4, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    mul-double/2addr p4, p0

    add-double/2addr p2, p4

    iput-wide p2, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 254
    iget-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    const-wide p2, 0x3fe3333333333333L    # 0.6

    cmpg-double p0, p0, p2

    if-gez p0, :cond_0

    iget-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide/high16 p2, 0x3fe0000000000000L    # 0.5

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    iput-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 255
    :cond_0
    goto :goto_0

    .line 256
    :cond_1
    iget-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    iput-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    .line 257
    iget-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    iput-wide p0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 259
    :goto_0
    return-object v0
.end method

.method public static scoreNumbers(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;"
        }
    .end annotation

    .line 360
    move-object/from16 v0, p1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 361
    sget-object v2, Lcom/ousha/voiceaccess/fix/FlexMatch;->NUMBER_FORMS:[[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    aget-object v6, v2, v5

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 362
    :cond_0
    if-eqz v0, :cond_1

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 363
    :cond_1
    nop

    .line 364
    nop

    .line 365
    nop

    .line 366
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move v5, v4

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 367
    const/4 v7, 0x1

    aget-object v8, v6, v7

    invoke-static {v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 368
    const/4 v14, 0x0

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    const/4 v11, 0x0

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    move-object/from16 v9, p0

    move-object v10, v8

    invoke-static/range {v9 .. v16}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v9

    .line 369
    if-eqz v1, :cond_3

    iget-wide v10, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v12, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v12, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v14, 0x3e112e0be826d695L    # 1.0E-9

    add-double/2addr v12, v14

    cmpl-double v10, v10, v12

    if-gtz v10, :cond_3

    iget-wide v10, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-object v12, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v12, v12, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v10, v12

    .line 370
    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    cmpg-double v10, v10, v14

    if-gtz v10, :cond_2

    .line 371
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    iget-object v11, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v11, v11, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-le v10, v11, :cond_2

    goto :goto_2

    :cond_2
    move v7, v4

    goto :goto_3

    :cond_3
    :goto_2
    nop

    .line 372
    :goto_3
    if-eqz v7, :cond_5

    .line 373
    if-eqz v1, :cond_4

    iget-object v7, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->number:Ljava/lang/String;

    aget-object v8, v6, v4

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 374
    iget-object v7, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v7, v7, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v7, v7, v2

    if-lez v7, :cond_4

    .line 375
    iget-object v2, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v2, v2, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 376
    iget-object v1, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v1, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    move v5, v1

    .line 379
    :cond_4
    new-instance v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;

    invoke-direct {v1}, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;-><init>()V

    .line 380
    aget-object v6, v6, v4

    iput-object v6, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->number:Ljava/lang/String;

    .line 381
    iput-object v9, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    goto :goto_4

    .line 382
    :cond_5
    aget-object v6, v6, v4

    iget-object v7, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->number:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    iget-wide v6, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v6, v6, v2

    if-lez v6, :cond_6

    .line 383
    iget-wide v2, v9, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    .line 384
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v5

    .line 386
    :cond_6
    :goto_4
    goto/16 :goto_1

    .line 387
    :cond_7
    if-eqz v1, :cond_9

    .line 390
    iget-object v0, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-object v0, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v5, v0, :cond_8

    .line 391
    iget-object v0, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->scored:Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    iget-wide v4, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    sub-double/2addr v4, v2

    goto :goto_5

    :cond_8
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    :goto_5
    iput-wide v4, v1, Lcom/ousha/voiceaccess/fix/FlexMatch$NumberHit;->margin:D

    .line 393
    :cond_9
    return-object v1
.end method

.method public static scoreWake(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;
    .locals 12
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

    invoke-static {p0, p1}, Lcom/ousha/voiceaccess/fix/Fix111;->scoreWake(Ljava/lang/String;Ljava/util/List;)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v0

    return-object v0

    .line 316
    nop

    .line 319
    const/16 v0, 0x628

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 320
    :goto_0
    const/16 v3, 0x637

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_2

    const/16 v3, 0x62a

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_2

    .line 321
    const/16 v3, 0x643

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    goto :goto_2

    :cond_2
    :goto_1
    nop

    .line 322
    :goto_2
    if-eqz v0, :cond_c

    if-nez v1, :cond_3

    goto :goto_5

    .line 327
    :cond_3
    sget-object v0, Lcom/ousha/voiceaccess/fix/FlexMatch;->WAKE_FORMS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_3
    if-ge v2, v1, :cond_6

    aget-object v5, v0, v2

    .line 328
    const/4 v9, 0x1

    const-wide/high16 v10, 0x3fd0000000000000L    # 0.25

    const/4 v6, 0x0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    move-object v4, p0

    invoke-static/range {v4 .. v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v4

    .line 329
    if-eqz v3, :cond_4

    iget-wide v5, v4, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v7, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v5, v5, v7

    if-lez v5, :cond_5

    :cond_4
    move-object v3, v4

    .line 327
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 331
    :cond_6
    if-eqz p1, :cond_b

    .line 332
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 333
    if-nez v0, :cond_7

    goto :goto_4

    .line 334
    :cond_7
    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 335
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_8

    goto :goto_4

    .line 336
    :cond_8
    const/4 v9, 0x1

    const-wide/high16 v10, 0x3fd0000000000000L    # 0.25

    const/4 v6, 0x0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    move-object v4, p0

    invoke-static/range {v4 .. v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->scoreForm(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;DZD)Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    move-result-object v0

    .line 337
    if-eqz v3, :cond_9

    iget-wide v1, v0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iget-wide v4, v3, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    cmpl-double v1, v1, v4

    if-lez v1, :cond_a

    :cond_9
    move-object v3, v0

    .line 338
    :cond_a
    goto :goto_4

    .line 340
    :cond_b
    return-object v3

    .line 323
    :cond_c
    :goto_5
    new-instance p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;-><init>()V

    .line 324
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->tail:D

    iput-wide v0, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->coverage:D

    sget-object p1, Lcom/ousha/voiceaccess/fix/FlexMatch;->WAKE_FORMS:[Ljava/lang/String;

    aget-object p1, p1, v2

    iput-object p1, p0, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->form:Ljava/lang/String;

    .line 325
    return-object p0
.end method

.method private static subCost(CC)D
    .locals 18

    .line 69
    move/from16 v0, p0

    move/from16 v1, p1

    if-ne v0, v1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 71
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isWeak(C)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static/range {p1 .. p1}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isWeak(C)Z

    move-result v2

    if-eqz v2, :cond_1

    const-wide v0, 0x3fd6666666666666L    # 0.35

    return-wide v0

    .line 72
    :cond_1
    const/16 v2, 0x628

    const/16 v3, 0x641

    invoke-static {v0, v1, v2, v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v4

    if-nez v4, :cond_8

    const/16 v4, 0x62a

    const/16 v5, 0x643

    invoke-static {v0, v1, v4, v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v6

    if-nez v6, :cond_8

    const/16 v6, 0x62e

    const/16 v7, 0x639

    invoke-static {v0, v1, v6, v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v8

    if-nez v8, :cond_8

    .line 73
    const/16 v8, 0x645

    invoke-static {v0, v1, v6, v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v9

    if-nez v9, :cond_8

    const/16 v9, 0x636

    const/16 v10, 0x62f

    invoke-static {v0, v1, v10, v9}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v9

    if-nez v9, :cond_8

    invoke-static {v0, v1, v10, v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v9

    if-nez v9, :cond_8

    .line 74
    const/16 v9, 0x633

    invoke-static {v0, v1, v9, v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v11

    if-nez v11, :cond_8

    const/16 v11, 0x635

    invoke-static {v0, v1, v11, v9}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v12

    if-nez v12, :cond_8

    invoke-static {v0, v1, v11, v3}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v11

    if-nez v11, :cond_8

    .line 75
    const/16 v11, 0x634

    invoke-static {v0, v1, v7, v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v12

    if-nez v12, :cond_8

    const/16 v12, 0x63a

    invoke-static {v0, v1, v12, v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v13

    if-nez v13, :cond_8

    const/16 v13, 0x642

    invoke-static {v0, v1, v12, v13}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v14

    if-nez v14, :cond_8

    .line 76
    const/16 v14, 0x621

    invoke-static {v0, v1, v13, v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v15

    if-nez v15, :cond_8

    invoke-static {v0, v1, v13, v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v15

    if-nez v15, :cond_8

    const/16 v15, 0x644

    const/16 v10, 0x646

    invoke-static {v0, v1, v15, v10}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v16

    if-nez v16, :cond_8

    .line 77
    invoke-static {v0, v1, v8, v10}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v16

    if-nez v16, :cond_8

    invoke-static {v0, v1, v8, v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v16

    if-eqz v16, :cond_2

    goto/16 :goto_2

    .line 80
    :cond_2
    const/16 v10, 0x637

    invoke-static {v0, v1, v10, v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v17

    if-nez v17, :cond_7

    invoke-static {v0, v1, v10, v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v17

    if-nez v17, :cond_7

    invoke-static {v0, v1, v5, v13}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v5

    if-nez v5, :cond_7

    .line 81
    const/16 v5, 0x632

    const/16 v13, 0x630

    invoke-static {v0, v1, v5, v13}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v13

    if-nez v13, :cond_7

    const/16 v13, 0x62b

    invoke-static {v0, v1, v13, v9}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v13

    if-nez v13, :cond_7

    invoke-static {v0, v1, v12, v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v12

    if-nez v12, :cond_7

    .line 82
    const/16 v12, 0x631

    invoke-static {v0, v1, v15, v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v13

    if-nez v13, :cond_7

    invoke-static {v0, v1, v10, v12}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v10

    if-nez v10, :cond_7

    const/16 v10, 0x62d

    invoke-static {v0, v1, v10, v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v10

    if-nez v10, :cond_7

    .line 83
    const/16 v10, 0x62c

    invoke-static {v0, v1, v10, v11}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v10

    if-nez v10, :cond_7

    invoke-static {v0, v1, v7, v14}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v7

    if-nez v7, :cond_7

    .line 84
    const/16 v7, 0x64a

    invoke-static {v0, v1, v15, v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v10

    if-nez v10, :cond_7

    invoke-static {v0, v1, v15, v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v10

    if-nez v10, :cond_7

    .line 85
    invoke-static {v0, v1, v3, v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-static {v0, v1, v11, v9}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    .line 88
    :cond_3
    invoke-static {v0, v1, v7, v4}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v4

    if-eqz v4, :cond_4

    const-wide v0, 0x3fd3333333333333L    # 0.3

    return-wide v0

    .line 89
    :cond_4
    invoke-static {v0, v1, v9, v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v4

    if-nez v4, :cond_6

    const/16 v4, 0x62f

    invoke-static {v0, v1, v4, v5}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v0, v1, v2, v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v2

    if-nez v2, :cond_6

    .line 90
    const/16 v2, 0x646

    invoke-static {v0, v1, v2, v8}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-static {v0, v1, v12, v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v2

    if-nez v2, :cond_6

    const/16 v2, 0x642

    invoke-static {v0, v1, v3, v2}, Lcom/ousha/voiceaccess/fix/FlexMatch;->pair(CCCC)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 93
    :cond_5
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0

    .line 91
    :cond_6
    :goto_0
    const-wide v0, 0x3fe199999999999aL    # 0.55

    return-wide v0

    .line 86
    :cond_7
    :goto_1
    const-wide v0, 0x3fdccccccccccccdL    # 0.45

    return-wide v0

    .line 78
    :cond_8
    :goto_2
    const-wide v0, 0x3fd999999999999aL    # 0.4

    return-wide v0
.end method

.method private static tracebackCoverage(Ljava/lang/String;Ljava/lang/String;[[DIZ)D
    .locals 17

    .line 194
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 195
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_1

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isWeak(C)Z

    move-result v6

    if-nez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v3

    move v3, v2

    move/from16 v2, p3

    .line 196
    :goto_1
    if-lez v3, :cond_7

    .line 197
    add-int/lit8 v6, v3, -0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->delCost(C)D

    move-result-wide v7

    .line 198
    if-eqz p4, :cond_2

    const/4 v9, 0x1

    if-ne v3, v9, :cond_2

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 199
    :cond_2
    if-lez v2, :cond_4

    aget-object v11, p2, v3

    aget-wide v11, v11, v2

    aget-object v13, p2, v6

    add-int/lit8 v14, v2, -0x1

    aget-wide v15, v13, v14

    .line 200
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v13, v9}, Lcom/ousha/voiceaccess/fix/FlexMatch;->subCost(CC)D

    move-result-wide v9

    add-double/2addr v15, v9

    sub-double/2addr v11, v15

    .line 199
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v11, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v9, v9, v11

    if-gez v9, :cond_4

    .line 201
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->isWeak(C)Z

    move-result v7

    if-nez v7, :cond_3

    .line 202
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v6, v7}, Lcom/ousha/voiceaccess/fix/FlexMatch;->subCost(CC)D

    move-result-wide v6

    const-wide v8, 0x3fe199999999999aL    # 0.55

    cmpg-double v6, v6, v8

    if-gtz v6, :cond_3

    add-int/lit8 v4, v4, 0x1

    .line 203
    :cond_3
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    .line 204
    :cond_4
    aget-object v9, p2, v3

    aget-wide v9, v9, v2

    aget-object v6, p2, v6

    aget-wide v11, v6, v2

    add-double/2addr v11, v7

    sub-double/2addr v9, v11

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide v8, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v6, v6, v8

    if-gez v6, :cond_5

    .line 205
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 206
    :cond_5
    if-lez v2, :cond_6

    .line 207
    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    .line 209
    :cond_6
    add-int/lit8 v3, v3, -0x1

    .line 211
    :goto_2
    goto/16 :goto_1

    .line 212
    :cond_7
    if-nez v5, :cond_8

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    goto :goto_3

    :cond_8
    int-to-double v0, v4

    int-to-double v2, v5

    div-double/2addr v0, v2

    :goto_3
    return-wide v0
.end method

.method public static variants(Ljava/lang/String;)Ljava/util/List;
    .locals 6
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

    .line 293
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 294
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 297
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x643

    if-ne v3, v4, :cond_0

    .line 298
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 299
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 303
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x627

    if-eq v2, v3, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x621

    if-ne v1, v2, :cond_3

    .line 304
    :cond_2
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 305
    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    :cond_3
    return-object v0
.end method
