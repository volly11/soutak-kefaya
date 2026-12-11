#!/usr/bin/env python3
"""1.0.9 asserted smali patches on tree-1.0.9 (copy of shipped 1.0.8).
Helpers (MatchWorker/Aligner109/TaughtCache/ScanGuard/PhraseScanDedupe)
compiled from fix109/src via javac+d8+baksmali, copied into tree first.
"""
import pathlib, sys
ROOT = pathlib.Path(__file__).parent / "tree-1.0.9" / "smali" / "com" / "ousha" / "voiceaccess"
count = 0
def patch(rel, old, new, n=1):
    global count
    p = ROOT / rel
    s = p.read_text(encoding="utf-8")
    c = s.count(old)
    if c == 0 and new in s:
        print(f"skip (applied): {rel}"); return
    assert c == n, f"{rel}: anchor count {c} != {n} :: {old[:90]!r}"
    p.write_text(s.replace(old, new), encoding="utf-8")
    count += 1
    print(f"ok {count}: {rel}")

SA = "fix/StreamAligner.smali"
LS = "service/ListeningService.smali"
TF = "fix/TaughtFuzzy.smali"
RM = "engine/RegistryMatcher.smali"
TS = "data/TaughtStore.smali"
ME = "engine/MisbarEngine.smali"
AL = "Lcom/ousha/voiceaccess/fix/Aligner109;"
MW = "Lcom/ousha/voiceaccess/fix/MatchWorker;"

# ---------- A. MisbarEngine.pollText returns FULL text ----------
patch(ME, """    :cond_2
    :try_start_4
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v4, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 200
    iget-object v1, p0, Lcom/ousha/voiceaccess/engine/MisbarEngine;->lastPolledText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "substring(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v1, v0
""", """    :cond_2
    :try_start_4
    move-object v1, v0
""")

# ---------- B. StreamAligner ----------
# lastFireAtMs public (flush suppress reads it)
patch(SA, ".field private static lastFireAtMs:J", ".field public static lastFireAtMs:J")
# fire(): base consume + clear pending via Aligner109.onFire
patch(SA, """    .line 189
    const/4 p2, 0x1

    sput-boolean p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z""",
"""    invoke-static {}, """ + AL + """->onFire()V

    .line 189
    const/4 p2, 0x1

    sput-boolean p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z""")
# WAKE->COMMAND transition consumes base
patch(SA, """    .line 75
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 76
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;""",
"""    .line 75
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 76
    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    invoke-static {}, """ + AL + """->onWakeToCommand()V""")
# latch timeout 2500 -> 900
patch(SA, "const-wide/16 v7, 0x9c4", "const-wide/16 v7, 0x384")
# latch timeout release: discard tail
patch(SA, """    .line 85
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 86
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    goto :goto_2""",
"""    .line 85
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 86
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    invoke-static {}, """ + AL + """->onLatchRelease()V

    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    goto :goto_2""")
# latch quiet 8 -> 4 + discard tail on quiet release
patch(SA, """    const/16 v0, 0x8

    if-lt p2, v0, :cond_8

    .line 91
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 92
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I""",
"""    const/16 v0, 0x4

    if-lt p2, v0, :cond_8

    .line 91
    sput-boolean v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latched:Z

    .line 92
    sput v4, Lcom/ousha/voiceaccess/fix/StreamAligner;->latchQuietChunks:I

    invoke-static {}, """ + AL + """->onLatchRelease()V

    const-string v0, ""

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    sput-object v0, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;""")
# latched append -> applyFullText (replace)
patch(SA, """    .line 100
    sget-object p2, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;""",
"""    invoke-static {p0}, """ + AL + """->applyFullText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;""")
# normal append+cap -> applyFullText (replace)
patch(SA, """    :cond_c
    sget-object p3, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/FlexMatch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    .line 117
    sget-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p3, 0x78

    if-le p0, p3, :cond_d

    .line 118
    sget-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    sget-object p4, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    sub-int/2addr p4, p3

    invoke-virtual {p0, p4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;""",
"""    :cond_c
    invoke-static {p0}, """ + AL + """->applyFullText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/ousha/voiceaccess/fix/StreamAligner;->cumulativeNorm:Ljava/lang/String;""")
