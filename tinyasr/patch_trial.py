#!/usr/bin/env python3
"""TinyASR trial patch for tree-trial (copy of tree-1.0.12).

Steps:
 1. Install the 5 new smali files (TinyAsrEngine, TinyAsrJni,
    ArabicTextAdapter, TinyAsrFallback, rewired ArabicDictation).
 2. Delete MisbarEngine smali + the whole com/k2fsa sherpa Java API tree.
 3. Delete sherpa native libs + the ousha_sherpa model assets.
 4. Install libtinyasr.so.
 5. Rename the engine type in the 3 call-site files.
 6. Replace PhonemeNormalizer with ArabicTextAdapter at the 3
    engine-output sites (handleRecognized, flush WAKE branch,
    VoiceTranscriber). The dictation flushUtterance site is left as-is
    (pre-existing dead stop-phrase check; not trial scope).
 7. Hook TinyAsrFallback.transcribeBest into fixMaybeFlushUtterance.
 8. Version bump: vc14 / vn 1.0.12-tinyasr.

Every replacement asserts its pattern occurs exactly once; the script
aborts on any mismatch. Idempotent-ish: re-running on an already
patched tree fails the assertions (good — no silent double-patch).
"""
import pathlib
import shutil
import sys

W = pathlib.Path("/home/hatch/workspace/soutak-kefaya/tinyasr-work")
TREE = W / "tree-trial"
SMALI = W / "build" / "smali"


def die(msg):
    print("PATCH FAIL: " + msg, file=sys.stderr)
    sys.exit(1)


def read(p):
    return p.read_text()


def write(p, s):
    p.write_text(s)


def replace_once(path, old, new, label):
    s = read(path)
    n = s.count(old)
    if n != 1:
        die(f"{label}: pattern found {n}x in {path} (want 1)")
    write(path, s.replace(old, new))
    print(f"  ok: {label}")


def replace_all(path, old, new, label):
    s = read(path)
    n = s.count(old)
    if n == 0:
        die(f"{label}: pattern found 0x in {path}")
    write(path, s.replace(old, new))
    print(f"  ok: {label} ({n}x)")


# ---- 1. install new smali -------------------------------------------
NEW_FILES = [
    ("com/ousha/voiceaccess/engine/TinyAsrEngine.smali", "engine"),
    ("com/ousha/voiceaccess/engine/TinyAsrJni.smali", "engine"),
    ("com/ousha/voiceaccess/engine/ArabicTextAdapter.smali", "engine"),
    ("com/ousha/voiceaccess/fix/TinyAsrFallback.smali", "fix"),
    ("com/ousha/voiceaccess/fix/ArabicDictation.smali", "fix"),
]
for rel, _ in NEW_FILES:
    src = SMALI / rel
    dst = TREE / "smali" / rel
    if not src.exists():
        die(f"missing built smali: {src}")
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dst)
    print(f"  ok: installed {rel}")

# ---- 2. delete MisbarEngine + sherpa Java API ------------------------
for rel in [
    "smali/com/ousha/voiceaccess/engine/MisbarEngine.smali",
    "smali/com/ousha/voiceaccess/engine/MisbarEngine$Companion.smali",
]:
    p = TREE / rel
    if p.exists():
        p.unlink()
        print(f"  ok: deleted {rel}")
    else:
        die(f"expected to delete, missing: {rel}")

k2 = TREE / "smali" / "com" / "k2fsa"
if k2.exists():
    n = sum(1 for _ in k2.rglob("*.smali"))
    shutil.rmtree(k2)
    print(f"  ok: deleted smali/com/k2fsa ({n} files)")
else:
    die("smali/com/k2fsa missing")

# ---- 3. delete sherpa libs + model assets ----------------------------
for rel in [
    "lib/arm64-v8a/libonnxruntime.so",
    "lib/arm64-v8a/libsherpa-onnx-c-api.so",
    "lib/arm64-v8a/libsherpa-onnx-cxx-api.so",
    "lib/arm64-v8a/libsherpa-onnx-jni.so",
]:
    p = TREE / rel
    if p.exists():
        p.unlink()
        print(f"  ok: deleted {rel}")
    else:
        die(f"expected to delete, missing: {rel}")

ousha = TREE / "assets" / "ousha_sherpa"
if ousha.exists():
    shutil.rmtree(ousha)
    print("  ok: deleted assets/ousha_sherpa")
else:
    die("assets/ousha_sherpa missing")

# ---- 4. install libtinyasr.so ---------------------------------------
so_src = W / "libtinyasr.so"
so_dst = TREE / "lib" / "arm64-v8a" / "libtinyasr.so"
if not so_src.exists():
    die(f"missing {so_src}")
shutil.copyfile(so_src, so_dst)
print(f"  ok: installed lib/arm64-v8a/libtinyasr.so "
      f"({so_dst.stat().st_size} B)")

