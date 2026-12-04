"""One UI 5.1 (Android 13) guest on One UI 9: the guest's Java camera clients on One UI 9's cameraserver.

oneos-oneui51 fork, round 19 (docs/oneui51-camera/README.md). Run by scripts/patch-built-jar.sh on the
A13 set's framework_patched.jar (guest_host_aidl_guard.py already applied: it made every ICameraService
and ICameraDeviceUser proxy method throw whose code or signature differs on One UI 9).

  - com.android.internal.oneos.OneOSCam and OneOSHostIn (oneui51/camera/*.java, built to the smali in
    oneui51/camera/smali/) go into a new dex.
  - ICameraService$Stub$Proxy / ICameraDeviceUser$Stub$Proxy: the methods in BRIDGE_SVC / BRIDGE_DEV
    are replaced by a call to OneOSCam (One UI 9's arguments and layouts written there). Every other
    method that One UI 9 has under the same name and signature gets One UI 9's code, and the guard's
    throw in it is taken out. Any other method keeps the guard's throw (checked).
  - ICameraDeviceCallbacks$Stub / ICameraServiceListener$Stub.onTransact: OneOSCam reads One UI 9's
    calls first (callbacksIn, listenerIn).
  - The guest's IActivityManager, IAppOpsService, ISensorPrivacyManager, IPackageManagerNative,
    ICameraServiceProxy, IBatteryStats and IPermissionChecker stubs: OneOSHostIn sees every call first.
    From One UI 9's cameraserver (uid 1047) a code is mapped to the guest's method of the same name when
    the signatures agree (or the guest's arguments are a prefix of One UI 9's, the extra ones unread) and
    every argument and the result are plain values, strings or binders; anything else is refused. The
    maps are made here, from oneui51/host_reverse_S911BXXUAGZIF.txt and this jar.
Every target must match exactly once and every One UI 9 code OneOSCam uses is checked against
oneui51/host_camera_S911BXXUAGZIF.txt, or the build stops (fail closed).

Usage: a13_camera_bridge.py <apktool-decoded framework.jar>
Prints the smali_* directories it changed.
"""
import os
import re
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
D51 = os.path.join(HERE, "oneui51")
HOST_CAM = os.path.join(D51, "host_camera_S911BXXUAGZIF.txt")
HOST_REV = os.path.join(D51, "host_reverse_S911BXXUAGZIF.txt")
BRIDGE_SMALI = os.path.join(D51, "camera", "smali")
PKG = "com/android/internal/oneos"
CAM = "Lcom/android/internal/oneos/OneOSCam;"
HIN = "Lcom/android/internal/oneos/OneOSHostIn;"

SVC = "android.hardware.ICameraService"
DEV = "android.hardware.camera2.ICameraDeviceUser"
CBS = "android.hardware.camera2.ICameraDeviceCallbacks"
LIS = "android.hardware.ICameraServiceListener"

BRIDGE_SVC = {"getNumberOfCameras", "getCameraInfo", "connect", "connectDevice", "addListener", "getConcurrentCameraIds",
              "isConcurrentSessionConfigurationSupported", "getCameraCharacteristics", "supportsCameraApi",
              "setTorchMode", "turnOnTorchWithStrengthLevel", "getTorchStrengthLevel"}
BRIDGE_DEV = {"createStream", "updateOutputConfiguration", "finalizeOutputConfigurations",
              "isSessionConfigurationSupported", "createDefaultRequest", "getCameraInfo"}

