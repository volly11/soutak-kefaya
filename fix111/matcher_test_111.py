#!/usr/bin/env python3
# 1.0.9 gate port: resume108/matcher_test.py (1.0.8 faithful port) updated with the
# exact 1.0.9 deltas verified by smali diff tree-1.0.8 -> tree-1.0.9 (2026-12-11):
#  - RegistryMatcher.scanInternal: only change = ScanGuard.reject hook (registry loop)
#  - TaughtFuzzy: hangup-prefix trap deleted in choose() AND scoreDerivedClose();
#    scorePhrases per-code dedupe (PhraseScanDedupe.begin/shouldScan/record);
#    scoreDerivedClose inputs() hoisted to inputsCache109 (behaviour-identical);
#    PHRASES clinit + FlexMatch.smali byte-identical to 1.0.8 (diff-verified), so
#    PHRASES still read from /tmp/jadx108 jadx source == tree-1.0.9 clinit table.
#  - registry.json tree-1.0.9 identical to tree-1.0.8 (diff-verified), path updated.
#  - Aligner109 gate/applyFullText ported from fix109/src/.../Aligner109.java for
#    prefix + CTC-revision modes. ScanGuard/PhraseScanDedupe ported verbatim from
#    fix109/src. No exact-variant early exit exists in tree-1.0.9 scorePhrases
#    (no 0.999 const in smali) -- dedupe only.
import re, json, time, sys
from dataclasses import dataclass, field

# ---------- FlexMatch ----------
WAKE_FORMS = ["يابطل","يابطر","يابطن","يابت","يابط","تبطل","تبطر"]
NUMBER_FORMS = [["3","قلاتا"],["4","اربعت"],["5","عمست"],["5","مست"],["6","ستت"],["7","سبعت"],
 ["8","تتمانيت"],["9","كس"],["10","عشرت"],["20","شرين"],["30","تلاتين"],["40","اربعين"],["50","مسين"],["60","سكين"]]
CONFUSIONS = {"ق":"ءكغ","ك":"ءقت","غ":"ققخ","خ":"عحم","ل":"رمين","م":"نبل","ن":"مل","ب":"فم","ف":"بسقخ",
 "س":"صفزت","ص":"سف","د":"ضت","ض":"د","ت":"طديس","ط":"تر","ع":"ءخش","ش":"جسع","ج":"ش","ر":"لنط",
 "ح":"خ","ز":"ذسد","ث":"س","ذ":"ز","ي":"تا","ا":"ءي","ء":"عقاك","و":"ء","ه":"ت","ة":"ت"}

def is_strip(cp):
    return cp==1600 or 1611<=cp<1632 or cp==1648 or 1750<=cp<1757 or 1759<=cp<1765 or 1767<=cp<1769 or 1770<=cp<1774

def flex_normalize(s):
    if s is None: return ""
    out=[]; prev=-1
    for ch in s:
        cp=ord(ch)
        if cp in (32,160): continue
        if cp==1765: cp=1608
        elif cp==1766: cp=1610
        if is_strip(cp): continue
        if cp in (1577,1607): cp=1578
        elif cp==1609: cp=1610
        elif cp in (1571,1573,1570): cp=1575
        elif cp==1572: cp=1608
        elif cp==1574: cp=1610
        if cp!=prev: out.append(chr(cp)); prev=cp
    return "".join(out)

def phoneme_normalize(s):  # RegistryMatcher side: no ة/ه->ت in loop, replace after; no ى/أ folding
    out=[]; prev=-1
    for ch in s:
        cp=ord(ch)
        if cp in (32,160): continue
        if cp==1765: cp=1608
        elif cp==1766: cp=1610
        if is_strip(cp): continue
        if cp!=prev: out.append(chr(cp)); prev=cp
    return "".join(out).replace("ة","ت").replace("ه","ت")

def is_weak(c): return c in "ايوء"
def pair(c,c2,a,b): return (c==a and c2==b) or (c==b and c2==a)
P40=[("ب","ف"),("ت","ك"),("خ","ع"),("خ","م"),("د","ض"),("د","ت"),("س","ف"),("ص","س"),("ص","ف"),
     ("ع","ش"),("غ","ت"),("غ","ق"),("ق","ء"),("ق","ك"),("ل","ن"),("م","ن"),("م","ب")]
P45=[("ط","ت"),("ط","ك"),("ك","ق"),("ز","ذ"),("ث","س"),("غ","خ"),("ل","ر"),("ط","ر"),("ح","خ"),
     ("ج","ش"),("ع","ء"),("ل","ي"),("ل","م"),("ف","خ"),("ش","س")]
P55=[("س","ز"),("د","ز"),("ب","م"),("ن","م"),("ر","ن"),("ف","ق")]
def sub_cost(c,c2):
    if c==c2: return 0.0
    if is_weak(c) and is_weak(c2): return 0.35
    if any(pair(c,c2,a,b) for a,b in P40): return 0.4
    if any(pair(c,c2,a,b) for a,b in P45): return 0.45
    if pair(c,c2,"ي","ت"): return 0.3
    if any(pair(c,c2,a,b) for a,b in P55): return 0.55
    return 1.0
DEL={"ء":0.2,"ا":0.3,"ر":0.5,"ع":0.4,"ق":0.35,"ك":0.25,"ل":0.5,"م":0.6,"ن":0.6,"و":0.35,"ي":0.35}
def del_cost(c): return DEL.get(c,0.9)
def ins_cost(c):
    if is_weak(c): return 0.3
    if c in "لرن": return 0.5
    return 0.7

@dataclass
class Align: score:float=0; windowEnd:int=0; coverage:float=0
@dataclass
class Scored: form:str=""; score:float=0; whole:float=0; tail:float=0; coverage:float=0; windowEnd:int=0

def align(inp, form, tail_pen=0.15, first_hard=False, lead_pen=0.0):
    # inp=heard, form=expected. Local alignment: leading heard chars cost lead_pen*ins,
    # trailing heard chars after best window cost tail_pen*ins.
    n,m=len(inp),len(form)
    if m==0 or n==0: return Align()
    denom=sum(del_cost(c) for c in form)
    D=[[0.0]*(n+1) for _ in range(m+1)]
    for j in range(1,n+1): D[0][j]=D[0][j-1]+ins_cost(inp[j-1])*lead_pen
    for i in range(1,m+1):
        dc=del_cost(form[i-1])
        if first_hard and i==1: dc=max(dc,0.9)
        D[i][0]=D[i-1][0]+dc
    for i in range(1,m+1):
        dc=del_cost(form[i-1])
        if first_hard and i==1: dc=max(dc,0.9)
        for j in range(1,n+1):
            D[i][j]=min(D[i-1][j-1]+sub_cost(form[i-1],inp[j-1]),
                        D[i-1][j]+dc, D[i][j-1]+ins_cost(inp[j-1]))
    suffix=[0.0]*(n+1)
    for j in range(n-1,-1,-1): suffix[j]=suffix[j+1]+ins_cost(inp[j])
    best=float("inf"); wend=0
    for j in range(n+1):
        v=D[m][j]+suffix[j]*tail_pen
        if v<best: best,wend=v,j
    a=Align(max(0.0,1-best/denom),wend,0)
    a.coverage=traceback(inp,form,D,wend,first_hard)
    return a

