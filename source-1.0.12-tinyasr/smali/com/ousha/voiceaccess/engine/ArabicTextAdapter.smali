.class public final Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;
.super Ljava/lang/Object;
.source "ArabicTextAdapter.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method public static adapt(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 85
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 86
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 87
    const/4 v1, 0x0

    move v2, v1

    .line 88
    :goto_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_69

    .line 89
    invoke-virtual {p0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    .line 90
    invoke-static {v3}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    add-int/2addr v2, v4

    .line 91
    const/16 v4, 0x6e5

    const/16 v5, 0x648

    if-ne v3, v4, :cond_27

    move v3, v5

    goto :goto_57

    .line 92
    :cond_27
    const/16 v4, 0x6e6

    const/16 v6, 0x64a

    if-ne v3, v4, :cond_2f

    move v3, v6

    goto :goto_57

    .line 93
    :cond_2f
    const/16 v4, 0x624

    if-ne v3, v4, :cond_35

    move v3, v5

    goto :goto_57

    .line 94
    :cond_35
    const/16 v4, 0x626

    if-ne v3, v4, :cond_3b

    move v3, v6

    goto :goto_57

    .line 95
    :cond_3b
    const/16 v4, 0x622

    if-eq v3, v4, :cond_55

    const/16 v4, 0x623

    if-eq v3, v4, :cond_55

    const/16 v4, 0x625

    if-ne v3, v4, :cond_48

    goto :goto_55

    .line 96
    :cond_48
    const/16 v4, 0x649

    if-ne v3, v4, :cond_4e

    move v3, v6

    goto :goto_57

    .line 97
    :cond_4e
    const/16 v4, 0x629

    if-ne v3, v4, :cond_57

    const/16 v3, 0x647

    goto :goto_57

    .line 95
    :cond_55
    :goto_55
    const/16 v3, 0x627

    .line 98
    :cond_57
    :goto_57
    invoke-static {v3}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->isPunctuation(I)Z

    move-result v4

    if-eqz v4, :cond_5e

    goto :goto_10

    .line 99
    :cond_5e
    invoke-static {v3}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->isStripMark(I)Z

    move-result v4

    if-eqz v4, :cond_65

    goto :goto_10

    .line 100
    :cond_65
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    .line 101
    goto :goto_10

    .line 103
    :cond_69
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 105
    nop

    .line 106
    const/4 v2, 0x1

    move v3, v1

    move v4, v2

    :goto_7a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x20

    if-ge v3, v5, :cond_ac

    .line 107
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 108
    if-eq v5, v6, :cond_9b

    const/16 v7, 0xa0

    if-eq v5, v7, :cond_9b

    const/16 v7, 0x9

    if-eq v5, v7, :cond_9b

    const/16 v7, 0xa

    if-eq v5, v7, :cond_9b

    const/16 v7, 0xd

    if-ne v5, v7, :cond_99

    goto :goto_9b

    :cond_99
    move v7, v1

    goto :goto_9c

    :cond_9b
    :goto_9b
    move v7, v2

    .line 110
    :goto_9c
    if-eqz v7, :cond_a5

    .line 111
    if-nez v4, :cond_a3

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 112
    :cond_a3
    move v4, v2

    goto :goto_a9

    .line 114
    :cond_a5
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 115
    move v4, v1

    .line 106
    :goto_a9
    add-int/lit8 v3, v3, 0x1

    goto :goto_7a

    .line 119
    :cond_ac
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    .line 120
    if-lez p0, :cond_bc

    sub-int/2addr p0, v2

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    if-ne v1, v6, :cond_bc

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 121
    :cond_bc
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isPunctuation(I)Z
    .registers 1

    .line 51
    sparse-switch p0, :sswitch_data_8

    .line 75
    const/4 p0, 0x0

    return p0

    .line 73
    :sswitch_5
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_8
    .sparse-switch
        0x21 -> :sswitch_5
        0x22 -> :sswitch_5
        0x27 -> :sswitch_5
        0x28 -> :sswitch_5
        0x29 -> :sswitch_5
        0x2c -> :sswitch_5
        0x2e -> :sswitch_5
        0x3a -> :sswitch_5
        0x3b -> :sswitch_5
        0x3f -> :sswitch_5
        0x5b -> :sswitch_5
        0x5d -> :sswitch_5
        0xab -> :sswitch_5
        0xbb -> :sswitch_5
        0x60c -> :sswitch_5
        0x61b -> :sswitch_5
        0x61f -> :sswitch_5
        0x66b -> :sswitch_5
        0x66c -> :sswitch_5
        0x6d4 -> :sswitch_5
        0x2026 -> :sswitch_5
    .end sparse-switch
.end method

.method public static isStripMark(I)Z
    .registers 3

    .line 39
    const/16 v0, 0x640

    const/4 v1, 0x1

    if-ne p0, v0, :cond_6

    return v1

    .line 40
    :cond_6
    const/16 v0, 0x64b

    if-lt p0, v0, :cond_f

    const/16 v0, 0x65f

    if-gt p0, v0, :cond_f

    return v1

    .line 41
    :cond_f
    const/16 v0, 0x670

    if-ne p0, v0, :cond_14

    return v1

    .line 42
    :cond_14
    const/16 v0, 0x6d6

    if-lt p0, v0, :cond_1d

    const/16 v0, 0x6dc

    if-gt p0, v0, :cond_1d

    return v1

    .line 43
    :cond_1d
    const/16 v0, 0x6df

    if-lt p0, v0, :cond_26

    const/16 v0, 0x6e4

    if-gt p0, v0, :cond_26

    return v1

    .line 44
    :cond_26
    const/16 v0, 0x6e7

    if-lt p0, v0, :cond_2f

    const/16 v0, 0x6e8

    if-gt p0, v0, :cond_2f

    return v1

    .line 45
    :cond_2f
    const/16 v0, 0x6ea

    if-lt p0, v0, :cond_38

    const/16 v0, 0x6ed

    if-gt p0, v0, :cond_38

    return v1

    .line 46
    :cond_38
    const/4 p0, 0x0

    return p0
.end method