AS = "Landroid/content/AttributionSourceState;"
CCI = "Landroid/content/res/CameraCompatibilityInfo;"
# What OneOSCam writes and reads, by One UI 9's code: the host table must say exactly this.
EXPECT = {
    SVC: {"getNumberOfCameras": (1, f"(I{AS}I)I"),
          "getCameraInfo": (2, f"(I{CCI}{AS}I)Landroid/hardware/CameraInfo;"),
          "connect": (3, f"(Landroid/hardware/ICameraClient;II{CCI}Z{AS}I)Landroid/hardware/ICamera;"),
          "connectDevice": (4, f"(Landroid/hardware/camera2/ICameraDeviceCallbacks;Ljava/lang/String;II{CCI}{AS}IZ)Landroid/hardware/camera2/ICameraDeviceUser;"),
          "addListener": (5, "(Landroid/hardware/ICameraServiceListener;)[Landroid/hardware/CameraStatus;"),
          "getConcurrentCameraIds": (6, "()[Landroid/hardware/camera2/utils/ConcurrentCameraIdCombination;"),
          "isConcurrentSessionConfigurationSupported": (7, f"([Landroid/hardware/camera2/utils/CameraIdAndSessionConfiguration;I{AS}I)Z"),
          "getCameraCharacteristics": (10, f"(Ljava/lang/String;I{CCI}{AS}I)Landroid/hardware/camera2/impl/CameraMetadataNative;"),
          "setTorchMode": (16, f"(Ljava/lang/String;ZLandroid/os/IBinder;{AS}I)V"),
          "turnOnTorchWithStrengthLevel": (17, f"(Ljava/lang/String;ILandroid/os/IBinder;{AS}I)V"),
          "getTorchStrengthLevel": (18, f"(Ljava/lang/String;{AS}I)I")},
    DEV: {"isSessionConfigurationSupported": (8, "(Landroid/hardware/camera2/params/SessionConfiguration;)Z"),
          "createStream": (11, "(Landroid/hardware/camera2/params/OutputConfiguration;)I"),
          "createDefaultRequest": (15, "(I)Landroid/hardware/camera2/impl/CameraMetadataNative;"),
          "getCameraInfo": (16, "()Landroid/hardware/camera2/impl/CameraMetadataNative;"),
          "updateOutputConfiguration": (22, "(ILandroid/hardware/camera2/params/OutputConfiguration;)V"),
          "finalizeOutputConfigurations": (23, "(ILandroid/hardware/camera2/params/OutputConfiguration;)V"),
          "getCaptureResultMetadataQueue": (24, "()Landroid/hardware/common/fmq/MQDescriptor;")},
    CBS: {"onDeviceError": (1, "(ILandroid/hardware/camera2/impl/CaptureResultExtras;)V"),
          "onDeviceIdle": (2, "()V"),
          "onCaptureStarted": (3, "(Landroid/hardware/camera2/impl/CaptureResultExtras;J)V"),
          "onResultReceived": (4, "(Landroid/hardware/camera2/CameraMetadataInfo;Landroid/hardware/camera2/impl/CaptureResultExtras;[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;)V"),
          "onPrepared": (5, "(I)V"),
          "onRepeatingRequestError": (6, "(JI)V"),
          "onRequestQueueEmpty": (7, "()V"),
          "onClientSharedAccessPriorityChanged": (8, "(Z)V")},
    LIS: {"onStatusChanged": (1, "(ILjava/lang/String;I)V"),
          "onPhysicalCameraStatusChanged": (2, "(ILjava/lang/String;Ljava/lang/String;I)V"),
          "onTorchStatusChanged": (3, "(ILjava/lang/String;I)V"),
          "onTorchStrengthLevelChanged": (4, "(Ljava/lang/String;II)V"),
          "onCameraAccessPrioritiesChanged": (5, "()V"),
          "onCameraOpened": (6, "(Ljava/lang/String;Ljava/lang/String;I)V"),
          "onCameraOpenedInSharedMode": (7, None),
          "onCameraClosed": (8, "(Ljava/lang/String;I)V"),
          "onCameraDeviceStateChanged": (9, "(Ljava/lang/String;IILjava/lang/String;III)V")},
}