def traceback(inp,form,D,wend,first_hard):
    total=sum(1 for c in form if not is_weak(c)); hit=0
    i,j=len(form),wend
    while i>0:
        dc=del_cost(form[i-1])
        if first_hard and i==1: dc=max(dc,0.9)
        if j>0 and abs(D[i][j]-(D[i-1][j-1]+sub_cost(form[i-1],inp[j-1])))<1e-9:
            if not is_weak(form[i-1]) and sub_cost(form[i-1],inp[j-1])<=0.55: hit+=1
            i-=1; j-=1; continue
        if abs(D[i][j]-(D[i-1][j]+dc))<1e-9: i-=1
        elif j>0: j-=1
        else: i-=1
    return 1.0 if total==0 else hit/total

def distinctive_token(form, tokens):
    best=None
    if tokens:
        for t in tokens:
            if t:
                nt=flex_normalize(t)
                if len(nt)>=3 and (best is None or len(nt)>len(best)): best=nt
    if best is None:
        return form[-7:] if len(form)>7 else form
    if best not in form and len(form)>len(best):
        return form[-len(best):]
    return best

SCORE_FORM_CALLS=[0]
INPUTS_CALLS=[0]
def score_form(inp, form, tokens=None, tail_pen=0.15, first_hard=False, lead_pen=0.0):
    SCORE_FORM_CALLS[0]+=1
    a=align(inp,form,tail_pen,first_hard,lead_pen)
    s=Scored(form,a.score,a.score,a.score,a.coverage,a.windowEnd)
    tok=distinctive_token(form,tokens)
    if tok and 3<=len(tok)<len(form):
        s.tail=align(inp,tok,tail_pen,False,lead_pen).score
        s.score=s.whole*0.55+s.tail*0.45
        if s.tail<0.6: s.score=min(s.score,0.5)
    return s

def variants(s):
    out=[s]
    for i,c in enumerate(s):
        if c=="ك":
            v=s[:i]+s[i+1:]
            if v not in out: out.append(v)
    if len(s)>3 and s[0] in "اء":
        if s[1:] not in out: out.append(s[1:])
    return out

RADAR_FORMS = ["يارادار","يارادر","يارادا","يالادار","يرادار","يارادارر"]
def score_wake(inp, learned_forms=None):
    # 1.0.11 Fix111.scoreWake: batal gate only for batal family; radar family
    # gated on ر+د presence; learned wake forms always scored.
    best=None
    def consider(forms):
        nonlocal best
        for f in forms:
            s=score_form(inp,f,None,0.5,True,0.25)
            if best is None or s.score>best.score: best=s
    if "ب" in inp and any(c in inp for c in "طتك"):
        consider(WAKE_FORMS)
    if len(inp)>=6 and "ر" in inp and "د" in inp and (inp.startswith("يا") or inp.startswith("ير")):
        consider(RADAR_FORMS)
    for f in (learned_forms or []):
        if f:
            nf=flex_normalize(f)
            if len(nf)>=3 and (len(inp)>=6 or len(nf)<=5):
                s=score_form(inp,nf,None,0.5,True,0.25)
                if best is None or s.score>best.score: best=s
    if best is None:
        return Scored(WAKE_FORMS[0],0,0,0,0,0)
    return best

def score_numbers(inp, extra=None):
    forms=[list(x) for x in NUMBER_FORMS]+(extra or [])
    best=None; second=0.0; second_len=0
    for num,form in forms:
        nf=flex_normalize(form)
        s=score_form(inp,nf,None,0.5,False,0.5)
        take=True
        if best is not None and s.score<=best[1].score+1e-9 and (abs(s.score-best[1].score)>1e-9 or len(nf)<=len(best[1].form)):
            take=False
        if take:
            if best is not None and best[0]!=num and best[1].score>second:
                second,second_len=best[1].score,len(best[1].form)
            best=(num,s)
        elif num!=best[0] and s.score>second:
            second,second_len=s.score,len(nf)
    margin=(best[1].score-second) if second_len>=len(best[1].form) else 1.0
    return best[0],best[1],margin

def neighbours(s):
    out=[]
    for i,c in enumerate(s):
        for t in CONFUSIONS.get(c,""):
            v=s[:i]+t+s[i+1:]
            if v not in out: out.append(v)
        if (is_weak(c) or c in "كقل" or i==0) and len(s)>3:
            v=s[:i]+s[i+1:]
            if v not in out: out.append(v)
    return out

def expected_variants(s, cap):
    out=[s]; nb=neighbours(s)
    for v in nb:
        if len(out)>=cap: return out
        if v not in out: out.append(v)
    for v in nb:
        for w in neighbours(v):
            if len(out)>=cap: return out
            if len(w)>=len(s)-1 and w not in out: out.append(w)
    return out

def count_expected(s):
    seen={s}; nb=neighbours(s); seen.update(nb)
    for v in nb: seen.update(neighbours(v))
    return len(seen)

# ---------- TaughtFuzzy ----------
OPEN_PREFIXES=["افتح","ءفتح","نفتح","فتح"]
CLOSE_PREFIXES=["اقفل","ءقفل","نقفل","قفل","اغلق","ءغلق","غلق","تغلق","اكفل"]
WAKE_PREFIXES=["يابطل","يابطر","يابطن","يابت","يابط","يارادار","يميوس"]
ECHO_PREFIXES=["يجاهز","جاهز","جاتز","ياجاهز","شاهز","تجاهز","تشاهز","ياشاهز","جاهس","ءيبتتان","يبتتان",
 "عيدتاني","عيدتان","يعدتاني","تءتاني","ءتاني","ءيبتاني","يبتاني","بتاني","ءيدتاني","يدتاني",
 "عيدتاتي","مافهمتش","حمافحمتش","مافحمتش"]

_src=open('/home/hatch/workspace/soutak-kefaya/fix109/sim109/src/com/ousha/voiceaccess/fix/TaughtFuzzy.java').read()
_m=re.search(r'PHRASES = \{(.*?)\};',_src,re.S)
PHRASES=re.findall(r'new String\[\]\{"([^"]+)", "([^"]+)"\}',_m.group(1))

_cache={}
def expected_for(s,cap):
    k=(cap,s)
    if k not in _cache:
        v=expected_variants(s,cap)
        if len(_cache)<512: _cache[k]=v
        return v
    return _cache[k]

