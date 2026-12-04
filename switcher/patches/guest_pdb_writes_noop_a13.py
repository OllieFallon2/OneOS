#!/usr/bin/env python3
"""Android 13 (oneos-oneui51 fork): the guest's PersistentDataBlockService writes nothing.

guest_pdb_devnull_a13.py points the service at /dev/null (the FRP partition is One UI 9's) and makes its reads
empty. Its writes still computed their offset from the block size: 0 on /dev/null, so FileChannel.position()
got a negative offset and threw IllegalArgumentException. Round 14 (S23): the end of the setup wizard set
device_provisioned, LockSettingsService.clearFrpCredentialIfOwnerNotSecure wrote the FRP credential handle
(PersistentDataBlockService$2.setFrpCredentialHandle -> writeInternal -> writeDataBuffer) and system_server died
on its main thread at "Go home".

The three methods that seek in the block return at entry:
  PersistentDataBlockService$2.writeDataBuffer(JLjava/nio/ByteBuffer;)V   (FRP credential, test harness data)
  PersistentDataBlockService.doSetOemUnlockEnabledLocked(Z)V             (also sets sys.oem_unlock_allowed,
                                                                         a property One UI 9 shares)
  PersistentDataBlockService.formatPartitionLocked(Z)V
There is nothing to write on /dev/null, and One UI 9's FRP data and OEM unlock state stay as One UI 9 left them.
Fails closed: each method must exist exactly once and be the only one seeking (FileChannel.position) in its class.

    guest_pdb_writes_noop_a13.py <services smali dir>   -> prints the smali dir(s) it changed
"""
import os
import re
import sys

MARK = "OneOS: no PDB write in the guest"
TARGETS = {
    "PersistentDataBlockService$2.smali": ["writeDataBuffer(JLjava/nio/ByteBuffer;)V"],
    "PersistentDataBlockService.smali": ["doSetOemUnlockEnabledLocked(Z)V", "formatPartitionLocked(Z)V"],
}


def main(root):
    dirs = set()
    for name, methods in TARGETS.items():
        rel = os.sep + os.path.join("com", "android", "server", name)
        hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs if os.path.join(d, f).endswith(rel)]
        if len(hits) != 1:
            sys.exit(f"guest_pdb_writes_noop_a13: {len(hits)} {name}")
        path = hits[0]
        src = open(path).read()
        if MARK in src:
            sys.exit(f"guest_pdb_writes_noop_a13: {name} already patched")
        seekers = set()
        cur = None
        for line in src.split("\n"):
            if line.startswith(".method"):
                cur = line.split()[-1]
            if "Ljava/nio/channels/FileChannel;->position(J)" in line:
                seekers.add(cur)
        if seekers != set(methods):
            sys.exit(f"guest_pdb_writes_noop_a13: {name} seeks in {sorted(seekers)}, expected {sorted(methods)}")
        for m in methods:
            pat = re.compile(r"^(\.method [^\n]*" + re.escape(m) + r"\n    \.locals \d+\n)", re.M)
            found = list(pat.finditer(src))
            if len(found) != 1:
                sys.exit(f"guest_pdb_writes_noop_a13: {name} {m} found {len(found)} times")
            src = (src[:found[0].end()] + f"\n    # {MARK} (its block is /dev/null; One UI 9 owns the FRP partition)\n"
                   "    return-void\n" + src[found[0].end():])
        with open(path, "w") as f:
            f.write(src)
        dirs.add(os.path.relpath(path, root).split(os.sep)[0])
    print("PersistentDataBlockService: writeDataBuffer, doSetOemUnlockEnabledLocked, formatPartitionLocked return at entry",
          file=sys.stderr)
    for d in sorted(dirs):
        print(d)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
