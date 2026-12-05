#!/usr/bin/env python3
"""One UI 5.1 (Android 13) guest: Samsung's EPDG reads the IWLAN cid where One UI 5.1's telephony puts it.

oneos-oneui51 fork, round 25 (Wi-Fi Calling). The guest runs its IWLAN in AP-assisted mode (One UI 9's modem
never answers the legacy handover), so telephony sets up the IMS PDN through com.sec.epdg's IwlanDataService.
Its TelephonyAdapter.setupDataCall takes the connection id from DataProfile.getProfileId() bits 12-15, but One
UI 5.1's framework keeps Samsung's CidManager id in its own field (DataProfile.mCid, getCid(); getProfileId()
is the plain profile id, 2 for IMS): the cid read was 0, EpdgHandler dropped the request ("Event received for
invalid cid neglect it"), the PDN never came up on Wi-Fi or LTE, and IMS stayed unregistered (2026-12-05,
no VoLTE either). The one site now reads DataProfile.getCid(). Every edit must match exactly (fail closed).

Usage: a13_epdg_cid.py <apktool-decoded EpdgService.apk>
"""
import pathlib, sys

root = pathlib.Path(sys.argv[1])
hits = [p for p in root.glob("smali*/com/sec/epdg/apassist/IwlanService/TelephonyAdapter.smali")]
if len(hits) != 1:
    sys.exit(f"TelephonyAdapter.smali: {len(hits)} found")
f = hits[0]
s = f.read_text()
old = """    invoke-virtual/range {p2 .. p2}, Landroid/telephony/data/DataProfile;->getProfileId()I

    move-result v4

    shr-int/lit8 v4, v4, 0xc

    and-int/lit8 v14, v4, 0xf
"""
new = """    invoke-virtual/range {p2 .. p2}, Landroid/telephony/data/DataProfile;->getCid()I

    move-result v14
"""
n = s.count(old)
if n != 1:
    # apktool may keep .line directives between the instructions
    import re
    pat = re.compile(r"    invoke-virtual/range \{p2 \.\. p2\}, Landroid/telephony/data/DataProfile;->getProfileId\(\)I\n(\s*\.line \d+\n)?\n?    move-result v4\n\n(\s*\.line \d+\n)?\s*shr-int/lit8 v4, v4, 0xc\n\n    and-int/lit8 v14, v4, 0xf\n")
    m = pat.findall(s)
    if len(m) != 1:
        sys.exit(f"setupDataCall cid site: {n} exact / {len(m)} loose matches")
    s = pat.sub(new, s, count=1)
else:
    s = s.replace(old, new, 1)
if "shr-int/lit8 v4, v4, 0xc" in s:
    sys.exit("a profileId >> 12 decode is still there")
f.write_text(s)
print(f"patched {f.relative_to(root)}: setupDataCall's cid from DataProfile.getCid()")