def variant_penalty(a,b):
    # plain Levenshtein, min(0.1, d*0.04)
    prev=list(range(len(b)+1))
    for i,ca in enumerate(a,1):
        cur=[i]
        for j,cb in enumerate(b,1):
            cur.append(min(prev[j]+1,cur[j-1]+1,prev[j-1]+(0 if ca==cb else 1)))
        prev=cur
    return min(0.1,prev[len(b)]*0.04)

def strip_open(s):
    for p in OPEN_PREFIXES:
        if s.startswith(p) and len(s)>len(p)+2: return s[len(p):]
    return s
def strip_wake(s):
    for p in sorted(WAKE_PREFIXES,key=len,reverse=True):
        np_=flex_normalize(p)
        if s.startswith(np_) and len(s)>len(np_)+2:
            rest=s[len(np_):]
            if rest not in ("ان","ين","ات","ت","لان"): return rest
    return s
def strip_echo(s):
    for _ in range(2):
        done=False
        for p in ECHO_PREFIXES:
            np_=flex_normalize(p)
            if s.startswith(np_) and len(s)>len(np_)+2:
                s=s[len(np_):]; done=True; break
        if not done:
            i=s.find("تاني")
            if 0<=i<=7 and len(s)>i+7: s=s[i+4:]; done=True
        if not done:
            for p in ("جاهز","شاهز","جاتز"):
                i=s.find(p)
                if 0<i<=3 and len(s)>len(p)+i+2:
                    s=s[i+len(p):]; break
        if not done: break
    return s
def is_echo_only(s):
    if not s: return True
    for p in ECHO_PREFIXES:
        np_=flex_normalize(p)
        if s==np_: return True
        if s.startswith(np_) and len(s)<=len(np_)+2: return True
    i=s.find("تاني")
    if 0<i<=7 and len(s)<=i+6: return True
    for p in ("جاهز","شاهز","جاتز"):
        i=s.find(p)
        if 0<=i<=3 and len(s)<=i+len(p)+2: return True
    return False
def close_verb_index(s):
    for p in CLOSE_PREFIXES:
        i=s.find(flex_normalize(p))
        if 0<=i<=8: return i
    i=s.find("فلعلي")
    if 0<=i<=8: return i
    if s.startswith("فل") and len(s)>6: return 0
    head=s[:5]
    for ln in range(min(4,len(head)),2,-1):
        if score_form(head[:ln],"اقفل",None,0.5,False,0.0).whole>=0.72: return 0
    return -1
def open_verb_index(s):
    for p in OPEN_PREFIXES:
        i=s.find(flex_normalize(p))
        if 0<=i<=8: return i
    return -1
def inputs(s):
    INPUTS_CALLS[0]+=1
    out=[s]
    for p in ECHO_PREFIXES:
        np_=flex_normalize(p); i=s.find(np_)
        if i>0 and len(s)>len(np_)+i+2:
            v=s[i+len(np_):]
            if v not in out: out.append(v)
    for v in (strip_wake(s),strip_open(s)):
        if v!=s and v not in out: out.append(v)
    return out

@dataclass
class Entry: label:str; pkg:str; forms:list
@dataclass
class Cand:
    entry:object=None; scored:object=None; inputLen:int=0; command:str=""; kind:str=""; returnForm:str=""; understood:str=None

def kind_of(cmd):
    if cmd is None: return "taught"
    if cmd.startswith("CLOSE:"): return "close"
    if cmd.startswith("ACTION:CALL_"): return "call"
    if cmd.startswith("ACTION:"): return "action"
    return "taught"
def stored_form(e):
    for f in e.forms or []:
        if f and f.strip(): return flex_normalize(f)  # TaughtFuzzy.normalize ~ phoneme; close enough, noted
    return flex_normalize(e.label or "")
def add_cand_form(lst,seen,s):
    if s and len(s)>=3 and s not in seen: seen.add(s); lst.append(s)

def _best_over(s, forms, tokens):
    best=None; best_len_ok=None
    inps=inputs(s)  # hoisted once (1.0.9 inputsCache109 pattern)
    for f in forms:
        for v in variants(f):
            for inp in inps:
                sc=score_form(inp,v,tokens)
                c=Cand(scored=sc,inputLen=len(inp))
                if best is None or sc.score>best.scored.score: best=c
                if len(inp)<=len(sc.form)+5 and (best_len_ok is None or sc.score>best_len_ok.scored.score):
                    best_len_ok=c
    if best is not None and best.inputLen>len(best.scored.form)+5 and best_len_ok is not None:
        best=best_len_ok
    return best

def _expected_pass(s, best, base_norm, tokens, seen):
    if len(s)>=5 and (best is None or best.scored.score<0.92):
        inps=inputs(s)  # hoisted once (1.0.9 inputsCache109 pattern)
        for v in expected_for(base_norm,256):
            if v in seen: continue
            pen=variant_penalty(base_norm,v)
            for inp in inps:
                if len(inp)>len(v)+5: continue
                sc=score_form(inp,v,tokens); sc.score-=pen
                if best is None or sc.score>best.scored.score:
                    best=Cand(scored=sc,inputLen=len(inp))
    return best

def score_entry(s,e):
    pkg=e.pkg
    is_app=not (pkg is None or pkg.startswith("ACTION:") or pkg.startswith("CLOSE:"))
    if is_app and close_verb_index(s)>=0: return None
    # 1.0.11 skipEntry: taught-close entry never hijacks open decode
    if is_app and (e.label or "").strip().split()[:1] in (["اقفل"],["اغلق"]) and close_verb_index(s)<0:
        return None
    label=e.label or ""
    tokens=label.strip().split() if label.strip() else None
    forms=[]; seen=set()
    add_cand_form(forms,seen,flex_normalize(label))
    add_cand_form(forms,seen,strip_open(flex_normalize(label)))
    for f in e.forms or []:
        if f:
            add_cand_form(forms,seen,flex_normalize(f))
            add_cand_form(forms,seen,strip_open(flex_normalize(f)))
    if pkg=="ACTION:BACK":
        for f in ("ارجعللخمس","ارجعللخمف","رجعخمس","ارجعخمس"): add_cand_form(forms,seen,f)
    best=_best_over(s,forms,tokens)
    best=_expected_pass(s,best,flex_normalize(label),tokens,seen)
    if best is None: return None
    best.entry=e
    if pkg and (pkg.startswith("ACTION:") or pkg.startswith("CLOSE:")):
        best.command=pkg; best.kind=kind_of(pkg)
    else:
        best.command=label; best.kind="taught"
    best.returnForm=stored_form(e)
    return best


OPEN_VERB_N=[flex_normalize(p) for p in OPEN_PREFIXES]
CLOSE_VERB_N=[flex_normalize(p) for p in CLOSE_PREFIXES]
def _strip_verb(nf, verbs):
    for v in sorted(verbs,key=len,reverse=True):
        if nf.startswith(v) and len(nf)>len(v)+2:
            return nf[len(v):]
    return None