# unchanged cumulative: poll worker result, else pending release
patch(SA, """    sget-object p3, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    goto/16 :goto_d""",
"""    sget-object p3, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastPartialNorm:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e

    invoke-static {p1, p0}, """ + MW + """->pollOrSubmit(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p3

    if-eqz p3, :pending_release

    move-object p1, p3

    goto :cond_f

    :pending_release
    sget-object p3, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireNorm:Ljava/lang/String;

    sget-wide v7, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    invoke-static {p2, p0, p3, v7, v8}, """ + AL + """->pollPending(ILjava/lang/String;Ljava/lang/String;J)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p3

    if-eqz p3, :goto_d

    sget-object p0, """ + AL + """->pendingNorm:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string p1, "pending-stable"

    invoke-static {p0, p0, v5, v6, p1}, Lcom/ousha/voiceaccess/fix/StreamAligner;->fire(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0""")
# match on worker thread
patch(SA, """    invoke-virtual {p1, p0}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p1

    .line 126
    if-nez p1, :cond_f

    return-object v1""",
"""    invoke-static {p1, p0}, """ + MW + """->pollOrSubmit(Lcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object p1

    .line 126
    if-nez p1, :cond_f

    return-object v1""")
# stash result in v10 at cond_f; command-null clears pending
patch(SA, """    .line 127
    :cond_f
    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object p3

    .line 128
    if-nez p3, :cond_10

    return-object v1""",
"""    .line 127
    :cond_f
    move-object v10, p1

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object p3

    .line 128
    if-nez p3, :cond_10

    invoke-static {}, """ + AL + """->clearPending()V

    return-object v1""")
# call-early: require active call + set pendingResult
patch(SA, """    sget-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    cmpl-double p1, p1, v9

    if-ltz p1, :cond_12

    .line 138
    const-string p1, "call-early\"""",
"""    sget-wide p1, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->lastScore:D

    cmpl-double p1, p1, v9

    if-ltz p1, :cond_12

    sget-boolean p1, """ + AL + """->callActive:Z

    if-eqz p1, :cond_12

    sput-object v10, """ + AL + """->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    .line 138
    const-string p1, "call-early\"""")
# wake-early: set pendingResult
patch(SA, """    :cond_15
    const-string p1, "wake-early\"""",
"""    :cond_15
    sput-object v10, """ + AL + """->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    const-string p1, "wake-early\"""")
# command gate: stability/prefix-hold/call gate via Aligner109.gate
patch(SA, """    .line 170
    :goto_c
    if-nez v4, :cond_26

    return-object v1

    .line 171
    :cond_26""",
"""    .line 170
    :goto_c
    if-nez v4, :cond_26

    invoke-static {}, """ + AL + """->clearPending()V

    return-object v1

    .line 171
    :cond_26
    invoke-static {p0, p2, v10}, """ + AL + """->gate(Ljava/lang/String;Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)I

    move-result v4

    if-nez v4, :gate_fire

    return-object v1

    :gate_fire""")
# reset(): clear aligner109 state
patch(SA, """.method public static reset()V
    .locals 1

    .line 53
    const-string v0, \"\"""",
""".method public static reset()V
    .locals 1

    invoke-static {}, """ + AL + """->resetState()V

    .line 53
    const-string v0, \"\"""")

# ---------- C. ListeningService ----------
# callActive set before onAudio (v3 dead there)
patch(LS, """    :cond_2
    invoke-static {v0, v1, v4, p1, p2}, Lcom/ousha/voiceaccess/fix/StreamAligner;->onAudio(Lcom/ousha/voiceaccess/engine/MisbarEngine;Lcom/ousha/voiceaccess/engine/RegistryMatcher;I[SI)Ljava/lang/String;""",
"""    :cond_2
    invoke-static {p0}, """ + AL + """->isCallActive(Landroid/content/Context;)Z

    move-result v3

    sput-boolean v3, """ + AL + """->callActive:Z

    invoke-static {v0, v1, v4, p1, p2}, Lcom/ousha/voiceaccess/fix/StreamAligner;->onAudio(Lcom/ousha/voiceaccess/engine/MisbarEngine;Lcom/ousha/voiceaccess/engine/RegistryMatcher;I[SI)Ljava/lang/String;""")
