"""One UI 5.1 (Android 13) guest: app and user storage sizes from One UI 9's installd.

oneos-oneui51 fork, round 21. Settings > Apps > <app> > Storage stayed on "Computing": the guest's
StorageStatsService asks installd for getAppSize and getUserSize, and One UI 9's installd has both
with one argument more, the private compute core app id (ApplicationInfo.pccUid; One UI 9's
StorageStatsService passes -1 for every app that has none, and for getUserSize a second app id array
parallel to the first). OneOSInstalldCodes found no method with the guest's signatures and refused
both ("installd method 9 is not on this phone's installd").

In services.jar's OneOSInstalldProxy (guest_installd_abi.py):
  - getAppSize writes -1 after the app id;
  - getUserSize writes an array of -1, as long as the app ids, after them;
and both ask OneOSInstalldCodes for the code of One UI 9's signature (rows added to its table), so
they still go only to a method of exactly that name and signature on this phone.
Every edit must match exactly once (fail closed).

Usage: a13_installd_sizes.py <apktool-decoded services.jar>
Prints the smali_* directory it changed.
"""
import os
import re
import sys

PROXY = os.path.join("com", "android", "server", "pm", "OneOSInstalldProxy.smali")
CODES = os.path.join("com", "android", "server", "pm", "OneOSInstalldCodes.smali")
HOST_APP = "getAppSize (Ljava/lang/String;[Ljava/lang/String;IIII[J[Ljava/lang/String;)[J"
HOST_USER = "getUserSize (Ljava/lang/String;II[I[I)[J"
GUEST_APP = "getAppSize (Ljava/lang/String;[Ljava/lang/String;III[J[Ljava/lang/String;)[J"
GUEST_USER = "getUserSize (Ljava/lang/String;II[I)[J"


def die(msg):
    sys.exit(f"a13_installd_sizes: {msg}")


def find(root, rel):
    hits = [os.path.join(root, d, rel) for d in sorted(os.listdir(root))
            if d.startswith("smali") and os.path.isfile(os.path.join(root, d, rel))]
    if len(hits) != 1:
        die(f"{rel}: found {len(hits)} times")
    return hits[0]


def one(text, old, new, what):
    if text.count(old) != 1:
        die(f"{what}: {text.count(old)} matches")
    return text.replace(old, new)


def main(root):
    cpath = find(root, CODES)
    codes = open(cpath).read()
    m = re.findall(r'const-string(?:/jumbo)? (v\d+), "(controlDexOptBlocking [^"]*)"', codes)
    if len(m) != 1:
        die(f"OneOSInstalldCodes: {len(m)} tables")
    reg, table = m[0]
    rows = table.split("\\n")
    if GUEST_APP not in rows or GUEST_USER not in rows:
        die("the table has no Android 13 getAppSize / getUserSize")
    if HOST_APP in rows or HOST_USER in rows:
        die("already patched")
    old_app, old_user = rows.index(GUEST_APP), rows.index(GUEST_USER)
    new_app, new_user = len(rows), len(rows) + 1
    codes = one(codes, f'"{table}"', '"' + "\\n".join(rows + [HOST_APP, HOST_USER]) + '"', "table")
    open(cpath, "w").write(codes)

    ppath = find(root, PROXY)
    text = open(ppath).read()

    def method(name, sig):
        s = text.find(f".method public {name}{sig}")
        if s < 0 or text.count(f".method public {name}{sig}") != 1:
            die(f"OneOSInstalldProxy.{name}{sig}: not found once")
        e = text.index(".end method", s)
        return s, e

    s, e = method("getAppSize", "(Ljava/lang/String;[Ljava/lang/String;III[J[Ljava/lang/String;)[J")
    body = text[s:e]
    body = one(body, "    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V\n",
               "    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V\n\n"
               "    # OneOS (a13_installd_sizes.py): One UI 9's private compute core app id: none.\n"
               "    const/4 v2, -0x1\n\n"
               "    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V\n", "getAppSize write")
    body = one(body, f"    const/16 p1, {hex(old_app)}\n", f"    const/16 p1, {hex(new_app)}\n", "getAppSize row")
    text = text[:s] + body + text[e:]

    s, e = method("getUserSize", "(Ljava/lang/String;II[I)[J")
    body = text[s:e]
    body = one(body, "    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeIntArray([I)V\n",
               "    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeIntArray([I)V\n\n"
               "    # OneOS (a13_installd_sizes.py): One UI 9's private compute core app ids, one per app id: none.\n"
               "    const/4 v2, 0x0\n\n"
               "    if-eqz p4, :oneos_pcc_len\n\n"
               "    array-length v2, p4\n\n"
               "    :oneos_pcc_len\n"
               "    new-array v2, v2, [I\n\n"
               "    const/4 p3, -0x1\n\n"
               "    invoke-static {v2, p3}, Ljava/util/Arrays;->fill([II)V\n\n"
               "    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeIntArray([I)V\n", "getUserSize write")
    body = one(body, f"    const/16 p1, {hex(old_user)}\n", f"    const/16 p1, {hex(new_user)}\n", "getUserSize row")
    text = text[:s] + body + text[e:]
    open(ppath, "w").write(text)
    print(f"a13_installd_sizes: getAppSize row {old_app} -> {new_app}, getUserSize row {old_user} -> {new_user}",
          file=sys.stderr)
    dirs = {os.path.relpath(p, root).split(os.sep)[0] for p in (cpath, ppath)}
    for d in sorted(dirs):
        print(d)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
