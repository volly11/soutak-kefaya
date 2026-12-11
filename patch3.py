#!/usr/bin/env python3
"""Round 2: utterance-buffered verify (simulator flaw #1), يا بطل default
with model-produced forms, OPEN_CAMERA form, decode-loop in transcribeOnce."""
import json
from pathlib import Path

ROOT = Path.home() / "workspace/soutak-kefaya"
TREE = ROOT / "tree-full"
SMALI = TREE / "smali/com/ousha/voiceaccess"
LS = SMALI / "service/ListeningService.smali"

def esc(s):
    return "".join(c if 32 <= ord(c) < 127 and c not in '"\\' else "\\u%04x" % ord(c) for c in s)

def patch(path, old, new, count=1):
    t = path.read_text(encoding="utf-8")
    n = t.count(old)
    assert n == count, f"{path.name}: expected {count} of {old[:70]!r}, found {n}"
    path.write_text(t.replace(old, new), encoding="utf-8")
    print(f"patched {path.name}: {old[:50]!r}")

# 1. pre-roll drain -> utterance buffer (was engine.feed)
patch(LS, """    iget-object v3, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    array-length v9, v2

    invoke-virtual {v3, v2, v9}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->feed([SI)V
""", """    array-length v9, v2

    invoke-direct {v1, v2, v9}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V
""")

# 2. FEED non-dictation: buffer instead of stream feed/poll/delta-match
patch(LS, """    :try_start_5
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-virtual {v2, v4, v10}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->feed([SI)V

    .line 492
    iget-object v2, v1, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->pollText()Ljava/lang/String;

    move-result-object v2

    .line 493
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/2addr v3, v5

    if-eqz v3, :cond_10

    invoke-direct {v1, v2, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;J)V
    :try_end_5
""", """    :try_start_5
    invoke-direct {v1, v4, v10}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V
    :try_end_5
""")

# 3. IDLE non-dictation: flush utterance after 700 ms silence
patch(LS, """    if-eqz v2, :cond_f

    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->handleDictationSilence(J)V

    :cond_f
    move v9, v5
""", """    if-eqz v2, :cond_fix_flush

    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->handleDictationSilence(J)V

    goto :cond_f

    :cond_fix_flush
    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeFlushUtterance(J)V

    :cond_f
    move v9, v5
""")

# 4. helpers: fixBufferAppend + fixMaybeFlushUtterance (+ one-breath remainder)
helpers = '''
.method private final fixBufferAppend([SI)V
    .locals 3

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const v1, 0x75300

    if-ge v0, v1, :cond_fix_buf_done

    const/4 v0, 0x0

    :goto_fix_buf
    if-ge v0, p2, :cond_fix_buf_done

    aget-short v1, p1, v0

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_fix_buf

    :cond_fix_buf_done
    return-void
.end method

.method private final fixMaybeFlushUtterance(J)V
    .locals 8

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_fix_flush_done

    iget-wide v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastSpeechMs:J

    sub-long v2, p1, v0

    const-wide/16 v4, 0x2bc

    cmp-long v0, v2, v4

    if-ltz v0, :cond_fix_flush_done

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S

    move-result-object v0

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    array-length v1, v0

    const/16 v2, 0x1f40

    if-ge v1, v2, :cond_fix_flush_go

    const-string v1, "SoutakFix"

    const-string v2, "utterance too short, dropped"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_fix_flush_go
    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/MisbarEngine;

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/engine/MisbarEngine;->transcribeOnce([S)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SoutakFix"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "utterance decoded: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_fix_flush_done

    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    sget-object v2, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    if-ne v1, v2, :cond_fix_flush_handle

    sget-object v1, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;

    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    if-eqz v2, :cond_fix_flush_handle

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v2

    if-eqz v2, :cond_fix_flush_handle

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WAKE_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_fix_flush_handle

    invoke-direct {p0, v0, p1, p2}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;J)V

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getMatchedForm()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v2

    if-eqz v2, :cond_fix_flush_done

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WAKE_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_fix_flush_done

    sget-object v3, Lcom/ousha/voiceaccess/service/SoutakService;->Companion:Lcom/ousha/voiceaccess/service/SoutakService$Companion;

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/SoutakService$Companion;->getInstance()Lcom/ousha/voiceaccess/service/SoutakService;

    move-result-object v3

    if-eqz v3, :cond_fix_flush_done

    invoke-virtual {v3}, Lcom/ousha/voiceaccess/service/SoutakService;->getRouter()Lcom/ousha/voiceaccess/service/CommandRouter;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Lcom/ousha/voiceaccess/service/CommandRouter;->route(Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;Ljava/lang/String;)Z

    sget-object v1, Lcom/ousha/voiceaccess/service/ListeningService$Mode;->WAKE:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    iput-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->mode:Lcom/ousha/voiceaccess/service/ListeningService$Mode;

    invoke-direct {p0}, Lcom/ousha/voiceaccess/service/ListeningService;->fixResetStream()V

    return-void

    :cond_fix_flush_handle
    invoke-direct {p0, v0, p1, p2}, Lcom/ousha/voiceaccess/service/ListeningService;->handleRecognized(Ljava/lang/String;J)V

    :cond_fix_flush_done
    return-void
.end method
'''
t = LS.read_text(encoding="utf-8")
assert ".method private final fixMaybeFlushUtterance" not in t
LS.write_text(t.rstrip() + "\n" + helpers, encoding="utf-8")
print("buffered-verify helpers appended")

# 5. notification + wizard ready text back to يا بطل (default, proven in sim)
patch(LS, esc("بسمع… قول «يا رادار»"), esc("بسمع… قول «يا بطل»"))
WIZ = SMALI / "ui/SetupWizardActivity.smali"
patch(WIZ, esc("قول «يا رادار» وهيرد «جاهز»"), esc("قول «يا بطل» وهيرد «جاهز»"))

# 6. transcribeOnce decode loop (was single decode per chunk)
ME = SMALI / "engine/MisbarEngine.smali"
patch(ME, """    .line 274
    :cond_4
    invoke-virtual {v0, v6, v5}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    .line 275
    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    :cond_5
""", """    .line 274
    :cond_4
    invoke-virtual {v0, v6, v5}, Lcom/k2fsa/sherpa/onnx/OnlineStream;->acceptWaveform([FI)V

    :fix_decode_loop
    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->isReady(Lcom/k2fsa/sherpa/onnx/OnlineStream;)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v1, v0}, Lcom/k2fsa/sherpa/onnx/OnlineRecognizer;->decode(Lcom/k2fsa/sherpa/onnx/OnlineStream;)V

    goto :fix_decode_loop

    :cond_5
""")

# 7. registry: يا بطل forms (model-produced) + OPEN_CAMERA كامير
reg_path = TREE / "assets/registry.json"
reg = json.loads(reg_path.read_text(encoding="utf-8"))
for row in reg["proven"]:
    if row["command"] == "WAKE_BATAL":
        row["forms"] = ["يابطل", "يابطر", "يابطن", "يابت"]
        row["status"] = "proven"
        row["note"] = ("Forms produced by the model itself in simulator probe "
                       "2026-12-10 (TTS clear+noise); user-voice enrollment "
                       "still available to add his own forms.")
    if row["command"] == "OPEN_CAMERA" and "كامير" not in row["forms"]:
        row["forms"] = row["forms"] + ["كامير"]
reg_path.write_text(json.dumps(reg, ensure_ascii=False), encoding="utf-8")
print("registry WAKE_BATAL forms + OPEN_CAMERA form added")
print("PATCH3 OK")
