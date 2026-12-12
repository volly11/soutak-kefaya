"""patch112b: noteRouted after successful route (Fix112 same-command guard).
Applied on top of patch112.py's tree-1.0.12. Two sites:
- handleRecognized cond_f (route at :cond_f)
- fixMaybeFlushUtterance one-breath path (route before :fix112_noclear2)
Inserts Fix112.noteRouted(command) inside the route-success branch
(where lastPolledText is cleared). Idempotent: refuses if already present.
"""
import pathlib, sys
tree = pathlib.Path(__file__).parent.parent / 'tree-1.0.12'
ls = tree / 'smali/com/ousha/voiceaccess/service/ListeningService.smali'
s = ls.read_text(encoding='utf-8')
if 'Fix112;->noteRouted' in s:
    print('already applied'); sys.exit(0)

# --- cond_f: p1 = MatchResult, v0 free after the null iput ---
old_f = '''    move-result v0

    if-eqz v0, :fix112_noclear

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    :fix112_noclear
'''
new_f = '''    move-result v0

    if-eqz v0, :fix112_noclear

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/Fix112;->noteRouted(Ljava/lang/String;)V

    :fix112_noclear
'''
assert s.count(old_f) == 1, f'cond_f anchor count={s.count(old_f)}'
s = s.replace(old_f, new_f)

# --- one-breath path: v2 = MatchResult, v0 free after the null iput ---
old_o = '''    move-result v0

    if-eqz v0, :fix112_noclear2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    :fix112_noclear2
'''
new_o = '''    move-result v0

    if-eqz v0, :fix112_noclear2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ousha/voiceaccess/service/ListeningService;->lastPolledText:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/ousha/voiceaccess/engine/RegistryMatcher$MatchResult;->getCommand()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ousha/voiceaccess/fix/Fix112;->noteRouted(Ljava/lang/String;)V

    :fix112_noclear2
'''
assert s.count(old_o) == 1, f'one-breath anchor count={s.count(old_o)}'
s = s.replace(old_o, new_o)
ls.write_text(s, encoding='utf-8')
print('patch112b applied: noteRouted x2 in ListeningService')