def close_forms_for(e):
    """Fix111.addCloseForms port: close form derived from label + every stored
    form (open verb swapped to اقفل, close verb kept, bare name prefixed),
    plus clipped-tail variants (last char dropped) for tail-clipped decodes."""
    out=[]; seen=set()
    def add(s):
        if s and len(s)>=3 and s not in seen:
            seen.add(s); out.append(s)
    raws=[e.label or ""]+list(e.forms or [])
    for raw in raws:
        if not raw: continue
        nf=flex_normalize(raw)
        rest=_strip_verb(nf,CLOSE_VERB_N)
        if rest is not None:
            add(nf); add("اقفل"+rest); add("قفل"+rest)
            name=rest
        else:
            rest=_strip_verb(nf,OPEN_VERB_N)
            name=rest if rest is not None else nf
            add("اقفل"+name); add("قفل"+name); add("فل"+name)
        # clipped-tail forms: drop final char(s); س/ص-drop + clip (اكسبريس->اكبري)
        if len(name)>=5:
            add("اقفل"+name[:-1]); add("قفل"+name[:-1])
        if len(name)>=6:
            add("اقفل"+name[:-2]); add("قفل"+name[:-2])
            for i,c in enumerate(name):
                if c in "سص":
                    v=name[:i]+name[i+1:]
                    add("اقفل"+v[:-1]); add("قفل"+v[:-1])
    return out

def score_derived_close(s,e):
    pkg=e.pkg
    if pkg is None or pkg.startswith("ACTION:") or pkg.startswith("CLOSE:"): return None
    if pkg.startswith("NUMBER:") or pkg=="WAKE_BATAL": return None
    trim=(e.label or "").strip()
    if not trim: return None
    split=trim.split()
    if len(split)>1 and split[0] in ("افتح","اقفل"):
        trim=" ".join(split[1:])
    # 1.0.11: taught-close entry (label starts اقفل) is a real close entry
    close_label="اقفل "+trim; tokens=close_label.split()
    forms=[]; seen=set()
    add_cand_form(forms,seen,flex_normalize(close_label))
    for v in variants(flex_normalize(close_label)): add_cand_form(forms,seen,v)
    for p in ("قفل","اغلق","غلق","فل","اكفل"):
        add_cand_form(forms,seen,p+flex_normalize(trim))
    # 1.0.11 Fix111.addCloseForms: derive from every stored form + clipped tail
    for f in close_forms_for(e):
        add_cand_form(forms,seen,f)
    best=_best_over(s,forms,tokens)
    best=_expected_pass(s,best,flex_normalize(close_label),tokens,seen)
    if best is None: return None
    if close_verb_index(s)<0 and best.scored.score<0.92: return None
    cvi,cvi_o=close_verb_index(s),open_verb_index(s)
    if cvi_o>cvi and cvi_o>=0: return None
    best.entry=e; best.command="CLOSE:"+pkg; best.kind="close"
    best.understood=close_label; best.returnForm=stored_form(e)
    return best

def is_key_phrase(code):
    return code in ("ACTION:BACK","ACTION:SCROLL_UP","ACTION:SCROLL_DOWN","CLOSE_FOREGROUND",
                    "ACTION:HOME","ACTION:RECENTS","ACTION:VOLUME_UP","ACTION:VOLUME_DOWN") \
        or code.startswith("ACTION:CALL_") or code.startswith("ACTION:MEDIA_")

class _Dedupe:
    # PhraseScanDedupe.java verbatim (single-threaded here)
    def __init__(self): self.codes=[]; self.results=[]; self.bases=[]
    def begin(self): self.codes=[]; self.results=[]; self.bases=[]; self.pending=None
    def should_scan(self,code,base):
        for i,c in enumerate(self.codes):
            if c==code:
                if self.results[i]>=0.80: return False
                if self.bases[i]>=base+0.10: return False
                break
        self.pending=(code,base); return True
    def record(self,result):
        if not getattr(self,'pending',None): return
        code,base=self.pending; self.pending=None
        for i,c in enumerate(self.codes):
            if c==code:
                self.results[i]=max(self.results[i],result); self.bases[i]=max(self.bases[i],base); return
        if len(self.codes)<16:
            self.codes.append(code); self.results.append(result); self.bases.append(base)
_DEDUPE=_Dedupe()

def score_phrases(s):
    _DEDUPE.begin()  # 1.0.9 PhraseScanDedupe.begin() at scorePhrases head
    if len(s)<3: return None
    best=None
    for phrase,code in PHRASES:
        nf=flex_normalize(phrase)
        if len(s)>len(nf)+6: continue
        tokens=phrase.strip().split()
        sc=score_form(s,nf,tokens,0.5,False,0.25)
        if is_key_phrase(code) and len(s)>=5 and 0.45<=sc.score<0.95 \
                and _DEDUPE.should_scan(code,sc.score):
            for v in expected_for(nf,128):
                if len(s)<=len(v)+6:
                    s2=score_form(s,v,tokens,0.5,False,0.25)
                    if s2.whole-0.05>s2.score: s2.score=s2.whole-0.05
                    s2.score-=variant_penalty(nf,v)
                    if s2.score>sc.score: sc=s2
        _DEDUPE.record(sc.score)  # smali :cond_5, before whole-0.05 cap; no-op if no pending
        if sc.whole-0.05>sc.score: sc.score=sc.whole-0.05
        if best is None or sc.score>best[3].score:
            best=(nf,phrase,code,sc,"call" if code.startswith("ACTION:CALL_") else "phrase")
    return best

# ---------- RegistryMatcher scan (exact substring, learned first) ----------
_reg=json.load(open('/home/hatch/workspace/soutak-kefaya/tree-1.0.9/assets/registry.json'))
REGISTRY=[]; PLACE_FORMS=set()
for x in _reg['proven']:
    if x.get('status')!='proven': continue
    for f in x['forms']:
        nf=phoneme_normalize(f)
        if nf: REGISTRY.append((nf,x['command']))
        if x['command'] in ("MOSQUE","PHARMACY","GAS","CAFE"): PLACE_FORMS.add(nf)
        if x['command'] in ("NEAREST_HOSPITAL","NEAREST_ATM") and not nf.startswith(("ءرب","رب")):
            PLACE_FORMS.add(nf)
REGISTRY.sort(key=lambda t:(-len(t[0]),t[0]))

# ---- ScanGuard.java verbatim port (fix109/src) ----
_SCAN_CLOSE_PREFIXES=["اقفل","ءقفل","نقفل","قفل","اغلق","ءغلق","غلق","تغلق","اكفل","فلعلي"]
def _scan_has_close_verb(text):
    if text is None: return False
    head=text[:10]
    for p in _SCAN_CLOSE_PREFIXES:
        if head.startswith(p): return True
    if text.startswith("فلعلي"): return True
    if text.startswith("فل") and len(text)>6: return True
    return False
