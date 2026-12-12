#!/usr/bin/env python3
"""One UI 5.1 (Android 13) guest: app OOM priorities that One UI 9's lmkd accepts.

Samsung's Android 13 ActivityManager sends app priorities to lmkd with its own "re-entry LMK"
command, number 11 (cmd, pid, uid, adj, extra), when DynamicHiddenApp.LMK_ENABLE_REENTRY_LMK is
set (hard-coded true in <clinit>). In Android 14+ lmkd, command 11 is another command, and One UI
9's lmkd (the only lmkd during a session) dropped every one ("LMK_PROCS_PRIO received invalid
packet format", about 8,500 a boot). No guest app ever got an oom_score_adj: all kept the
zygote's -1000, lmkd could not close background apps, and the kernel's OOM killer had nothing it
could kill. On 2026-12-12/13, 86 minutes into a session, the phone panicked ("System is
deadlocked on memory", 280 tasks, every one at -1000).

The two readers of the flag, ProcessList.setOomAdj(IIII) and
BGProtectManager.setCustomADJAndGetProcState, get `const/4 v2, 0; nop` in place of
`sget-boolean v2, DynamicHiddenApp.LMK_ENABLE_REENTRY_LMK`. setOomAdj then sends the standard
LMK_PROCPRIO (command 1: pid, uid, adj), which every lmkd understands.

A byte patch of classes.dex (no apktool on this machine): the input jar and the patched bytes are
checked, the dex signature (SHA-1) and checksum (Adler-32) are recomputed, and every other jar entry
is copied unchanged.

Usage: a13_lmkd_procprio_dex.py <services_patched.jar> <out jar>
"""
import hashlib
import sys
import zipfile
import zlib

IN_SHA256 = "ad3e8f160038f7327feea382095ebffe2e6e38ce0b340da601d91b5e50033e84"
DEX = "classes.dex"
# File offsets in classes.dex (dexdump -d), each `sget-boolean v2, LMK_ENABLE_REENTRY_LMK` (field@452f).
SITES = {
    0x757CE8: "BGProtectManager.setCustomADJAndGetProcState",
    0x7D213A: "ProcessList.setOomAdj(IIII)",
}
OLD = bytes.fromhex("63022f45")
NEW = bytes.fromhex("12020000")  # const/4 v2, #0 ; nop


def main():
    src, out = sys.argv[1], sys.argv[2]
    data = open(src, "rb").read()
    if hashlib.sha256(data).hexdigest() != IN_SHA256:
        raise SystemExit(f"{src} is not the services_patched.jar this patch was made for")
    with zipfile.ZipFile(src) as zin:
        dex = bytearray(zin.read(DEX))
        for off, where in SITES.items():
            if dex[off:off + 4] != OLD:
                raise SystemExit(f"{where}: unexpected bytes {dex[off:off + 4].hex()} at {off:#x}")
            dex[off:off + 4] = NEW
        dex[12:32] = hashlib.sha1(dex[32:]).digest()
        dex[8:12] = (zlib.adler32(bytes(dex[12:])) & 0xFFFFFFFF).to_bytes(4, "little")
        with zipfile.ZipFile(out, "w") as zout:
            for info in zin.infolist():
                body = bytes(dex) if info.filename == DEX else zin.read(info.filename)
                zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
                zi.compress_type = info.compress_type
                zi.external_attr = info.external_attr
                zi.create_system = info.create_system
                zout.writestr(zi, body)
    with zipfile.ZipFile(out) as z:
        if z.testzip() is not None or z.getinfo(DEX).compress_type != zipfile.ZIP_STORED:
            raise SystemExit("rebuilt jar failed its checks")
    for where in SITES.values():
        print(f"patched {where}")


if __name__ == "__main__":
    main()