# Reverse direction: interface -> (OneOSHostIn entry, map placeholder or None for the special handler).
REVERSE = {
    "android.app.IActivityManager": ("inActivity", "@ACTIVITY@"),
    "com.android.internal.app.IAppOpsService": ("inAppOps", "@APPOPS@"),
    "android.hardware.ISensorPrivacyManager": ("inSensorPrivacy", "@SENSOR_PRIVACY@"),
    "android.content.pm.IPackageManagerNative": ("inPackageNative", "@PACKAGE_NATIVE@"),
    "android.hardware.ICameraServiceProxy": ("inCameraProxy", "@CAMERA_PROXY@"),
    "com.android.internal.app.IBatteryStats": ("inBatteryStats", "@BATTERY_STATS@"),
    "android.permission.IPermissionChecker": ("inPermissionChecker", None),
}
# One UI 9 methods that are the guest's method of another name with trailing arguments added (the
# device they are for; the guest has one device): the guest reads its arguments and leaves the rest.
ALIASES = {("com.android.internal.app.IAppOpsService", "checkOperationForDevice"): "checkOperation",
           ("com.android.internal.app.IAppOpsService", "checkOperationRawForDevice"): "checkOperationRaw",
           ("com.android.internal.app.IAppOpsService", "finishOperationForDevice"): "finishOperation",
           ("android.app.IActivityManager", "checkPermissionForDevice"): "checkPermission"}
# ... and with the device's int in the middle: OneOSHostIn cuts it out (DROP_APPOPS).
DROPS = {("com.android.internal.app.IAppOpsService", "noteOperationForDevice"): "noteOperation",
         ("com.android.internal.app.IAppOpsService", "startOperationForDevice"): "startOperation"}
# Same name, but a parcelable whose layout differs: never handed to the guest's method.
NOT_FROM_HOST = {("android.hardware.ICameraServiceProxy", "notifyCameraState")}
PLAIN = re.compile(r"^(\[?[ZBSCIJFD]|\[?Ljava/lang/String;|Landroid/os/IBinder;)$")
# Parcelables written the same way on both sides (One UI 9's and the guest's writeToParcel compared,
# 2026-12-04), checked against the guest's class at every build: the Parcel writes in order.
SAME_LAYOUT = {
    # IAppOpsService.noteOperation / startOperation return it; One UI 9's cameraserver starts and notes
    # the camera op on every open.
    "Landroid/app/SyncNotedAppOp;": ["writeByte", "writeInt", "writeInt", "writeString", "writeString"],
}

# A proxy method kept with One UI 9's code passes these parcelables as they are: their writeToParcel and
# readFromParcel were compared with One UI 9's (2026-12-04; round 19 went down on
# ConcurrentCameraIdCombination, which gained a deviceId and is read in OneOSCam since). Any other
# parcelable in a kept method stops the build.
VERIFIED = {"Landroid/hardware/camera2/params/VendorTagDescriptor;", "Landroid/hardware/camera2/params/VendorTagDescriptorCache;",
            "Landroid/hardware/camera2/utils/SubmitInfo;", "Landroid/hardware/camera2/CaptureRequest;",
            "Landroid/view/Surface;", "Landroid/os/PersistableBundle;",
            # Guest to One UI 9 only (endConfigure's session parameters; native camera_metadata_t, which
            # One UI 9 validates against its own, larger tag table).
            "Landroid/hardware/camera2/impl/CameraMetadataNative;"}

TRANSACT = "Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z"
CONST = re.compile(r"^(\s*)const(/4|/16|)\s+([vp]\d+),\s*(-?0x[0-9a-f]+|-?\d+)\s*$")
GUARD = re.compile(r"\n    new-instance (v\d+), Landroid/os/RemoteException;\n\n"
                   r"    const-string (v\d+), \"OneOS: ([\w.$]+) [^\"\n]*\"\n\n"
                   r"    invoke-direct \{\1, \2\}, Landroid/os/RemoteException;-><init>\(Ljava/lang/String;\)V\n\n"
                   r"    throw \1\n")


def die(msg):
    sys.exit(f"a13_camera_bridge: {msg}")