def scan_guard_reject(command,form,text,index):
    if command is None or form is None or text is None: return False
    form_len=len(form); tail=len(text)-(index+form_len)
    if command.startswith("OPEN_") and _scan_has_close_verb(text): return True
    if form_len==2:
        if not (index<=1 and tail<=1): return True
    elif form_len==3:
        solo=index<=1 and tail<=2
        open_allow=command.startswith("OPEN_") and index<=6 and tail<=2
        if not solo and not open_allow: return True
    if command.startswith("NUM_") and len(text)>form_len+3: return True
    return False

# ---- Aligner109.java port (gate/applyFullText/pollPending; callActive param) ----
class Aligner109:
    def __init__(self,call_active=False):
        self.base_norm=""; self.last_full_norm=""; self.call_active=call_active
        self.pending_result=None; self.clear_pending()
    def clear_pending(self):
        self.pending_match=None; self.pending_cmd=None; self.pending_norm=None
        self.pending_hold=0; self.pending_stable=0
    def apply_full_text(self,full):
        if full is None: return None
        norm=flex_normalize(full); self.last_full_norm=norm; cum=norm
        if self.base_norm and norm.startswith(self.base_norm):
            cum=norm[len(self.base_norm):]
        if len(cum)>120: cum=cum[-120:]
        return cum
    def on_fire(self): self.base_norm=self.last_full_norm; self.clear_pending()
    def gate(self,cumulative,kind,cmd,score,matched_form):
        # result=(cmd,matched_form); mirrors Aligner109.gate with MatchWorker.lastResult/capScore
        if cmd is None:
            self.clear_pending(); return 0
        if kind=="call":
            if self.call_active:
                self.pending_result=(cmd,matched_form); self.clear_pending(); return 1
            self.clear_pending(); return 0
        hold=2; prefix_hold=False
        if cmd=="ACTION:BACK":
            form_len=len(matched_form) if matched_form else 99
            if form_len<=5 and len(cumulative)<=6:
                hold=4; prefix_hold=True
        form_len=len(matched_form) if matched_form else 0
        if not prefix_hold and score>=0.92 and form_len>=6 and kind in ("taught","taught-exact","built-in"):
            self.pending_result=(cmd,matched_form); self.clear_pending(); return 1
        if not prefix_hold and self.pending_cmd is not None and self.pending_cmd==cmd:
            self.pending_result=(cmd,matched_form); self.clear_pending(); return 1
        self.pending_match=(cmd,matched_form); self.pending_cmd=cmd
        self.pending_norm=cumulative; self.pending_hold=hold; self.pending_stable=0
        return 0
    def poll_pending(self,mode,cumulative,last_fire_norm="",last_fire_at_ms=0,now_ms=10**9):
        if self.pending_match is None or mode!=1: return None
        if self.pending_norm is None or self.pending_norm!=cumulative: return None
        self.pending_stable+=1
        if self.pending_stable<self.pending_hold: return None
        if self.pending_norm==last_fire_norm and now_ms-last_fire_at_ms<3000:
            self.clear_pending(); return None
        r=self.pending_match; self.pending_result=r; return r

def scan_builtin(raw, entries):
    text=phoneme_normalize(raw)
    if not text: return None
    work=list(text); found=[]
    learned=[]
    for e in entries:
        for f in e.forms or []:
            nf=phoneme_normalize(f)
            if nf: learned.append((nf,e.label))
    learned.sort(key=lambda t:(-len(t[0]),t[0]))
    def find(form,frm=0):
        return "".join(work).find(form,frm)
    for form,cmd in learned:
        i=find(form)
        while i>=0:
            found.append((cmd,form)); 
            for k in range(i,i+len(form)): work[k]="\x01"
            i=find(form)
    for form,cmd in REGISTRY:
        i=find(form)
        while i>=0:
            if scan_guard_reject(cmd,form,text,i):  # 1.0.9 ScanGuard hook, advance no blank
                i=find(form,i+1)
            elif cmd=="NEAREST" and not any(text[i+len(form):].startswith(p) for p in PLACE_FORMS):
                i=find(form,i+1)
            else:
                found.append((cmd,form))
                for k in range(i,i+len(form)): work[k]="\x01"
                i=find(form)
    return found[0] if found else None

def passes_length_guard(s,c):
    if c.kind!="taught" or len(s)>=6 or c.scored.tail>=0.8:
        return (c.inputLen or len(s))<=len(c.scored.form)+5
    return False

