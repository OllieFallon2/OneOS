#!/usr/bin/env python3
"""Android 13 guest (oneos-oneui51 fork): the package manager reads the guest's own /apex, never apexd.

Android 13 picks its ApexManager once (ApexManager$1.create): ApexManagerImpl, which asks apexd for the
active and pre-installed modules, when ro.apex.updatable is true, else ApexManagerFlattenedApex, which
lists the directories in /apex itself and never calls apexd. A OneOS guest reads One UI's property area,
where ro.apex.updatable is true, and One UI's apexd would answer with One UI 9's modules (paths under
One UI's /system/apex, Android 17 APKs and jars). This guest mounts every module of its own image on its
own /apex (guest_prepare.sh, A13_ON_A17), so the flattened manager is what it needs: create() always
returns ApexManagerFlattenedApex. That class only reads /apex; guest_no_apex_installs.py checks that it
never calls apexd.

Fails closed: create() must be found once, with the ro.apex.updatable test in the expected shape.

    guest_apex_flattened_a13.py <services smali dir>   -> prints the smali dir it changed
"""
import os
import re
import sys

CLS = "com/android/server/pm/ApexManager$1.smali"
SHAPE = re.compile(
    r"(\.method public create\(\)Lcom/android/server/pm/ApexManager;\n(?:.*\n)*?)"
    r"(    invoke-static \{\}, Landroid/sysprop/ApexProperties;->updatable\(\)Ljava/util/Optional;\n)"
    r"((?:.*\n)*?)"
    r"(    if-eqz (p0|v\d+), (:cond_\w+)\n)"
    r"((?:\n|    \.line \d+\n)*    new-instance \5, Lcom/android/server/pm/ApexManager\$ApexManagerImpl;\n)",
    re.M)
MARK = "OneOS: flattened APEX manager"


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + CLS.replace("/", os.sep))]
    if len(hits) != 1:
        sys.exit(f"guest_apex_flattened_a13: {len(hits)} {CLS}")
    src = open(hits[0]).read()
    if MARK in src:
        sys.exit("guest_apex_flattened_a13: already patched")
    m = list(SHAPE.finditer(src))
    if len(m) != 1:
        sys.exit(f"guest_apex_flattened_a13: create() with the ro.apex.updatable test found {len(m)} times")
    m = m[0]
    if f"\n    {m.group(6)}\n" not in src[m.end():] or "ApexManagerFlattenedApex;-><init>" not in src[m.end():]:
        sys.exit("guest_apex_flattened_a13: the flattened branch is not after the test")
    new = m.group(4).replace(f"if-eqz {m.group(5)}, {m.group(6)}",
                             f"# {MARK}: the guest's own /apex, never One UI's apexd\n    goto {m.group(6)}")
    src = src[:m.start(4)] + new + src[m.end(4):]
    with open(hits[0], "w") as f:
        f.write(src)
    print("ApexManager: ApexManagerFlattenedApex always (no apexd)", file=sys.stderr)
    print(os.path.relpath(hits[0], root).split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