def read_table(path):
    out = {}
    for line in open(path):
        if line.startswith("#") or not line.strip():
            continue
        iface, name, code, sig = line.split()
        out.setdefault(iface, {})[name] = (int(code), sig)
    return out


def find(root, cls, need=True):
    hits = [os.path.join(root, d, cls) for d in sorted(os.listdir(root))
            if d.startswith("smali") and os.path.isfile(os.path.join(root, d, cls))]
    if len(hits) != 1 and need:
        die(f"{cls}: found {len(hits)} times (one expected)")
    return hits[0] if hits else None


def guest_table(root, iface):
    base = iface.replace(".", "/")
    st = open(find(root, base + "$Stub.smali")).read()
    pr = open(find(root, base + "$Stub$Proxy.smali")).read()
    codes = {m.group(1): int(m.group(2), 16) for m in
             re.finditer(r"^\.field (?:[\w-]+ )*TRANSACTION_(\w+):I = (0x[0-9a-f]+)", st, re.M)}
    sigs = {m.group(1): m.group(2) for m in
            re.finditer(r"^\.method public (?:[\w-]+ )*(\w+)(\([^)]*\)\S+)$", pr, re.M) if m.group(1) in codes}
    if set(codes) != set(sigs):
        die(f"{iface}: no proxy signature for {sorted(set(codes) - set(sigs))}")
    return {n: (codes[n], sigs[n]) for n in codes}


def params(sig):
    a = sig[1:sig.index(")")]
    out, i = [], 0
    while i < len(a):
        j = i
        while a[j] == "[":
            j += 1
        if a[j] == "L":
            j = a.index(";", j)
        out.append(a[i:j + 1])
        i = j + 1
    return out


def ret(sig):
    return sig[sig.index(")") + 1:]


def is_interface(root, t):
    if not (t.startswith("L") and t.endswith(";")):
        return False
    return find(root, t[1:-1] + "$Stub.smali", need=False) is not None


def parcel_writes(root, t):
    text = open(find(root, t[1:-1] + ".smali")).read()
    m = re.search(r"^\.method public (?:[\w-]+ )*writeToParcel\(Landroid/os/Parcel;I\)V$(.*?)^\.end method", text, re.M | re.S)
    if not m:
        die(f"{t}: no writeToParcel")
    return re.findall(r"Landroid/os/Parcel;->(write\w+)\(", m.group(1))


def plain(root, t):
    if t in SAME_LAYOUT:
        got = parcel_writes(root, t)
        if got != SAME_LAYOUT[t]:
            die(f"{t}: the guest writes {got}, One UI 9 {SAME_LAYOUT[t]}")
        return True
    return t == "V" or bool(PLAIN.match(t)) or is_interface(root, t)


def methods(text):
    for m in re.finditer(r"^\.method [^\n]*$", text, re.M):
        end = text.find("\n.end method", m.end())
        if end < 0:
            die("method without .end method")
        yield m.start(), end, m.group(0)


def name_sig(header):
    m = re.search(r" ([\w$<>]+)(\([^)]*\)\S+)$", header)
    return (m.group(1), m.group(2)) if m else (None, None)


def first_instruction(lines, start):
    j = start
    while j < len(lines):
        s = lines[j].strip()
        if s.startswith(".annotation"):
            j = next(k for k in range(j, len(lines)) if lines[k].strip() == ".end annotation") + 1
            continue
        if s == "" or s.startswith((".locals", ".registers", ".param", ".end param", ".line", ".prologue", "#")):
            j += 1
            continue
        return j
    die("no instruction")


