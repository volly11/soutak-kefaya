#!/usr/bin/env python3
"""Method-level closure audit: every method/field reference whose owning
class is DEFINED in the dex must resolve to a defined method/field in that
class or a defined ancestor (framework ancestor = allow, since e.g.
toString() may be inherited). Class-level: referenced types unresolved
outside a REFINED framework allowlist (real java.* packages only -- the
old blanket 'Ljava/' prefix is what hid Ljava/StringBuilder; in 1.0.9).
Also scans all type descriptors for malformed Ljava/<Capital> forms."""
import struct, sys, zipfile, re
from collections import defaultdict

FRAMEWORK = (
 "Landroid/","Landroidx/annotation/","Ldalvik/","Lcom/android/",
 "Ljava/lang/","Ljava/util/","Ljava/io/","Ljava/nio/","Ljava/math/",
 "Ljava/net/","Ljava/text/","Ljava/security/","Ljava/time/","Ljava/sql/",
 "Ljava/awt/","Ljava/beans/","Ljava/rmi/","Ljavax/","Ljdk/","Llibcore/",
 "Lorg/json/","Lorg/w3c/","Lorg/xml/","Lorg/apache/","Lsun/",
)
def uleb(d,o):
    r=s=0
    while True:
        b=d[o];o+=1;r|=(b&0x7f)<<s
        if not b&0x80: return r,o
        s+=7
class Dex:
    def __init__(s,name,data):
        s.name,s.data=name,data
        u32=lambda o:struct.unpack_from("<I",data,o)[0]
        s.sids=(u32(56),u32(60));s.tids=(u32(64),u32(68));s.pids=(u32(72),u32(76))
        s.fids=(u32(80),u32(84));s.mids=(u32(88),u32(92));s.cdefs=(u32(96),u32(100))
        s._str={}
        s.types=[s.string(u32(s.tids[1]+4*i)) for i in range(s.tids[0])]
    def string(s,idx):
        if idx in s._str: return s._str[idx]
        off=struct.unpack_from("<I",s.data,s.sids[1]+4*idx)[0]
        _,off=uleb(s.data,off); end=s.data.index(b"\0",off)
        v=s.data[off:end].decode("utf-8","replace"); s._str[idx]=v; return v
    def proto(s,i):
        off=s.pids[1]+12*i
        ret,poff=struct.unpack_from("<II",s.data,off+4); params=""
        if poff:
            n=struct.unpack_from("<I",s.data,poff)[0]
            params="".join(s.types[struct.unpack_from("<H",s.data,poff+4+2*j)[0]] for j in range(n))
        return f"({params}){s.types[ret]}"
    def classes(s):
        out={}
        for i in range(s.cdefs[0]):
            off=s.cdefs[1]+32*i
            ci,sup,cdo=struct.unpack_from("<I",s.data,off)[0],struct.unpack_from("<I",s.data,off+8)[0],struct.unpack_from("<I",s.data,off+24)[0]
            out[s.types[ci]]=(s.types[sup] if sup!=0xffffffff else None,cdo)
        return out
    def members(s,cdo):
        fields,methods=set(),set()
        if not cdo: return fields,methods
        d,off=s.data,cdo; counts=[]
        for _ in range(4):
            n,off=uleb(d,off);counts.append(n)
        idx=0
        for group in counts[:2]:
            idx=0
            for _ in range(group):
                diff,off=uleb(d,off);idx+=diff;_,off=uleb(d,off)
                fo=s.fids[1]+8*idx
                ci,ti,ni=struct.unpack_from("<HHI",d,fo)
                fields.add((s.string(ni),s.types[ti]))
        for group in counts[2:]:
            idx=0
            for _ in range(group):
                diff,off=uleb(d,off);idx+=diff;_,off=uleb(d,off);_,off=uleb(d,off)
                mo=s.mids[1]+8*idx
                ci,pi,ni=struct.unpack_from("<HHI",d,mo)
                methods.add((s.string(ni),s.proto(pi)))
        return fields,methods
    def method_refs(s):
        for i in range(s.mids[0]):
            ci,pi,ni=struct.unpack_from("<HHI",s.data,s.mids[1]+8*i)
            yield s.types[ci],s.string(ni),s.proto(pi)
    def field_refs(s):
        for i in range(s.fids[0]):
            ci,ti,ni=struct.unpack_from("<HHI",s.data,s.fids[1]+8*i)
            yield s.types[ci],s.string(ni),s.types[ti]

