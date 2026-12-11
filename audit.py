#!/usr/bin/env python3
"""Closure audit + app-class inventory for Soutak Kefaya APK."""
import sys, zipfile
sys.path.insert(0, "/home/hatch/workspace/radarbot-work/v2473")
from closure_audit import audit

apk = sys.argv[1]
dex_names, defined, referenced, unresolved, dupes, dexes = audit(apk)
print(f"APK {apk}")
print(f"dexes={len(dex_names)} {dex_names}")
print(f"defined={len(defined)} referenced={len(referenced)}")
print(f"unresolved_nonframework={len(unresolved)}")
for c in unresolved:
    print(f"  UNRESOLVED {c}")
print(f"duplicates={len(dupes)}")
for c, where in sorted(dupes.items()):
    print(f"  DUPLICATE {c} in {where}")
defpkg = sorted(c for c in referenced | set(defined) if c.startswith("Ldefpackage/"))
print(f"defpackage_descriptors={len(defpkg)}")
for c in defpkg:
    print(f"  DEFPKG {c} defined={c in defined}")

# App classes: defined classes not in well-known library namespaces
LIB = ("Landroidx/", "Lcom/google/", "Lkotlin/", "Lkotlinx/", "Lorg/jetbrains/",
       "Lcom/k2fsa/", "Lorg/apache/", "Lio/reactivex/", "Lokhttp3/", "Lretrofit2/",
       "Lcom/squareup/", "Lorg/intellij/", "Lsun/", "Ldalvik/")
app = sorted(c for c in defined if not c.startswith(LIB))
print(f"app_defined_classes={len(app)}")
for c in app:
    print(f"  APP {c} in {[d for d,_,_ in defined[c]]}")
