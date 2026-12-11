#!/usr/bin/env python3
"""Round 3: contiguous utterance buffering, wake-priority matching,
model forms كمير / ياردر."""
import json
from pathlib import Path

ROOT = Path.home() / "workspace/soutak-kefaya"
TREE = ROOT / "tree-full"
LS = TREE / "smali/com/ousha/voiceaccess/service/ListeningService.smali"

def patch(path, old, new, count=1):
    t = path.read_text(encoding="utf-8")
    n = t.count(old)
    assert n == count, f"{path.name}: expected {count} of {old[:70]!r}, found {n}"
    path.write_text(t.replace(old, new), encoding="utf-8")
    print(f"patched {path.name}: {old[:50]!r}")

# 1. IDLE frames join an in-progress utterance (contiguous audio)
patch(LS, """    :cond_fix_flush
    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeFlushUtterance(J)V
""", """    :cond_fix_flush
    invoke-direct {v1, v4, v10}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppendIfStarted([SI)V

    invoke-direct {v1, v11, v12}, Lcom/ousha/voiceaccess/service/ListeningService;->fixMaybeFlushUtterance(J)V
""")

# 2. wake-priority: scan matchAll for WAKE_* before falling back to match()
patch(LS, """    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    if-eqz v2, :cond_fix_flush_handle

    invoke-virtual {v2, v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->match(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v2

    if-eqz v2, :cond_fix_flush_handle
""", """    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    if-eqz v2, :cond_fix_flush_handle

    invoke-direct {p0, v1}, Lcom/ousha/voiceaccess/service/ListeningService;->fixWakeMatch(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    move-result-object v2

    if-eqz v2, :cond_fix_flush_handle
""")

helpers = '''
.method private final fixBufferAppendIfStarted([SI)V
    .locals 1

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_fix_bufis_done

    invoke-direct {p0, p1, p2}, Lcom/ousha/voiceaccess/service/ListeningService;->fixBufferAppend([SI)V

    :cond_fix_bufis_done
    return-void
.end method

.method private final fixWakeMatch(Ljava/lang/String;)Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;
    .locals 6

    iget-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;

    if-eqz v0, :cond_fix_wm_none

    invoke-virtual {v0, p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher;->matchAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_fix_wm
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_fix_wm_none

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;

    invoke-virtual {v1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WAKE_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :goto_fix_wm

    return-object v1

    :cond_fix_wm_none
    const/4 v0, 0x0

    return-object v0
.end method
'''
t = LS.read_text(encoding="utf-8")
assert ".method private final fixWakeMatch" not in t
LS.write_text(t.rstrip() + "\n" + helpers, encoding="utf-8")
print("contiguous + wake-priority helpers appended")

# 3. registry forms from model decodes
reg_path = TREE / "assets/registry.json"
reg = json.loads(reg_path.read_text(encoding="utf-8"))
for row in reg["proven"]:
    if row["command"] == "OPEN_CAMERA" and "كمير" not in row["forms"]:
        row["forms"] = row["forms"] + ["كمير"]
    if row["command"] == "WAKE_RADAR" and "ياردر" not in row["forms"]:
        row["forms"] = row["forms"] + ["ياردر"]
reg_path.write_text(json.dumps(reg, ensure_ascii=False), encoding="utf-8")
print("registry forms كمير + ياردر added")
print("PATCH4 OK")
