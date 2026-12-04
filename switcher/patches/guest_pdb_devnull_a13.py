"""Android 13 (oneos-oneui51 fork): the guest's PersistentDataBlockService never touches the phone's FRP partition.

The FRP partition (ro.frp.pst, /dev/block/by-name/frp or persistent) is the phone's own: One UI 9 keeps
its factory reset protection data there. The guest shares /dev with One UI, so the guest's
PersistentDataBlockService would read, rewrite and wipe that same partition (write(), formatPartitionLocked,
nativeWipe's BLKSECDISCARD). OneOS's guest_pdb_readonly.py / guest_pdb_frp_writes_fail.py /
guest_pdb_init_survives.py cover Android 15+'s com.android.server.pdb service; Android 13's lives in
com.android.server and has none of those shapes.

Here the service's partition path (mDataBlockFile, set only in its constructor, from ro.gsid.image_running's
/data/gsi_persistent_data or from ro.frp.pst) becomes /dev/null at both assignments: reads find an empty
block (no FRP data, so no FRP in the guest), writes and wipes go nowhere. Fails closed if the constructor
does not assign the field exactly twice, or anything else assigns it.

And the internal reads (PersistentDataBlockService$2.readInternal(JI)[B: getFrpCredentialHandle,
getTestHarnessModeData) return null at entry, Android 13's "no data": on the empty /dev/null block they
threw IllegalStateException("invalid checksum"), and TestHarnessModeService took system_server down at boot
phase 500 (fifth S23 session, 2026-12-04). getTestHarnessModeData turns null into an empty array, which
TestHarnessModeService skips; the lock settings service treats a null FRP handle as none.

Usage: guest_pdb_devnull_a13.py <smali root dir>      (services.jar, Android 13)
Prints the smali_* directory it changed.
"""
import os
import re
import sys

REL = os.path.join("com", "android", "server", "PersistentDataBlockService.smali")
CLS = "Lcom/android/server/PersistentDataBlockService;"
PUT = re.compile(r"^(\s*)iput-object ([vp]\d+), p0, " + re.escape(CLS) + r"->mDataBlockFile:Ljava/lang/String;\s*$")


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + REL)]
    if len(hits) != 1:
        sys.exit(f"guest_pdb_devnull_a13: expected one {REL}, found {len(hits)}")
    path = hits[0]
    lines = open(path).read().split("\n")
    if any("OneOS: FRP partition" in l for l in lines):
        sys.exit("guest_pdb_devnull_a13: already patched")
    ctor = [i for i, l in enumerate(lines) if l.startswith(".method public constructor <init>(Landroid/content/Context;)V")]
    if len(ctor) != 1:
        sys.exit(f"guest_pdb_devnull_a13: constructor (Context) found {len(ctor)} times")
    start = ctor[0]
    end = lines.index(".end method", start)
    puts = [i for i, l in enumerate(lines) if PUT.match(l)]
    inside = [i for i in puts if start < i < end]
    if len(inside) != 2 or len(puts) != 2:
        sys.exit(f"guest_pdb_devnull_a13: mDataBlockFile assigned {len(inside)} times in the constructor, "
                 f"{len(puts)} in all; expected 2 and 2")
    for i in sorted(inside, reverse=True):
        ind, reg = PUT.match(lines[i]).groups()
        lines[i:i] = [f"{ind}# OneOS: FRP partition is One UI's; the guest's service reads and writes /dev/null.",
                      f'{ind}const-string {reg}, "/dev/null"', ""]
    with open(path, "w") as f:
        f.write("\n".join(lines))
    inner = os.path.join(os.path.dirname(path), "PersistentDataBlockService$2.smali")
    il = open(inner).read().split("\n")
    rd = [i for i, l in enumerate(il) if l == ".method public final readInternal(JI)[B"]
    if len(rd) != 1:
        sys.exit(f"guest_pdb_devnull_a13: PersistentDataBlockService$2.readInternal(JI)[B found {len(rd)} times")
    loc = next((i for i in range(rd[0], il.index(".end method", rd[0])) if il[i].strip().startswith(".locals ")), None)
    if loc is None:
        sys.exit("guest_pdb_devnull_a13: readInternal has no .locals")
    il[loc + 1:loc + 1] = ["", "    # OneOS: no FRP or test harness data in the guest (its block is /dev/null)",
                           "    const/4 p1, 0x0", "", "    return-object p1"]
    with open(inner, "w") as f:
        f.write("\n".join(il))
    rel = os.path.relpath(path, root)
    print(f"{rel}: mDataBlockFile -> /dev/null at both constructor assignments; readInternal returns null", file=sys.stderr)
    print(rel.split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: guest_pdb_devnull_a13.py <smali root dir>")
    main(sys.argv[1])
