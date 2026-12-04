"""One UI 5.1 (Android 13) guest: its native camera client (libcamera_client.so) with One UI 9's codes.

oneos-oneui51 fork, round 19. The Java camera clients go through framework.jar's OneOSCam
(a13_camera_bridge.py); the native client still serves CameraMetadataNative.setupGlobalVendorTagDescriptor
in every camera app (BpCameraService::getCameraVendorTagDescriptor and getCameraVendorTagCache, Android
13's 10 and 11, One UI 9's 11 and 12: unpatched, 10 reached One UI 9's getCameraCharacteristics and 11 its
getCameraVendorTagDescriptor). pixel_camera_native.py does the patching with a table made here:
  - BpCameraService / BpCameraDeviceUser: a method One UI 9 has with the same Java signature gets One UI
    9's code; every other one (the calls OneOSCam rewrites in Java, addListener, whose CameraStatus
    gained a field, and the stream and session configuration calls whose native parcelables differ) goes to an unused code, which One UI 9 answers
    with "unknown transaction" and the client returns as an error.
  - BnCameraServiceListener / BnCameraDeviceCallbacks: a code that is another method on One UI 9 is
    ignored (One UI 9's full callback tables).
Tables: oneui51/host_camera_S911BXXUAGZIF.txt and oneui51/guest_camera_oneui51.txt.

Android 13's BnCameraServiceListener::onTransact is a jump table pixel_camera_native.py does not find:
run with ONEOS_CAMERA_NATIVE_SKIP_BN=1 (codes 7 and 8 stay; only an NDK client registers a native
listener, and addListener is refused natively, so none is registered).

Usage: a13_camera_native.py <libcamera_client.so> <out.so>
"""
import os
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import pixel_camera_native as pcn  # noqa: E402

SVC = "android.hardware.ICameraService"
DEV = "android.hardware.camera2.ICameraDeviceUser"
CALLBACKS = ("android.hardware.ICameraServiceListener", "android.hardware.camera2.ICameraDeviceCallbacks")
NATIVE_LAYOUT_DIFFERS = {(SVC, "addListener"), (DEV, "createStream"), (DEV, "updateOutputConfiguration"),
                         (DEV, "finalizeOutputConfigurations"), (DEV, "isSessionConfigurationSupported")}


def table(path):
    out = {}
    for line in open(path):
        if line.startswith("#") or not line.strip():
            continue
        i, n, c, s = line.split()
        out.setdefault(i, {})[n] = (int(c), s)
    return out


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    host = table(os.path.join(HERE, "oneui51", "host_camera_S911BXXUAGZIF.txt"))
    guest = table(os.path.join(HERE, "oneui51", "guest_camera_oneui51.txt"))
    lines, refused = [], set()
    for iface in (SVC, DEV):
        for name, (gc, gs) in guest[iface].items():
            h = host[iface].get(name)
            if h and h[1] == gs and (iface, name) not in NATIVE_LAYOUT_DIFFERS:
                lines.append(f"{iface} {name} {h[0]} {h[1]}")
            elif name not in pcn.NOT_TO_HOST:
                refused.add(name)
    for iface in CALLBACKS:
        for name, (hc, hs) in host[iface].items():
            lines.append(f"{iface} {name} {hc} {hs}")
    # pixel_camera_native looks a method up in its own interface's table first, so a name kept on one
    # interface (ICameraDeviceUser.getCameraInfo) and refused on the other (ICameraService's) stays apart.
    pcn.GUEST_ONLY_STATUS |= refused
    print(f"a13_camera_native: refused (unused code): {' '.join(sorted(refused))}", file=sys.stderr)
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False) as t:
        t.write("\n".join(lines) + "\n")
    try:
        sys.argv = [sys.argv[0], t.name, sys.argv[1], sys.argv[2]]
        pcn.main()
    finally:
        os.unlink(t.name)


if __name__ == "__main__":
    main()
