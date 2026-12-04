#!/usr/bin/env python3
"""Android 13 guest (oneos-oneui51 fork): allowed network types as One UI 9's AIDL radio HAL takes them.

Android 13's RILUtils.convertToHalRadioAccessFamilyAidl (telephony-common.jar) turns the framework's
NETWORK_TYPE_BITMASK_LTE_CA (0x40000) into RadioAccessFamily.LTE_CA (0x80000). One UI 9's own telephony
folds LTE_CA into RadioAccessFamily.LTE (0x4000) and never sends 0x80000, and One UI 9's rild (the radio
HAL is One UI's, shared) has no network mode for a family that carries it: round 11 sent 0x19CE0E for mode
26 ("ConvertRadioAccessFamilyToNetworkType - Can't convert 0x19CE0E"), rild set the modem's system selection
anyway, LTE registration dropped within a second (Optus, no 3G left in Australia: "No service" for the
whole session) and every data call was refused (DefinePdpContext not allowed due to accessNetworkType).

The LTE_CA bit now maps to RadioAccessFamily.LTE, exactly as One UI 9's convertToHalRadioAccessFamilyAidl
does. The HIDL conversion (convertToHalRadioAccessFamily) is left alone: One UI 9's radio is AIDL.
Fails closed: the AIDL method must test 0x40000 exactly once and OR in 0x80000 right after.

    guest_radio_raf_aidl_a13.py <telephony-common smali dir>   -> prints the smali dir it changed
"""
import os
import re
import sys

CLS = "com/android/internal/telephony/RILUtils.smali"
MARK = "OneOS: LTE_CA as RadioAccessFamily.LTE"
BLOCK = re.compile(r"(    const-wide/32 (v\d+), 0x40000\n\n?    and-long/2addr \2, v\d+\n\n?    cmp-long \2, \2, v\d+\n\n?"
                   r"    if-eqz \2, (:cond_\w+)\n\n?(?:    \.line \d+\n)?)    const/high16 \2, 0x80000\n(\n?    or-int/2addr p0, \2\n)")


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + CLS.replace("/", os.sep))]
    if len(hits) != 1:
        sys.exit(f"guest_radio_raf_aidl_a13: {len(hits)} RILUtils classes")
    path = hits[0]
    src = open(path).read()
    if MARK in src:
        sys.exit("guest_radio_raf_aidl_a13: already patched")
    head = re.search(r"\n\.method public static (?:[\w-]+ )?convertToHalRadioAccessFamilyAidl\(I\)I\n", src)
    if not head:
        sys.exit("guest_radio_raf_aidl_a13: no convertToHalRadioAccessFamilyAidl(I)I")
    start = head.start()
    end = src.index("\n.end method", start)
    body = src[start:end]
    if body.count("const-wide/32 v2, 0x40000\n") + body.count("const-wide/32 v0, 0x40000\n") != 1 or \
            len(re.findall(r"const/high16 v\d+, 0x80000\n", body)) != 1:
        sys.exit("guest_radio_raf_aidl_a13: LTE_CA mapping not found exactly once")
    m = list(BLOCK.finditer(body))
    if len(m) != 1:
        sys.exit(f"guest_radio_raf_aidl_a13: {len(m)} LTE_CA -> 0x80000 blocks")
    reg = m[0].group(2)
    new = (m[0].group(1) + f"    # {MARK} (One UI 9's AIDL radio HAL has no LTE_CA family)\n"
           f"    const/16 {reg}, 0x4000\n" + m[0].group(4))
    body = body[:m[0].start()] + new + body[m[0].end():]
    src = src[:start] + body + src[end:]
    with open(path, "w") as f:
        f.write(src)
    print("RILUtils.convertToHalRadioAccessFamilyAidl: LTE_CA sent as RadioAccessFamily.LTE", file=sys.stderr)
    print(os.path.relpath(path, root).split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