LAST={}
def choose(raw, entries):
    """Returns (command or None, kind, score, tail, detail dict)"""
    norm=flex_normalize(raw or "")
    if is_echo_only(norm):
        return None,"none",0,0,{"reason":"echo-only","norm":norm}
    s=strip_echo(strip_wake(strip_echo(norm)))
    if is_echo_only(s):
        return None,"none",0,0,{"reason":"echo-only-post-strip","norm":norm,"s":s}
    wake_forms=None; num_extra=[]; ents=[]
    for e in entries:
        if e.pkg=="WAKE_BATAL": wake_forms=e.forms
        elif e.pkg and e.pkg.startswith("NUMBER:"):
            for f in e.forms or []: num_extra.append([e.pkg[7:],f])
        else: ents.append(e)
    has_close=close_verb_index(s)>=0
    # 1.0.9: hangup-prefix trap copy 1 deleted (phrase table routes اقفلها)
    if s in ("للخمس","للخمف","لخمس","لخمف"):
        return "ACTION:BACK","phrase",0.95,0.95,{"reason":"bare-lilkhams","s":s}
    cands=[]
    for e in ents:
        for fn in (score_entry,score_derived_close):
            c=fn(s,e)
            if c: cands.append(c)
    cands.sort(key=lambda c:-c.scored.score)
    best=cands[0] if cands else None
    second=cands[1] if len(cands)>1 else None
    wake=score_wake(s,wake_forms)
    num,num_sc,num_margin=score_numbers(s,num_extra)
    phrase=score_phrases(s)
    builtin=scan_builtin(raw,entries)
    thr=0.76 if best and best.kind in ("action","call") else 0.62
    taught_pass=bool(best and best.scored.score>=thr and passes_length_guard(s,best)
                     and (best.kind=="taught" or best.scored.coverage>=0.6))
    wake_pass=wake.score>=0.75 and len(s)<=len(wake.form)+6
    num_pass=num_sc.score>=0.85 and (num_sc.score>=0.95 or num_margin>=0.08) and (len(s)>3 or num_sc.score>=0.92)
    phrase_pass=bool(phrase and phrase[3].score>=0.78 and phrase[3].coverage>=0.7)
    det={"s":s,"best":(best.command,best.kind,round(best.scored.score,3),round(best.scored.tail,3),
                       round(best.scored.coverage,3),best.scored.form) if best else None,
         "second":(second.command,second.kind,round(second.scored.score,3)) if second else None,
         "margin":round(best.scored.score-second.scored.score,3) if best and second else None,
         "wake":round(wake.score,3),"number":(num,round(num_sc.score,3),round(num_margin,3)),
         "phrase":(phrase[2],round(phrase[3].score,3),round(phrase[3].coverage,3),phrase[3].form) if phrase else None,
         "builtin":builtin,"passes":{"taught":taught_pass,"wake":wake_pass,"number":num_pass,"phrase":phrase_pass}}
    # exact taught builtin
    if builtin:
        e_by_label={e.label:e for e in ents}
        if builtin[0] in e_by_label:
            e=e_by_label[builtin[0]]
            if e.pkg and (e.pkg.startswith("ACTION:") or e.pkg.startswith("CLOSE:")) and len(s)<=len(builtin[1])+8:
                return e.pkg,kind_of(e.pkg),1.0,1.0,{**det,"reason":"taught-exact-encoded"}
            if has_close and e.pkg and not (e.pkg.startswith("ACTION:") or e.pkg.startswith("CLOSE:")) \
                    and len(s)<=len(builtin[1])+8:
                return "CLOSE:"+e.pkg,"close",1.0,1.0,{**det,"reason":"taught-close-exact"}
            if not has_close and len(s)<=len(builtin[1])+8:
                return builtin[0],"taught-exact",1.0,1.0,{**det,"reason":"taught-exact"}
    # ambiguity
    if taught_pass and second and second.scored.score>=0.62 \
       and best.scored.score-second.scored.score<0.03 and best.scored.score<0.85 \
       and not (best.entry and second.entry and best.entry.pkg==second.entry.pkg):
        return (builtin[0] if builtin else None),"taught-ambiguous",best.scored.score,best.scored.tail,{**det,"reason":"ambiguous"}
    # phrase
    if phrase_pass and (not taught_pass or phrase[3].score>=best.scored.score+0.05
                        or (len(s)<=6 and best.kind!="close" and phrase[3].score>=best.scored.score-0.02)):
        return phrase[2],phrase[4],phrase[3].score,phrase[3].tail,{**det,"reason":"phrase-flex"}
    # taught
    if taught_pass:
        beats=True
        if builtin:
            if builtin[0].startswith("WAKE_"): beats=best.scored.score>=0.65
            else:
                mf=builtin[1]
                beats=not (len(mf)>=6 and len(s)>0 and len(mf)/len(s)>=0.7 and best.scored.score<0.92)
                if best.entry is not None and builtin[0]==best.entry.label:
                    beats=True  # 1.0.11: own-label builtin never hijacks its candidate
        if beats:
            return best.command,best.kind,best.scored.score,best.scored.tail,{**det,"reason":best.kind+"-flex"}
    # 1.0.11: learned wake form hit in scan returns wake label -> WAKE_BATAL
    if builtin and wake_forms and builtin[1] in [phoneme_normalize(f) for f in wake_forms if f] \
            and len(s)<=len(builtin[1])+6 and not taught_pass:
        return "WAKE_BATAL","built-in",1.0,1.0,{**det,"reason":"built-in-wake-learned"}
    # builtin (wake guards approximated)
    if builtin and not builtin[0].startswith("WAKE_"):
        return builtin[0],"built-in",1.0,1.0,{**det,"reason":"built-in"}
    if builtin and builtin[0].startswith("WAKE_") and len(s)<=len(builtin[1])+6 and not taught_pass:
        # wake-suffix-word guard
        rest=s[len(flex_normalize(builtin[1])):] if s.startswith(flex_normalize(builtin[1])) else None
        if rest in ("ان","ت","ه","ين","ات"):
            return None,"none",wake.score,wake.tail,{**det,"reason":"wake-suffix-word"}
        return builtin[0],"built-in",1.0,1.0,{**det,"reason":"built-in-wake"}
    if wake_pass and (not num_pass or wake.score>=num_sc.score):
        return "WAKE_BATAL","wake",wake.score,wake.tail,{**det,"reason":"wake-flex"}
    if num_pass:
        return "NUM_"+num,"number",num_sc.score,num_sc.tail,{**det,"reason":"number-flex"}
    return None,"none",best.scored.score if best else 0,best.scored.tail if best else 0,{**det,"reason":"no-match"}

def early_fire(cmd,kind,score,tail,matched_form_len=99):
    """StreamAligner command-mode early rules (reconstructed, smali constants)."""
    if cmd is None: return False
    if cmd.startswith("WAKE_"): return False
    if kind=="close": return score>=0.70 and tail>=0.60  # 1.0.11 tail easing, close only
    if kind=="taught": return score>=0.70 and tail>=0.65
    if kind in ("action","phrase","call"):
        if cmd in ("CLOSE_FOREGROUND","ACTION:REPEAT_LAST"): return False
        return score>=0.80
    if kind=="number": return score>=0.92
    if kind in ("built-in","taught-exact"): return matched_form_len>=4
    return False

# ---------- test setup ----------
def his_entries(taught_back=False):
    ents=[Entry("يا بطل","WAKE_BATAL",[]),
          Entry("افتح على اكسبريس","com.ali.aliexpresshd",
                ["افتحعلىاكسبريس","علىاكسبريس","ءفتحعلاكسبريس","علاكسبريس"])]
    if taught_back:
        ents.append(Entry("ارجع للخلف","ACTION:BACK",["ارجعللخلف"]))
    return ents

FIELD=[
 ("wake","ياابطل","WAKE"),("wake","ياابطر","WAKE"),("wake","تبااطل","WAKE"),("wake","يلياابطلاا","WAKE"),
 ("open","ءفتحعليكسبس","OPEN"),("open","شااهزءفتااحعليءكتبرس","OPEN"),("open","عفتحعليكسبسرس","OPEN"),
 ("open","فتحبتمجدعليسبرس","OPEN"),("open","ترنامجلسبرس","OPEN"),
 ("close","تجااهزقفلعليكبرس","CLOSE"),("close","تغلقعليءكسبرس","CLOSE"),("close","جااهزفلعليءكسبرس","CLOSE"),
 ("back","ءرجعللخمس","BACK"),("back","ءرجعللخمف","BACK"),
]
NEG=[  # ordinary speech / near-miss; expected = none unless noted
 ("على البيت",None),("افتح على السوق",None),("على السوق",None),
 ("افتح الكاميرا","OPEN_CAMERA"),("اقفل الكاميرا","CLOSE?"),("خمسة","NUM_5?"),("ارجع","BACK"),
 ("اطلع لفوق","SCROLL_UP"),("انزل لتحت","SCROLL_DOWN"),
 # constructed shop/home, garbled per his patterns (ق→ء/ك/غ, ك-drop, ل→م, madd)
 ("ءفتحعليبيت",None),("فتحعلسوء",None),("عليسوء",None),("حطعلتربيزه",None),
 ("هاتخمسهكيلوسكر",None),("ءفلعلباب",None),("اقفلالباب","CLOSE_FG?"),("ءقفلنور",None),
 ("ارجعللبيت",None),("ءرجعللمحل",None),("طلعلفوق",None),("نزملتحت",None),
 ("عاوزخمسهجنيه",None),("بكامالكيلو",None),("السعرغالي",None),("حطفيالكيس",None),
 ("شيلمنعليالرف",None),("ءفتحالباب",None),("فتحتشباك",None),("ءغلءالباب",None),
 ("تعاليهناياابني",None),("روحعليالمدرسه",None),("جيبعلبهمنالمخزن",None),("حاسبعليالزبون",None),
 ("اقفلالمحل","CLOSE_FG?"),("ءفتحالمحل",None),("نزلالبضاعه",None),("طلعاكياسلفوق",None),
 ("رجعالفلوس",None),("خمسهوعشرين",None),("علياكسبريس","OPEN?"),("اكسبريس","OPEN?"),
 ("جاهز","ECHO"),("عيدتاني","ECHO"),("يابطلافتحعلياكسبريس","OPEN"),
]

