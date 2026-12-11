#!/usr/bin/env python3
"""Moonshine removal (user order: Arabic engine only) + About fix."""
import re, shutil
from pathlib import Path

ROOT = Path.home() / "workspace/soutak-kefaya"
TREE = ROOT / "tree-full"
SMALI = TREE / "smali/com/ousha/voiceaccess"

def esc(s):
    return "".join(c if 32 <= ord(c) < 127 and c not in '"\\' else "\\u%04x" % ord(c) for c in s)

# assets + app class
shutil.rmtree(TREE / "assets/moonshine", ignore_errors=True)
(TREE / "assets/moonshine-LICENSE.txt").unlink(missing_ok=True)
for f in (SMALI / "engine").glob("MoonshineDictation*.smali"):
    f.unlink()
    print("removed", f.name)
print("removed assets/moonshine + license")

# field rename + metadata string in ListeningService
LS = SMALI / "service/ListeningService.smali"
t = LS.read_text(encoding="utf-8")
n = t.count("->moonshine:")
t = t.replace("->moonshine:", "->arabicDictation:")
t = t.replace(".field private moonshine:", ".field private arabicDictation:")
t = t.replace('"moonshine",', '"arabicDictation",')
assert "moonshine" not in t.lower(), [l for l in t.splitlines() if "moonshine" in l.lower()]
LS.write_text(t, encoding="utf-8")
print(f"field renames: {n + 1}")

# About: license text + version fallback
AB = SMALI / "ui/AboutActivity.smali"
t = AB.read_text(encoding="utf-8")
pat = re.compile(r"\.method private final readLicense\(\)Ljava/lang/String;\n.*?\n\.end method\n", re.S)
assert len(pat.findall(t)) == 1
license_text = esc("محرك السمع العربى: sherpa-onnx (رخصة Apache-2.0) بنموذج zipformer عربى، "
                   "بيشتغل أوف لاين بالكامل على التليفون. الإملاء والأوامر بنفس المحرك العربى.")
new = (".method private final readLicense()Ljava/lang/String;\n"
       "    .locals 0\n\n"
       f'    const-string p0, "{license_text}"\n\n'
       "    return-object p0\n.end method\n")
t = pat.sub(lambda m: new, t, count=1)
assert t.count('const-string p0, "1.0"') == 1
t = t.replace('const-string p0, "1.0"', 'const-string p0, "1.0.2"')

for old_s, new_s in [
    ("Powered by Moonshine AI", "محرك عربى أوف لاين — sherpa-onnx"),
    ("الإملاء الحر في البرنامج بيستخدم نموذج Moonshine Base Arabic v2 (رخصة مجتمع Moonshine — غير تجارية).",
     "الإملاء الحر والأوامر بنفس محرك السمع العربى (sherpa-onnx)، أوف لاين بالكامل."),
    ("رخصة Moonshine", "رخصة المحرك"),
]:
    assert t.count(esc(old_s)) == 1, old_s
    t = t.replace(esc(old_s), esc(new_s))
assert "moonshine" not in t.lower()
AB.write_text(t, encoding="utf-8")
print("About license/version fixed")
print("PATCH2 OK")
