"""patch112c: repair the inverted StreamAligner branches from patch112.py.
Audit 2026-12-12 found both insertions inverted vs the 1.0.11 baseline
(truth-table proof in AUDIT-branch-1.0.12.md):
- cond_24 wrote `if-nez p1, :goto_b` (E=0 fired, E=1 needed ref).
- cond_26 wrote `if-nez v4, :gate_fire` (ref FALSE fired, ref TRUE gated).
This rewrites both sites to preserve the baseline EXACTLY when
referenceEarlyOk is false, and add the reference path only when true.
Idempotent: refuses if the corrected text is already present.
"""
import pathlib, sys
tree = pathlib.Path(__file__).parent.parent / 'tree-1.0.12'
sa = tree / 'smali/com/ousha/voiceaccess/fix/StreamAligner.smali'
s = sa.read_text(encoding='utf-8')
if 'fix112_check_ref' in s and 'fix112_call_gate' in s:
    print('already repaired'); sys.exit(0)

old_24 = '''    move-result p1

    if-nez p1, :goto_b

    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_b'''
new_24 = '''    move-result p1

    if-eqz p1, :fix112_check_ref

    goto :goto_b

:fix112_check_ref
    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_b'''
assert s.count(old_24) == 1, f'cond_24 anchor count={s.count(old_24)}'
s = s.replace(old_24, new_24)

old_26 = '''    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result v4

    if-nez v4, :gate_fire

    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/Aligner109;->gate(Ljava/lang/String;Ljava/lang/String;)I'''
new_26 = '''    invoke-static {}, Lcom/ousha/voiceaccess/fix/Fix112;->referenceEarlyOk()Z

    move-result v4

    if-eqz v4, :fix112_call_gate

    goto :gate_fire

:fix112_call_gate
    invoke-static {p0, p2}, Lcom/ousha/voiceaccess/fix/Aligner109;->gate(Ljava/lang/String;Ljava/lang/String;)I'''
assert s.count(old_26) == 1, f'cond_26 anchor count={s.count(old_26)}'
s = s.replace(old_26, new_26)
sa.write_text(s, encoding='utf-8')
print('patch112c applied: StreamAligner cond_24/cond_26 polarity repaired')