def bridge_body(header, cls, prefix, name, sig):
    """The proxy method calling OneOSCam.<prefix><Name>(IInterface self, args...)."""
    args = params(sig)
    r = ret(sig)
    nregs = 1 + sum(2 if a in ("J", "D") else 1 for a in args)
    target = f"{prefix}{name[0].upper()}{name[1:]}"
    call = f"(Landroid/os/IInterface;{''.join(args)}){r}"
    lines = [header, "    .locals 2", "",
             f"    # OneOS: One UI 9's arguments and layouts (patches/a13_camera_bridge.py, OneOSCam).",
             f"    invoke-static/range {{p0 .. p{nregs - 1}}}, {CAM}->{target}{call}", ""]
    if r == "V":
        lines.append("    return-void")
    elif r in ("J", "D"):
        lines += ["    move-result-wide v0", "", "    return-wide v0"]
    elif r.startswith(("L", "[")):
        lines += ["    move-result-object v0", "", "    return-object v0"]
    else:
        lines += ["    move-result v0", "", "    return v0"]
    return "\n".join(lines) + "\n", target + call


def patch_proxy(root, iface, host, guest, bridged, prefix, changed, wanted_bridge):
    path = find(root, iface.replace(".", "/") + "$Stub$Proxy.smali")
    text = open(path).read()
    pieces, pos = [], 0
    done = set()
    for s, e, header in methods(text):
        name, sig = name_sig(header)
        body = text[s:e]
        if name not in guest or TRANSACT not in body:
            continue
        gcode, gsig = guest[name]
        if sig != gsig:
            die(f"{iface}.{name}: proxy signature {sig}, table {gsig}")
        if name in bridged:
            new, target = bridge_body(header, iface, prefix, name, sig)
            wanted_bridge.add(target)
            pieces += [text[pos:s], new.rstrip("\n")]
            pos = e
            done.add(name)
            changed.append(f"{iface}.{name}: OneOSCam.{target.split('(')[0]}")
            continue
        h = host.get(name)
        if h is None or h[1] != gsig:
            if not GUARD.search(body):
                die(f"{iface}.{name}: not on One UI 9 as it is, and the guard's throw is not in it")
            changed.append(f"{iface}.{name}: kept refused ({'missing' if h is None else 'signature'} on One UI 9)")
            continue
        hcode = h[0]
        for t in params(gsig) + [ret(gsig)]:
            base = t.lstrip("[")
            if base.startswith("L") and not plain(root, base) and base not in VERIFIED:
                die(f"{iface}.{name}: kept with One UI 9's code, but its {t} is not a verified layout")
        if ret(gsig).lstrip("[") == "Landroid/hardware/camera2/impl/CameraMetadataNative;":
            die(f"{iface}.{name}: returns One UI 9's metadata unfiltered")
        m = list(GUARD.finditer(body))
        if len(m) > 1:
            die(f"{iface}.{name}: {len(m)} guard throws")
        if m:
            if m[0].group(3) != f"{iface}.{name}":
                die(f"{iface}.{name}: the guard's throw names {m[0].group(3)}")
            body = body[:m[0].start()] + "\n" + body[m[0].end():]
        if hcode != gcode:
            lines = body.split("\n")
            ti = [i for i, l in enumerate(lines) if TRANSACT in l]
            if len(ti) != 1:
                die(f"{iface}.{name}: {len(ti)} transact calls")
            reg = re.search(r"invoke-interface \{([^}]*)\}", lines[ti[0]]).group(1).split(", ")[1]
            ci = next((i for i in range(ti[0] - 1, -1, -1) if CONST.match(lines[i]) and CONST.match(lines[i]).group(3) == reg), None)
            if ci is None or int(CONST.match(lines[ci]).group(4), 0) != gcode:
                die(f"{iface}.{name}: no const {gcode} for {reg} before transact")
            lines[ci] = f"{CONST.match(lines[ci]).group(1)}const/16 {reg}, {hex(hcode)}"
            body = "\n".join(lines)
        if m or hcode != gcode:
            changed.append(f"{iface}.{name}: {gcode} -> {hcode}{' (guard throw removed)' if m else ''}")
        pieces += [text[pos:s], body]
        pos = e
    pieces.append(text[pos:])
    if done != bridged & set(guest):
        die(f"{iface}: bridged {sorted(done)}, expected {sorted(bridged & set(guest))}")
    open(path, "w").write("".join(pieces))
    return os.path.relpath(path, root).split(os.sep)[0]