# fire: consume pendingResult, single match pass
patch(LS, """    :cond_3
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;J)V""",
"""    :cond_3
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    sget-object v3, """ + AL + """->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    const/4 v4, 0x0

    sput-object v4, """ + AL + """->pendingResult:Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V""")
# flush suppress: WAKE flush within 1500ms of a fire drops tail utterance
patch(LS, """    cmp-long v0, v2, v4

    if-ltz v0, :cond_2

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S""",
"""    cmp-long v0, v2, v4

    if-ltz v0, :cond_2

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v0, v1, :flush_ok

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/ousha/voiceaccess/fix/StreamAligner;->lastFireAtMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-gez v0, :flush_ok

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void

    :flush_ok
    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S""")
# flush call sites pass null result
patch(LS, """    invoke-direct {p0, v0, p1, p2}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;J)V

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;""",
"""    const/4 v3, 0x0

    invoke-direct {p0, v0, p1, p2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;""")
patch(LS, """    :cond_1
    invoke-direct {p0, v0, p1, p2}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;J)V

    :cond_2
    return-void
.end method

.method private final fixMaybeResetStream()V""",
"""    :cond_1
    const/4 v3, 0x0

    invoke-direct {p0, v0, p1, p2, v3}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V

    :cond_2
    return-void
.end method

.method private final fixMaybeResetStream()V""")
# handleRecognized signature + skip re-match when precomputed
patch(LS, ".method private final handleRecognized(Ljava/lang/String;J)V",
      ".method private final handleRecognized(Ljava/lang/String;JLcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;)V")
patch(LS, """    .line 586
    :cond_2
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;""",
"""    .line 586
    :cond_2
    if-eqz p4, :cond_2b

    move-object p1, p4

    const-string v0, "ma_fahemtesh"

    const/4 p3, 0x0

    goto/16 :cond_a

    :cond_2b
    iget-object p1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;""")

# ---------- D. TaughtStore cache ----------
patch(TS, ".method public final allRows()Ljava/util/List;",
      ".method public final queryRows()Ljava/util/List;")
patch(TS, """.method public final delete(J)I""",
""".method public final allRows()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ousha/voiceaccess/data/TaughtStore$TaughtRow;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/ousha/voiceaccess/fix/TaughtCache;->rows(Lcom/ousha/voiceaccess/data/TaughtStore;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final delete(J)I""")
patch(TS, """    invoke-virtual {p0, p1, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0""",
"""    invoke-virtual {p0, p1, p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return p0""")
patch(TS, """    invoke-virtual {p0, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void""",
"""    invoke-virtual {p0, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return-void""")
patch(TS, """    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/data/TaughtStore;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void""",
"""    invoke-virtual {p0, p1}, Lcom/ousha/voiceaccess/data/TaughtStore;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return-void""")
patch(TS, """    invoke-virtual {v3, v4, p0, v5}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    return-wide p0""",
"""    invoke-virtual {v3, v4, p0, v5}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return-wide p0""")
patch(TS, """    invoke-virtual {p0, p1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0""",
"""    invoke-virtual {p0, p1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {}, Lcom/ousha/voiceaccess/fix/TaughtCache;->invalidate()V

    return p0""")

# ---------- E. RegistryMatcher scan guard ----------
patch(RM, """    :goto_3
    if-ltz v1, :cond_7

    .line 222
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;""",
"""    :goto_3
    if-ltz v1, :cond_7

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p1, v1}, Lcom/ousha/voiceaccess/fix/ScanGuard;->reject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :guard_ok

    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getForm()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v7, v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->indexOf(Ljava/StringBuilder;Ljava/lang/String;I)I

    move-result v1

    goto :goto_3

    :guard_ok
    .line 222
    invoke-virtual {v9}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$Entry;->getCommand()Ljava/lang/String;""")

