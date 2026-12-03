"""Android 13 (oneos-oneui51 fork): the guest's lock settings never open the phone's Weaver.

Weaver's slots (secure element / TEE) hold the protectors of One UI's real users; a guest that enrolls
"its" user 0 into a slot it thinks is free can overwrite One UI's (see guest_no_weaver.py: the S25 Ultra
that had to be reset). Android 13's SyntheticPasswordManager opens the HIDL HAL
(android.hardware.weaver@1.0::IWeaver) in exactly one method, getWeaverService(), which initWeaverService()
calls and caches in mWeaver. Here getWeaverService() returns null at entry, so mWeaver stays null,
isWeaverAvailable() is false and the framework takes the no-Weaver paths (gatekeeper or software-only
protectors), as on phones without Weaver. Fails closed if the HAL is looked up anywhere else in services.jar.

Usage: guest_no_weaver_a13.py <smali root dir>      (services.jar, Android 13)
Prints the smali_* directory it changed.
"""
import os
import re
import sys

REL = os.path.join("com", "android", "server", "locksettings", "SyntheticPasswordManager.smali")
HEADER = re.compile(r"^\.method (?:private |public |final |declared-synchronized )*getWeaverService\(\)Landroid/hardware/weaver/V1_0/IWeaver;$")
LOOKUP = "Landroid/hardware/weaver/V1_0/IWeaver;->getService"


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + REL)]
    if len(hits) != 1:
        sys.exit(f"guest_no_weaver_a13: expected one {REL}, found {len(hits)}")
    path = hits[0]
    # The HAL may be looked up nowhere but this method (the AIDL/HIDL classes themselves excepted).
    for d, _, fs in os.walk(root):
        for f in fs:
            p = os.path.join(d, f)
            if f.endswith(".smali") and p != path and os.sep + os.path.join("android", "hardware", "weaver") not in p:
                if LOOKUP in open(p).read():
                    sys.exit(f"guest_no_weaver_a13: {os.path.relpath(p, root)} looks up IWeaver too; not patched")
    lines = open(path).read().split("\n")
    heads = [i for i, l in enumerate(lines) if HEADER.match(l)]
    if len(heads) != 1:
        sys.exit(f"guest_no_weaver_a13: getWeaverService() found {len(heads)} times")
    i = heads[0]
    end = lines.index(".end method", i)
    inside = [k for k in range(i, end) if LOOKUP in lines[k]]
    outside = [k for k, l in enumerate(lines) if LOOKUP in l and not (i < k < end)]
    if not inside or outside:
        sys.exit(f"guest_no_weaver_a13: IWeaver.getService {len(inside)} times in getWeaverService(), "
                 f"{len(outside)} elsewhere; not patched")
    m = re.match(r"\s*\.locals (\d+)$", lines[i + 1])
    if not m or int(m.group(1)) < 1:
        sys.exit("guest_no_weaver_a13: getWeaverService() needs .locals >= 1 right after its header")
    j = i + 2  # past .locals, any .param and .annotation blocks, to the first instruction
    while True:
        t = lines[j].strip()
        if t.startswith(".annotation"):
            j = next(k for k in range(j, end) if lines[k].strip() == ".end annotation") + 1
        elif t == "" or t.startswith((".param", ".end param", ".line", ".prologue")):
            j += 1
        else:
            break
    lines[j:j] = ["", "    # OneOS: Weaver's slots hold One UI's lock protectors; the guest has no Weaver.",
                          "    const/4 v0, 0x0", "", "    return-object v0", ""]
    with open(path, "w") as f:
        f.write("\n".join(lines))
    rel = os.path.relpath(path, root)
    print(f"{rel}: getWeaverService() returns null (no Weaver in the guest)", file=sys.stderr)
    print(rel.split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: guest_no_weaver_a13.py <smali root dir>")
    main(sys.argv[1])