def audit(path):
    z=zipfile.ZipFile(path)
    dexes=[Dex(n,z.read(n)) for n in sorted(z.namelist()) if n.startswith("classes") and n.endswith(".dex")]
    defined={}; supers={}; members={}
    for dex in dexes:
        for cls,(sup,cdo) in dex.classes().items():
            defined.setdefault(cls,[]).append(dex.name); supers[cls]=sup
            f,m=dex.members(cdo)
            pf,pm=members.get(cls,(set(),set())); members[cls]=(pf|f,pm|m)
    referenced=set()
    for dex in dexes:
        referenced|={t for t in dex.types if t.startswith("L") and t.endswith(";")}
    unresolved=sorted(c for c in referenced if c not in defined and not c.startswith(FRAMEWORK))
    malformed=sorted(t for t in referenced if re.match(r"Ljava/[A-Z]",t))
    def ancestors(cls):
        seen=[]
        while cls in supers and supers[cls] and supers[cls] not in seen:
            cls=supers[cls]; seen.append(cls)
        return seen
    bad_methods=[]; bad_fields=[]; checked_m=checked_f=0
    for dex in dexes:
        for cls,name,proto in dex.method_refs():
            # malformed types inside proto
            for t in re.findall(r"L[^;]+;",proto):
                if re.match(r"Ljava/[A-Z]",t): bad_methods.append((cls,name,proto,"malformed-type "+t))
            if cls not in defined: continue
            checked_m+=1
            chain=[cls]+ancestors(cls)
            if any((name,proto) in members.get(c,(set(),set()))[1] for c in chain): continue
            if any(c not in defined for c in chain[1:]): continue  # may be inherited from framework
            bad_methods.append((cls,name,proto,"unresolved"))
        for cls,name,typ in dex.field_refs():
            if cls not in defined: continue
            checked_f+=1
            chain=[cls]+ancestors(cls)
            if any((name,typ) in members.get(c,(set(),set()))[0] for c in chain): continue
            if any(c not in defined for c in chain[1:]): continue
            bad_fields.append((cls,name,typ,"unresolved"))
    bad_methods=sorted(set(bad_methods)); bad_fields=sorted(set(bad_fields))
    dupes={c:v for c,v in defined.items() if len(v)>1}
    print(f"APK {path}")
    print(f"dexes={[d.name for d in dexes]} defined={len(defined)} referenced={len(referenced)}")
    print(f"unresolved_nonframework={len(unresolved)}")
    for c in unresolved: print(f"  UNRESOLVED {c}")
    print(f"malformed_Ljava_types={len(malformed)} {malformed}")
    print(f"method_refs_to_defined_checked={checked_m} bad_methods={len(bad_methods)}")
    for b in bad_methods: print(f"  BAD_METHOD {b}")
    print(f"field_refs_to_defined_checked={checked_f} bad_fields={len(bad_fields)}")
    for b in bad_fields: print(f"  BAD_FIELD {b}")
    print(f"duplicates={len(dupes)} defpackage={len([c for c in referenced|set(defined) if c.startswith('Ldefpackage/')])} moonshine={len([c for c in referenced if 'moonshine' in c.lower()])}")
    ok = (len(malformed)==0 and not bad_methods and not bad_fields and not dupes
          and all('xmlpull' in c for c in unresolved))
    print("CLOSURE110", "PASS" if ok else "FAIL")
    return ok
if __name__=="__main__":
    sys.exit(0 if audit(sys.argv[1]) else 1)
