"""Repack an apktool-built APK with zero data descriptors.

apktool writes entries with the streaming (bit-3) data-descriptor flag;
the standing packaging rule (Radar 2026-11-25, Soutak 1.0.11) requires a
final APK WITHOUT data descriptors. Python's zipfile, writing to a
seekable file, patches size/CRC into the local header up front, so the
repacked zip has no descriptors. Compression type per entry is preserved
exactly; alignment and signing happen AFTER this step (zipalign, then
apksigner), so the signature covers the final layout.
"""
import sys, zipfile, shutil, pathlib

src = pathlib.Path(sys.argv[1]); dst = pathlib.Path(sys.argv[2])
zin = zipfile.ZipFile(src)
with zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
    for info in zin.infolist():
        data = zin.read(info.filename)
        # preserve per-entry compression + external attrs; zipfile writes
        # the local header with real sizes (no data descriptor) on a
        # seekable output.
        ni = zipfile.ZipInfo(info.filename, date_time=info.date_time)
        ni.compress_type = info.compress_type
        ni.external_attr = info.external_attr
        ni.create_system = info.create_system
        zout.writestr(ni, data)
zin.close()
# sanity: count descriptors in the output
z = zipfile.ZipFile(dst)
n = sum(1 for i in z.infolist() if i.flag_bits & 0x8)
print(f"repacked {src} -> {dst}: entries={len(z.namelist())} data-descriptors={n}")
assert n == 0