# ---- 5. engine type rename in call-site files -----------------------
OLD_T = "Lcom/ousha/voiceaccess/engine/MisbarEngine;"
NEW_T = "Lcom/ousha/voiceaccess/engine/TinyAsrEngine;"
for rel in [
    "smali/com/ousha/voiceaccess/service/ListeningService.smali",
    "smali/com/ousha/voiceaccess/fix/StreamAligner.smali",
    "smali/com/ousha/voiceaccess/ui/VoiceTranscriber.smali",
]:
    replace_all(TREE / rel, OLD_T, NEW_T, f"engine rename in {rel}")

# ---- 6. PhonemeNormalizer -> ArabicTextAdapter (3 sites) -------------
LS = TREE / "smali/com/ousha/voiceaccess/service/ListeningService.smali"
VT = TREE / "smali/com/ousha/voiceaccess/ui/VoiceTranscriber.smali"

# 6a. handleRecognized: normalize(p1) -> adapt(p1), result in p2.
replace_once(LS,
             "    sget-object p2, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;\n"
             "\n"
             "    invoke-virtual {p2, p1}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object p2\n",
             "    invoke-static {p1}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->adapt(Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object p2\n",
             "handleRecognized adapt")

# 6b. fixMaybeFlushUtterance WAKE branch: normalize(v0) -> adapt(v0).
# (The dictation flushUtterance site shares the v1/v0 shape, so the
# pattern includes the following matcher iget, which only the WAKE
# branch has; the dictation site is deliberately left untouched.)
replace_once(LS,
             "    sget-object v1, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;\n"
             "\n"
             "    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object v1\n"
             "\n"
             "    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;\n",
             "    invoke-static {v0}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->adapt(Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object v1\n"
             "\n"
             "    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;\n",
             "flush WAKE-branch adapt")

# 6c. VoiceTranscriber.transcribe: normalize(p0) -> adapt(p0).
replace_once(VT,
             "    sget-object p1, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->INSTANCE:Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;\n"
             "\n"
             "    invoke-virtual {p1, p0}, Lcom/ousha/voiceaccess/engine/PhonemeNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object p0\n",
             "    invoke-static {p0}, Lcom/ousha/voiceaccess/engine/ArabicTextAdapter;->adapt(Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object p0\n",
             "VoiceTranscriber adapt")

# ---- 7. fallback hook in fixMaybeFlushUtterance ---------------------
# 7a. one more local (v8) to hold the utterance samples across the call.
replace_once(LS,
             ".method private final fixMaybeFlushUtterance(J)V\n"
             "    .locals 8\n",
             ".method private final fixMaybeFlushUtterance(J)V\n"
             "    .locals 9\n",
             "flush .locals 8 -> 9")

# 7b. save the samples right after toShortArray. (flushUtterance's
# dictation site shares the toShortArray shape, so the pattern includes
# the following 0x1f40 length check, which only the flush site has.)
replace_once(LS,
             "    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S\n"
             "\n"
             "    move-result-object v0\n"
             "\n"
             "    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;\n"
             "\n"
             "    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V\n"
             "\n"
             "    array-length v1, v0\n"
             "\n"
             "    const/16 v2, 0x1f40\n",
             "    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toShortArray(Ljava/util/Collection;)[S\n"
             "\n"
             "    move-result-object v0\n"
             "\n"
             "    move-object v8, v0\n"
             "\n"
             "    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->utterance:Ljava/util/ArrayList;\n"
             "\n"
             "    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V\n"
             "\n"
             "    array-length v1, v0\n"
             "\n"
             "    const/16 v2, 0x1f40\n",
             "flush save samples in v8")

# 7c. route transcribeOnce through TinyAsrFallback.transcribeBest.
replace_once(LS,
             "    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;\n"
             "\n"
             "    invoke-virtual {v1, v0}, Lcom/ousha/voiceaccess/engine/TinyAsrEngine;->transcribeOnce([S)Ljava/lang/String;\n"
             "\n"
             "    move-result-object v0\n",
             "    iget-object v1, p0, Lcom/ousha/voiceaccess/service/ListeningService;->engine:Lcom/ousha/voiceaccess/engine/TinyAsrEngine;\n"
             "\n"
             "    iget-object v2, p0, Lcom/ousha/voiceaccess/service/ListeningService;->matcher:Lcom/ousha/voiceaccess/engine/RegistryMatcher;\n"
             "\n"
             "    invoke-static {v1, v8, v2, v0}, Lcom/ousha/voiceaccess/fix/TinyAsrFallback;->transcribeBest(Lcom/ousha/voiceaccess/engine/TinyAsrEngine;[SLcom/ousha/voiceaccess/engine/RegistryMatcher;Ljava/lang/String;)Ljava/lang/String;\n"
             "\n"
             "    move-result-object v0\n",
             "flush fallback hook")

# ---- 8. version bump -------------------------------------------------
YML = TREE / "apktool.yml"
replace_once(YML, "  versionCode: 13\n", "  versionCode: 14\n",
             "versionCode 13 -> 14")
replace_once(YML, '  versionName: 1.0.12\n', '  versionName: 1.0.12-tinyasr\n',
             'versionName -> 1.0.12-tinyasr')

print("PATCH OK")
