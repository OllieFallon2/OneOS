#!/usr/bin/env python3
"""Android 13 guest (oneos-oneui51 fork): Samsung's VaultKeeper is off in the guest, always.

VaultKeeperService (services.jar) keeps Samsung's TEE-backed vault (DmcService and others call destroy,
write, initialize). Its native library reaches the vaultkeeper HAL, which in a OneOS session is One UI's
own on the shared servicemanager: a guest initialize/destroy/write would change One UI's vault. One UI 9.5
sets get oneui_vaultkeeper_unreachable.py (off only when the HAL is missing); with "maximum caution" this
fork turns it off unconditionally, and before the service asks the HAL anything.

The constructor's `nativeGetSystemSolution()` (the HAL query that sets mServiceSupport) becomes the
constant 0, VaultKeeperService's own "not supported" state: every method that reaches a vault native
first reads mServiceSupport and returns "VaultKeeper not support". Fails closed: the call and its
move-result must be found exactly once, in the constructor, and every native call other than
nativeGetProcessName (procfs) must sit in a method that reads mServiceSupport first.

    guest_vaultkeeper_off_a13.py <services smali dir>   -> prints the smali dir it changed
"""
import os
import re
import sys

CLS = "com/android/server/VaultKeeperService.smali"
FIELD = "Lcom/android/server/VaultKeeperService;->mServiceSupport:I"
CALL = re.compile(r"^    invoke-direct \{p0\}, Lcom/android/server/VaultKeeperService;->nativeGetSystemSolution\(\)I\n"
                  r"(?:\n|    \.line \d+\n)*    move-result ([vp]\d+)\n", re.M)
MARK = "OneOS: VaultKeeper off in the guest"


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + CLS.replace("/", os.sep))]
    if len(hits) != 1:
        sys.exit(f"guest_vaultkeeper_off_a13: {len(hits)} VaultKeeperService classes")
    path = hits[0]
    src = open(path).read()
    if MARK in src:
        sys.exit("guest_vaultkeeper_off_a13: already patched")
    m = list(CALL.finditer(src))
    if len(m) != 1:
        sys.exit(f"guest_vaultkeeper_off_a13: nativeGetSystemSolution/move-result found {len(m)} times")
    ctor = src.rfind("\n.method ", 0, m[0].start())
    if "constructor <init>(Landroid/content/Context;)V" not in src[ctor:src.index("\n", ctor + 1)]:
        sys.exit("guest_vaultkeeper_off_a13: nativeGetSystemSolution is not called from the constructor")
    # Every vault native must be guarded by a read of mServiceSupport earlier in its method.
    method, checked = None, False
    for line in src.split("\n"):
        if line.startswith(".method"):
            method, checked = line, False
        if "iget" in line and FIELD in line:
            checked = True
        n = re.search(r"VaultKeeperService;->(native\w+)\(", line)
        if n and n.group(1) not in ("nativeGetSystemSolution", "nativeGetProcessName") and not checked:
            sys.exit(f"guest_vaultkeeper_off_a13: {n.group(1)} called unguarded in {method}")
    reg = m[0].group(1)
    src = src[:m[0].start()] + f"    # {MARK} (One UI's vault HAL is shared): mServiceSupport = 0\n    const/4 {reg}, 0x0\n" + src[m[0].end():]
    with open(path, "w") as f:
        f.write(src)
    print("VaultKeeperService: unsupported in the guest (nativeGetSystemSolution not called)", file=sys.stderr)
    print(os.path.relpath(path, root).split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