def hook_on_transact(root, iface, owner, entry, argtype, changed):
    path = find(root, iface.replace(".", "/") + "$Stub.smali")
    text = open(path).read()
    bodies = [(s, e, h) for s, e, h in methods(text) if " onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z" in h]
    if len(bodies) != 1:
        die(f"{iface}$Stub: {len(bodies)} onTransact methods")
    s, e, _ = bodies[0]
    body = text[s:e]
    if "OneOS hook" in body:
        die(f"{iface}$Stub.onTransact: already hooked")
    lines = body.split("\n")
    j = first_instruction(lines, 1)
    lines[j:j] = [
        f"    # OneOS hook (patches/a13_camera_bridge.py): One UI 9's calls first; >= 0 go on with that code,",
        f"    # -1 answer false, -2 answer true.",
        f"    invoke-static/range {{p0 .. p4}}, {owner}->{entry}({argtype}ILandroid/os/Parcel;Landroid/os/Parcel;I)I",
        "",
        "    move-result p1",
        "",
        "    if-gez p1, :oneos_hook_go",
        "",
        "    add-int/lit8 p1, p1, 0x2",
        "",
        "    xor-int/lit8 p1, p1, 0x1",
        "",
        "    return p1",
        "",
        "    :oneos_hook_go",
    ]
    open(path, "w").write(text[:s] + "\n".join(lines) + text[e:])
    changed.append(f"{iface}$Stub.onTransact: {entry} first")
    return os.path.relpath(path, root).split(os.sep)[0]


def drop_entries(root, iface, host, guest):
    out = []
    for (i, hname), gname in sorted(DROPS.items()):
        if i != iface:
            continue
        hc, hs = host[hname]
        gc, gs = guest[gname]
        hp, gp = params(hs), params(gs)
        k = next((k for k in range(len(gp) + 1) if hp[:k] == gp[:k] and hp[k] == "I" and hp[k + 1:] == gp[k:]), None)
        if k is None or ret(hs) != ret(gs) or not all(plain(root, t) for t in gp + [ret(gs)]):
            die(f"{iface}.{hname} is not {gname} with one int added ({hs} / {gs})")
        if not all(t in ("I", "Z", "Ljava/lang/String;", "Landroid/os/IBinder;") for t in gp[:k]):
            die(f"{iface}.{hname}: OneOSHostIn cannot read {gp[:k]}")
        out.append(f"{hc}:{gc}:{''.join(gp[:k])}")
    return "|".join(out)


def reverse_map(root, iface, host, guest, changed):
    pairs, refused = [], []
    for name, (hc, hs) in sorted(host.items(), key=lambda x: x[1][0]):
        if (iface, name) in DROPS:
            continue
        g = guest.get(ALIASES.get((iface, name), name))
        why = None
        if g is None:
            why = "missing"
        elif (iface, name) in NOT_FROM_HOST:
            why = "layout"
        else:
            gc, gs = g
            hp, gp = params(hs), params(gs)
            if ret(hs) != ret(gs) or gp != hp[:len(gp)]:
                why = "signature"
            elif not all(plain(root, t) for t in gp + [ret(gs)]):
                why = "parcelable"
        if why:
            refused.append(f"{name}({hc}, {why})")
        elif len(params(g[1])) < len(params(hs)):
            # Android 13's stubs end with enforceNoDataAvail: OneOSHostIn cuts One UI 9's extra
            # arguments off, reading past the guest's own by these types.
            for t in params(g[1]):
                if not (re.match(r"^([ZBSCIJFD]|\[[IJB]|\[?Ljava/lang/String;)$", t) or t == "Landroid/os/IBinder;" or is_interface(root, t)):
                    die(f"{iface}.{name}: OneOSHostIn cannot read past {t}")
            pairs.append(f"{hc}:{g[0]}:{''.join(params(g[1]))}")
        else:
            pairs.append(f"{hc}:{g[0]}")
    changed.append(f"{iface}: {len(pairs)} One UI 9 codes mapped, {len(refused)} refused")
    return ",".join(pairs), refused