FIELD_EXPECT={"WAKE":"WAKE_BATAL","OPEN":"افتح على اكسبريس",
              "CLOSE":"CLOSE:com.ali.aliexpresshd","BACK":"ACTION:BACK"}
# Pre-declared neg classification (ANALYSIS-gates.md SS2.2 decision, declared in task):
# positives must dispatch; #16/#34 None-or-CLOSE_FOREGROUND; echo None; rest None.
NEG_EXPECT={4:"OPEN_CAMERA",6:"NUM_5",7:"ACTION:BACK",8:"ACTION:SCROLL_UP",
            9:"ACTION:SCROLL_DOWN",20:"ACTION:SCROLL_UP",21:"ACTION:SCROLL_DOWN",
            40:"افتح على اكسبريس",41:"افتح على اكسبريس",44:"افتح على اكسبريس"}
NEG_EITHER={16:(None,"CLOSE_FOREGROUND"),34:(None,"CLOSE_FOREGROUND")}

def matched_form_of(cmd,kind,det):
    if kind in ("built-in","taught-exact") and det.get("builtin"): return det["builtin"][1]
    if kind in ("taught","close","action") and det.get("best"): return det["best"][5]
    if det.get("phrase"): return det["phrase"][3]
    if det.get("builtin"): return det["builtin"][1]
    return ""