# ---------- F. TaughtFuzzy ----------
# F1 choose hangup trap removal (keep v13/v14/v15 consts used later)
import re
p = ROOT / TF
s = p.read_text(encoding="utf-8")
start = s.find('    .line 393\n    const-string v8, "\\u0627\\u0642\\u0641\\u0644\\u062a\\u0627"')
end = s.index('    .line 407\n    :cond_7', start) if start >= 0 else -1
if start >= 0:
    block = s[start:end]
    assert 'hangup-prefix' in block and 'return-object v0' in block
    s = s[:start] + """    const/4 v13, 0x6

    const-string v14, "route decoded="

    const-string v15, "SoutakFix"

""" + s[end:]
    p.write_text(s, encoding="utf-8"); count += 1; print(f"ok {count}: {TF} choose trap removed")
else:
    print("skip (applied): choose trap")
# F2 scoreDerivedClose trap removal
patch(TF, """    .line 827
    :cond_7
    const-string v7, "\\u0627\\u0642\\u0641\\u0644\\u062a\\u0627"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1c

    const-string v7, "\\u0621\\u0642\\u0641\\u0644\\u062a\\u0627"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1c

    .line 828
    const-string v7, "\\u0642\\u0641\\u0644\\u062a\\u0627"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    goto/16 :goto_b

    .line 829
    :cond_8""",
"""    .line 829
    :cond_7
    :cond_8""")
# F3 scoreDerivedClose inputs hoist
patch(TF, """.method private static scoreDerivedClose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;
    .locals 22""",
""".method private static scoreDerivedClose(Ljava/lang/String;Lcom/ousha/voiceaccess/engine/RegistryMatcher$LearnedEntry;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$Candidate;
    .locals 23""")
patch(TF, """    :cond_a
    nop

    .line 845
    nop

    .line 846
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;""",
"""    :cond_a
    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputs(Ljava/lang/String;)Ljava/util/List;

    move-result-object v22

    .line 846
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;""")
patch(TF, """    invoke-static/range {p0 .. p0}, Lcom/ousha/voiceaccess/fix/TaughtFuzzy;->inputs(Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;""",
"""    move-object v13, v22

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;""", n=2)
# F4 scorePhrases dedupe: locals + begin + shouldScan/record
patch(TF, """.method private static scorePhrases(Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;
    .locals 24""",
""".method private static scorePhrases(Ljava/lang/String;)Lcom/ousha/voiceaccess/fix/TaughtFuzzy$PhraseHit;
    .locals 27

    invoke-static {}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->begin()V""")
patch(TF, """    iget-wide v10, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v12, 0x3fee666666666666L    # 0.95

    cmpg-double v10, v10, v12

    if-gez v10, :cond_5

    .line 932
    const/16 v10, 0x80""",
"""    iget-wide v10, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    const-wide v12, 0x3fee666666666666L    # 0.95

    cmpg-double v10, v10, v12

    if-gez v10, :cond_5

    const/4 v10, 0x1

    aget-object v10, v6, v10

    iget-wide v24, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    move-wide v11, v24

    invoke-static {v10, v11, v12}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->shouldScan(Ljava/lang/String;D)Z

    move-result v10

    if-eqz v10, :cond_5

    const/4 v26, 0x1

    .line 932
    const/16 v10, 0x80""")
# row start: clear scanned flag v26 (anchor loop head)
patch(TF, """    :goto_0
    if-ge v4, v1, :cond_a

    aget-object v6, v0, v4""",
"""    :goto_0
    if-ge v4, v1, :cond_a

    const/4 v26, 0x0

    aget-object v6, v0, v4""")
# record at cond_5 when scanned
patch(TF, """    .line 943
    :cond_5
    iget-wide v9, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D""",
"""    .line 943
    :cond_5
    if-eqz v26, :dedupe_skip

    const/4 v9, 0x1

    aget-object v9, v6, v9

    move-wide v10, v24

    iget-wide v12, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->score:D

    invoke-static/range {v9 .. v13}, Lcom/ousha/voiceaccess/fix/PhraseScanDedupe;->record(Ljava/lang/String;DD)V

    :dedupe_skip
    iget-wide v9, v8, Lcom/ousha/voiceaccess/fix/FlexMatch$Scored;->whole:D""")

print(f"PATCHES APPLIED: {count}")
