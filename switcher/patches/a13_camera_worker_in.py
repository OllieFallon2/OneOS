"""One UI 5.1 (Android 13) guest: One UI 9's cameraserver's calls into the guest's Samsung camera worker.

oneos-oneui51 fork, round 19. The guest's system_server registers media.camera.worker
(com.samsung.android.camera.ICameraServiceWorker, services.jar) and One UI 9's cameraserver calls it on
every camera open with One UI 9's codes: from 5 on they are another method in the guest
(setDeviceOrientationListener reached notifyCameraSessionEvent, storeLoggingData
getDeviceInjectorOverride). Its Stub.onTransact asks framework.jar's OneOSHostIn.inCameraWorker first
(a13_camera_bridge.py's hook, MAP_CAMERA_WORKER there), which this checks against One UI 9's table
(oneui51/host_reverse_S911BXXUAGZIF.txt) and this jar before hooking (fail closed).

Usage: a13_camera_worker_in.py <apktool-decoded services.jar>
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import a13_camera_bridge as b  # noqa: E402

IFACE = "com.samsung.android.camera.ICameraServiceWorker"
WORKER_MAP = "1:1,2:2,3:3,4:4,5:6,6:7,7:8"


def main(root):
    src = open(os.path.join(b.D51, "camera", "OneOSHostIn.java")).read()
    if f'MAP_CAMERA_WORKER = "{WORKER_MAP}"' not in src:
        b.die("OneOSHostIn's MAP_CAMERA_WORKER is not the map checked here")
    host = b.read_table(b.HOST_REV).get(IFACE)
    if not host:
        b.die(f"{IFACE} not in {b.HOST_REV}")
    guest = b.guest_table(root, IFACE)
    want = {}
    for name, (hc, hs) in host.items():
        g = guest.get(name)
        if g and g[1] == hs and all(b.plain(root, t) for t in b.params(hs) + [b.ret(hs)]):
            want[hc] = g[0]
    got = dict((int(k), int(v)) for k, v in (kv.split(":") for kv in WORKER_MAP.split(",")))
    if got != want:
        b.die(f"{IFACE}: the tables give {sorted(want.items())}, OneOSHostIn has {sorted(got.items())}")
    changed = []
    d = b.hook_on_transact(root, IFACE, b.HIN, "inCameraWorker", "Landroid/os/Binder;", changed)
    for c in changed:
        print(f"a13_camera_worker_in: {c}", file=sys.stderr)
    print(d)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