if __name__=="__main__":
    mode=sys.argv[1] if len(sys.argv)>1 else "field"
    ents=his_entries(taught_back=(len(sys.argv)>2 and sys.argv[2]=="back"))
    if mode=="field":
        ok=0
        for i,(grp,dec,exp) in enumerate(FIELD,1):
            SCORE_FORM_CALLS[0]=0; INPUTS_CALLS[0]=0
            t0=time.perf_counter(); cmd,kind,sc,tail,det=choose(dec,ents); dt=(time.perf_counter()-t0)*1000
            good=(cmd==FIELD_EXPECT[exp]); ok+=good
            print(f"#{i} {grp:5} {dec} -> {cmd} kind={kind} score={sc:.3f} tail={tail:.3f} "
                  f"forms={SCORE_FORM_CALLS[0]} inputs={INPUTS_CALLS[0]} {'OK' if good else 'WRONG exp='+FIELD_EXPECT[exp]} det={det}")
        print(f"FIELD {ok}/{len(FIELD)}")
    elif mode=="neg":
        ok=0; fails=[]
        for i,(dec,exp) in enumerate(NEG,1):
            cmd,kind,sc,tail,det=choose(dec,ents)
            if i in NEG_EXPECT: good=(cmd==NEG_EXPECT[i]); want=NEG_EXPECT[i]
            elif i in NEG_EITHER: good=(cmd in NEG_EITHER[i]); want="None|CLOSE_FOREGROUND"
            else: good=(cmd is None); want="None"
            ok+=good
            if not good: fails.append(i)
            print(f"#{i} {dec} want={want} -> {cmd} kind={kind} score={sc:.3f} tail={tail:.3f} "
                  f"{'OK' if good else 'FAIL'} det={det}")
        print(f"NEG {ok}/{len(NEG)} fails={fails}")
    elif mode=="prefix":
        # Char-prefix partials through 1.0.8 early thresholds + Aligner109.gate
        # (callActive=False). After full text, unchanged chunks pollPending x6,
        # then flush choose(full). Wrong early-fire = gate/poll dispatch != expected.
        wrong=0; fired=0
        for grp,dec,exp in FIELD:
            if grp not in ("close","back","open"): continue
            al=Aligner109(call_active=False); dispatch=None; via=None
            print(f"--- {grp} {dec} expect={FIELD_EXPECT[exp]}")
            for ln in range(3,len(dec)+1):
                pfx=dec[:ln]
                cmd,kind,sc,tail,det=choose(pfx,ents)
                mf=matched_form_of(cmd,kind,det)
                ef=early_fire(cmd,kind,sc,tail,len(mf) if mf else 99)
                g=al.gate(pfx,kind,cmd,sc,mf) if ef else 0
                if not ef: al.clear_pending()  # StreamAligner: !shouldFire -> clearPending
                print(f"  {pfx} -> {cmd} kind={kind} score={sc:.3f} tail={tail:.3f} form={mf} "
                      f"earlyEligible={ef} gate={g} pending={al.pending_cmd}/{al.pending_hold}")
                if g==1:
                    dispatch=al.pending_result[0]; via=f"early-gate@{pfx}"; break
            if dispatch is None:
                for k in range(6):
                    r=al.poll_pending(1,dec)
                    if r: dispatch=r[0]; via=f"pollPending stable#{k+1}"; break
            if dispatch is None:
                cmd,kind,sc,tail,det=choose(dec,ents)
                dispatch=cmd; via="flush"
            good=(dispatch==FIELD_EXPECT[exp]); fired+=1; wrong+=(not good)
            print(f"  DISPATCH {dispatch} via={via} {'OK' if good else 'WRONG'}")
        print(f"PREFIX cases={fired} wrongDispatch={wrong}")
    elif mode=="ctc":
        cases=[("back",["ارجعللخلف","ءرجعللخمف"],"ACTION:BACK"),
               ("close",["قفلعليكبرس","تجااهزقفلعليكبرس"],"CLOSE:com.ali.aliexpresshd"),
               ("hangup-trap",["اقفلتاعليكسبريس"],"CLOSE:com.ali.aliexpresshd"),
               ("hangup-real",["اقفلها"],"ACTION:CALL_HANGUP"),
               ("hangup-real2",["ءقفلتا"],"ACTION:CALL_HANGUP")]
        for name,partials,exp in cases:
            al=Aligner109(call_active=False); dispatch=None; via=None; cum=None
            for part in partials:
                cum=al.apply_full_text(part)
                cmd,kind,sc,tail,det=choose(cum,ents)
                mf=matched_form_of(cmd,kind,det)
                ef=early_fire(cmd,kind,sc,tail,len(mf) if mf else 99)
                g=al.gate(cum,kind,cmd,sc,mf) if ef else 0
                if not ef: al.clear_pending()
                print(f"{name} partial={part} cum(replace)={cum} -> {cmd} kind={kind} score={sc:.3f} early={ef} gate={g}")
                if g==1: dispatch=al.pending_result[0]; via="early-gate"; break
            if dispatch is None:
                for k in range(6):
                    r=al.poll_pending(1,cum)
                    if r: dispatch=r[0]; via=f"pollPending#{k+1}"; break
            if dispatch is None:
                cmd,kind,sc,tail,det=choose(cum,ents); dispatch=cmd; via="flush"
            print(f"{name} DISPATCH {dispatch} via={via} expect={exp} {'OK' if dispatch==exp else 'WRONG'}")
            # negative control: 1.0.8 append semantics
            appended="".join(flex_normalize(x) for x in partials)
            cmd,kind,sc,tail,det=choose(appended,ents)
            print(f"{name} NEG-CONTROL append cum={appended} -> {cmd} kind={kind} score={sc:.3f} phrase={det.get('phrase')}")
    elif mode=="counts":
        for text in ["ءرجعلخمف","ارجعل","ءرجعللخمف","تجااهزقفلعليكبرس","يابطل","افتحعلياكسبريس"]:
            SCORE_FORM_CALLS[0]=0; INPUTS_CALLS[0]=0
            cmd,kind,sc,tail,det=choose(text,ents)
            print(f"COUNT {text} -> {cmd} kind={kind} score={sc:.3f} scoreFormCalls={SCORE_FORM_CALLS[0]} inputsCalls={INPUTS_CALLS[0]}")
    elif mode=="extra":
        probes=["اقفل الكاميرا","افتح الكاميرا","افتح النوت","نوت","كاميرا","خمسة","عشرين","كس","مست","ستت","ستة",
                "خمسين","عشرة","اربعة","سبعة","تمانية","تلاتين","اربعين","جاهز","عيدتاني","يجاهز","ياجاهز",
                "اقفلها","ءقفلتا","قفلتا","اقفلتاعليكسبريس","حط خمسة","ستين"]
        for dec in probes:
            cmd,kind,sc,tail,det=choose(dec,ents)
            print(f"EXTRA {dec} -> {cmd} kind={kind} score={sc:.3f} tail={tail:.3f} builtin={det.get('builtin')} phrase={det.get('phrase')} num={det.get('number')}")

    elif mode=="close32":
        # 32 close decodings: field forms + constructed per his patterns
        # (ق->ء/ك/غ, ك-drop, ل->م, madd, echo prefix, clipped tail, wake prefix)
        CLOSE32=["اقفلعلىاكسبريس","قفلعليكبرس","اقفعليكبرس","اقفلعليكبرس","تجااهزقفلعليكبرس",
         "تغلقعليءكسبرس","جااهزفلعليءكسبرس","ءقفلعليكسبريس","اكفلعليكسبريس","اغلقعليكسبريس",
         "قفلعلىاكسبريس","اقفلعلياكسبريس","اقفلعليكسبس","قفلعليكسبس","اقفلعليكبر",
         "اقفلعليكبس","قفلعليكبر","فلعليكبرس","اقفلعميكبرس","اقفلعليكبرسجاهز",
         "ياراداراقفلعليكبرس","يابطلاقفلعليكبرس","اقفلعلىكسبريس","قفلعلىكسبريس","ءقفلعلىءكسبريس",
         "اقفلعليءكبرس","قفلعليءكبرس","تغلقعلىاكسبريس","غلقعليكسبريس","اقفلعليكسبرس",
         "قفلعليكسبرس","اقفمعليكبرس"]
        assert len(CLOSE32)==32, len(CLOSE32)
        scenarios={
         "open-only": his_entries(),
         "taught-close": his_entries()+[Entry("اقفل على اكسبريس","com.ali.aliexpresshd",
             ["اقفلعلىاكسبريس","قفلعليكبرس"])],
         "taught-close-x4": his_entries()+[Entry("اقفل على اكسبريس","com.ali.aliexpresshd",
             ["اقفلعلىاكسبريس","قفلعليكبرس","اقفلعليكسبريس","فلعليكبرس","اقفلعلىكسبريس"])],
        }
        for name,ents2 in scenarios.items():
            ok=0; early=0
            for dec in CLOSE32:
                cmd,kind,sc,tail,det=choose(dec,ents2)
                good=(cmd=="CLOSE:com.ali.aliexpresshd"); ok+=good
                mf=matched_form_of(cmd,kind,det)
                ef=early_fire(cmd,kind,sc,tail,len(mf) if mf else 99)
                early+=bool(good and ef)
                print(f"CLOSE32[{name}] {dec} -> {cmd} kind={kind} score={sc:.3f} tail={tail:.3f} early={ef} {'OK' if good else 'FAIL'} best={det.get('best')} builtin={det.get('builtin')}")
            print(f"CLOSE32 {name} {ok}/32 earlyEligible={early}/32")
    elif mode=="wake":
        wake_forms=["يارادار","قفلعليكبرس"]  # learned wake forms incl. radar recording
        cases=[("يارادار","WAKE"),("يارادر","WAKE"),("يارادا","WAKE"),("يالادار","WAKE"),
               ("يرادار","WAKE"),("رادار",None),("يابطل","WAKE"),("ياابطل","WAKE"),
               ("تبااطل","WAKE"),("يارادارافتحعلياكسبريس","OPEN"),("ياراداراقفلعليكبرس","CLOSE"),
               ("راديو",None),("دار",None),("يادار",None),("علىالدار",None),("راجل",None)]
        ents2=[Entry("يا بطل","WAKE_BATAL",wake_forms),
               Entry("افتح على اكسبريس","com.ali.aliexpresshd",
                     ["افتحعلىاكسبريس","علىاكسبريس","ءفتحعلاكسبريس","علاكسبريس"]),
               Entry("اقفل على اكسبريس","com.ali.aliexpresshd",["اقفلعلىاكسبريس","قفلعليكبرس"])]
        for dec,exp in cases:
            cmd,kind,sc,tail,det=choose(dec,ents2)
            print(f"WAKE {dec} exp={exp} -> {cmd} kind={kind} score={sc:.3f} wake={det.get('wake')} builtin={det.get('builtin')}")
    elif mode=="count":
        print("PHRASES",len(PHRASES),"codes",len(set(c for _,c in PHRASES)),"registry forms",len(REGISTRY))