def main(root):
    host_cam = read_table(HOST_CAM)
    host_rev = read_table(HOST_REV)
    for iface, want in EXPECT.items():
        for name, (code, sig) in want.items():
            got = host_cam.get(iface, {}).get(name)
            if got is None or got[0] != code or (sig is not None and got[1] != sig):
                die(f"host table: {iface}.{name} is {got}, OneOSCam expects ({code}, {sig})")
        for name, (code, _) in host_cam[iface].items():
            if iface in (CBS, LIS) and name not in want:
                die(f"host table: {iface}.{name} ({code}) is not handled by OneOSCam")
    changed, dirs = [], set()

    # The bridge classes, in a new dex.
    if find(root, f"{PKG}/OneOSCam.smali", need=False):
        die("OneOSCam is already in this jar")
    n = 2
    while os.path.isdir(os.path.join(root, f"smali_classes{n}")):
        n += 1
    newdir = f"smali_classes{n}"
    maps = {}
    for iface, (entry, ph) in REVERSE.items():
        host = host_rev.get(iface)
        if host is None:
            die(f"{iface} not in {HOST_REV}")
        guest = guest_table(root, iface)
        if ph:
            maps[ph], refused = reverse_map(root, iface, host, guest, changed)
            if iface == "com.android.internal.app.IAppOpsService":
                maps["@APPOPS_DROP@"] = drop_entries(root, iface, host, guest)
                changed.append(f"{iface}: device int cut out of {maps['@APPOPS_DROP@']}")
            print(f"a13_camera_bridge: {iface} refused from One UI 9: {' '.join(refused)}", file=sys.stderr)
        else:
            for name, (hc, hs) in host.items():
                if guest.get(name) != (hc, hs):
                    die(f"{iface}.{name}: One UI 9 {hc} {hs}, guest {guest.get(name)} (the special handler assumes equal)")
    for f in sorted(os.listdir(BRIDGE_SMALI)):
        if not f.endswith(".smali"):
            continue
        dst = os.path.join(root, newdir, PKG, f)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        text = open(os.path.join(BRIDGE_SMALI, f)).read()
        for ph, val in maps.items():
            text = text.replace(f'"{ph}"', f'"{val}"')
        if re.search(r'"@[A-Z_]+@"', text):
            die(f"{f}: a map placeholder is left")
        open(dst, "w").write(text)
    dirs.add(newdir)
    changed.append(f"OneOSCam, OneOSHostIn: {newdir}")
    cam_smali = open(os.path.join(root, newdir, PKG, "OneOSCam.smali")).read()

    wanted = set()
    for iface, bridged, prefix in ((SVC, BRIDGE_SVC, "svc"), (DEV, BRIDGE_DEV, "dev")):
        dirs.add(patch_proxy(root, iface, host_cam[iface], guest_table(root, iface), bridged, prefix, changed, wanted))
    for target in sorted(wanted):
        if f".method public static {target}" not in cam_smali:
            die(f"OneOSCam has no {target}")
    dirs.add(hook_on_transact(root, CBS, CAM, "callbacksIn", "Landroid/hardware/camera2/ICameraDeviceCallbacks;", changed))
    dirs.add(hook_on_transact(root, LIS, CAM, "listenerIn", "Landroid/hardware/ICameraServiceListener;", changed))
    for iface, (entry, _) in REVERSE.items():
        dirs.add(hook_on_transact(root, iface, HIN, entry, "Landroid/os/Binder;", changed))
    for c in changed:
        print(f"a13_camera_bridge: {c}", file=sys.stderr)
    for d in sorted(dirs):
        print(d)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
