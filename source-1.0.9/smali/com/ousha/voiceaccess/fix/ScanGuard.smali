.class public final Lcom/ousha/voiceaccess/fix/ScanGuard;
.super Ljava/lang/Object;
.source "ScanGuard.java"


# static fields
.field private static final CLOSE_PREFIXES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 10
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0627\u0642\u0641\u0644"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u0621\u0642\u0641\u0644"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u0646\u0642\u0641\u0644"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\u0642\u0641\u0644"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\u0627\u063a\u0644\u0642"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\u0621\u063a\u0644\u0642"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\u063a\u0644\u0642"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "\u062a\u063a\u0644\u0642"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "\u0627\u0643\u0641\u0644"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "\u0641\u0644\u0639\u0644\u064a"

    aput-object v2, v0, v1

    sput-object v0, Lcom/ousha/voiceaccess/fix/ScanGuard;->CLOSE_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hasCloseVerb(Ljava/lang/String;)Z
    .locals 7

    .line 17
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 18
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p0

    .line 19
    :goto_0
    sget-object v2, Lcom/ousha/voiceaccess/fix/ScanGuard;->CLOSE_PREFIXES:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1
    const/4 v5, 0x1

    if-ge v4, v3, :cond_3

    aget-object v6, v2, v4

    .line 20
    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    return v5

    .line 19
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 23
    :cond_3
    const-string v1, "\u0641\u0644\u0639\u0644\u064a"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v5

    .line 24
    :cond_4
    const-string v1, "\u0641\u0644"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x6

    if-le p0, v1, :cond_5

    return v5

    .line 25
    :cond_5
    return v0
.end method

.method public static reject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 7

    .line 31
    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    if-nez p2, :cond_0

    goto :goto_2

    .line 32
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    .line 33
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int v2, p3, p1

    sub-int/2addr v1, v2

    .line 34
    const-string v2, "OPEN_"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-static {p2}, Lcom/ousha/voiceaccess/fix/ScanGuard;->hasCloseVerb(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v4

    .line 35
    :cond_1
    const/4 v3, 0x3

    const/4 v5, 0x2

    if-ne p1, v5, :cond_3

    .line 36
    if-gt p3, v4, :cond_2

    if-le v1, v4, :cond_6

    :cond_2
    return v4

    .line 37
    :cond_3
    if-ne p1, v3, :cond_6

    .line 38
    if-gt p3, v4, :cond_4

    if-gt v1, v5, :cond_4

    const/4 v6, 0x1

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    .line 39
    :goto_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x6

    if-gt p3, v2, :cond_5

    if-gt v1, v5, :cond_5

    const/4 p3, 0x1

    goto :goto_1

    :cond_5
    const/4 p3, 0x0

    .line 40
    :goto_1
    if-nez v6, :cond_6

    if-nez p3, :cond_6

    return v4

    .line 42
    :cond_6
    const-string p3, "NUM_"

    invoke-virtual {p0, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr p1, v3

    if-le p0, p1, :cond_7

    return v4

    .line 43
    :cond_7
    return v0

    .line 31
    :cond_8
    :goto_2
    return v0
.end method
