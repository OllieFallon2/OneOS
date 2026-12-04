#!/usr/bin/env python3
"""Android 13 image (oneos-oneui51 fork): every module of the image as a payload for the guest's own /apex.

An Android 13 system cannot run on One UI 9's (Android 17) modules: ART, bionic, conscrypt, the
connectivity and media modules are each built against their own platform, and their boot and system
server class path fragments would put Android 17 code under an Android 13 framework. So a session of
such an image mounts the image's own copy of every module (guest_prepare.sh, A13_ON_A17) and none of
One UI's, except the vendor's.

For each APEX file given (plain, .capex or Google's *_compressed.apex with original_apex inside), the
module's name and version are read from its apex_manifest.pb (protobuf: 1 = name, 2 = version) and
its apex_payload.img is written to <out dir>/a13.<module>_payload.img. <out dir>/a13_apex.txt lists
"<module> <version> <payload file> <source file>", one per line, sorted, for guest_prepare.sh.
Streams the zip members (no whole APEX in memory). Fails on a duplicate module name or an APEX
without a manifest or payload.

Usage: a13-apex-payloads.py <out dir> <apex file>...
"""
import io
import os
import shutil
import sys
import zipfile


def varint(b, i):
    v = s = 0
    while True:
        c = b[i]
        i += 1
        v |= (c & 0x7F) << s
        s += 7
        if not c & 0x80:
            return v, i


def manifest(pb):
    name, version, i = None, None, 0
    while i < len(pb):
        key, i = varint(pb, i)
        field, wt = key >> 3, key & 7
        if wt == 0:
            v, i = varint(pb, i)
            if field == 2:
                version = v
        elif wt == 2:
            n, i = varint(pb, i)
            if field == 1:
                name = pb[i:i + n].decode()
            i += n
        elif wt == 5:
            i += 4
        elif wt == 1:
            i += 8
        else:
            sys.exit(f"apex_manifest.pb: wire type {wt}")
    return name, version


def open_apex(path):
    z = zipfile.ZipFile(path)
    if "original_apex" in z.namelist():
        # Compressed: the APEX is stored inside; spool it to a temporary file next to the output.
        tmp = path + ".original_apex"
        with z.open("original_apex") as src, open(tmp, "wb") as dst:
            shutil.copyfileobj(src, dst, 1 << 20)
        z.close()
        return zipfile.ZipFile(tmp), tmp
    return z, None


def main(out, files):
    os.makedirs(out, exist_ok=True)
    rows, seen = [], {}
    for f in files:
        z, tmp = open_apex(f)
        try:
            names = z.namelist()
            if "apex_manifest.pb" not in names or "apex_payload.img" not in names:
                sys.exit(f"{f}: no apex_manifest.pb or apex_payload.img")
            name, version = manifest(z.read("apex_manifest.pb"))
            if not name:
                sys.exit(f"{f}: no module name in apex_manifest.pb")
            if name in seen:
                sys.exit(f"{f}: module {name} again (also {seen[name]})")
            seen[name] = f
            payload = f"a13.{name}_payload.img"
            with z.open("apex_payload.img") as src, open(os.path.join(out, payload), "wb") as dst:
                shutil.copyfileobj(src, dst, 1 << 20)
            rows.append(f"{name} {version} {payload} {os.path.basename(f)}")
            print(f"payload {name} v{version}: from {os.path.basename(f)}")
        finally:
            z.close()
            if tmp:
                os.remove(tmp)
    with open(os.path.join(out, "a13_apex.txt"), "w") as fh:
        fh.write("\n".join(sorted(rows)) + "\n")
    print(f"a13_apex.txt: {len(rows)} modules")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2:])
