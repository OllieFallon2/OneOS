#!/usr/bin/env python3
"""Android 13 guest (oneos-oneui51 fork): One UI 9's netd refusing an old INetd call is not fatal.

INetd is a stable, versioned interface, so Android 13's calls keep their numbers on One UI 9's (Android 17)
netd; but netd answers several of them that the connectivity module took over since (socketDestroy, the
firewall and bandwidth calls) with EX_UNSUPPORTED_OPERATION. Android 13's callers catch only RemoteException
and ServiceSpecificException, so the UnsupportedOperationException killed system_server
(NetworkPolicyManagerService -> NetworkManagementService.closeSocketsForFirewallChainLocked ->
INetd.socketDestroy, sixth S23 session 2026-12-04).

Every readException() in android.net.INetd$Stub$Proxy (services.jar) goes through
com.android.server.OneOSNetdCompat.readException(Parcel), which logs and ignores
UnsupportedOperationException and rethrows everything else: the call had no effect, as on a netd without it.
Nothing new is sent to netd. Fails closed: the proxy must have readException() calls, all replaced.

    guest_netd_unsupported_a13.py <services smali dir>   -> prints the smali dir it changed
"""
import os
import re
import sys

PROXY = os.path.join("android", "net", "INetd$Stub$Proxy.smali")
CALL = re.compile(r"^(\s*)invoke-virtual \{([vp]\d+)\}, Landroid/os/Parcel;->readException\(\)V\s*$")
HELPER = """.class public final Lcom/android/server/OneOSNetdCompat;
.super Ljava/lang/Object;
.source "OneOSNetdCompat.java"


# OneOS (oneos-oneui51 fork, patches/guest_netd_unsupported_a13.py): an INetd call One UI 9's netd no longer
# implements is ignored, not fatal.
.method public static readException(Landroid/os/Parcel;)V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readException()V
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "OneOS"

    const-string v2, "netd: an INetd call One UI 9's netd does not support was ignored"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
"""


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + PROXY)]
    if len(hits) != 1:
        sys.exit(f"guest_netd_unsupported_a13: {len(hits)} INetd$Stub$Proxy classes")
    path = hits[0]
    smali_dir = path[:-len(PROXY)].rstrip(os.sep)
    helper = os.path.join(smali_dir, "com", "android", "server", "OneOSNetdCompat.smali")
    if os.path.exists(helper):
        sys.exit("guest_netd_unsupported_a13: already patched")
    lines = open(path).read().split("\n")
    n = 0
    for i, l in enumerate(lines):
        m = CALL.match(l)
        if m:
            lines[i] = f"{m.group(1)}invoke-static {{{m.group(2)}}}, Lcom/android/server/OneOSNetdCompat;->readException(Landroid/os/Parcel;)V"
            n += 1
    left = sum(1 for l in lines if "Landroid/os/Parcel;->readException()V" in l)
    if n == 0 or left:
        sys.exit(f"guest_netd_unsupported_a13: {n} readException() calls replaced, {left} left")
    with open(path, "w") as f:
        f.write("\n".join(lines))
    os.makedirs(os.path.dirname(helper), exist_ok=True)
    with open(helper, "w") as f:
        f.write(HELPER)
    print(f"INetd: {n} replies read through OneOSNetdCompat (UnsupportedOperationException ignored)", file=sys.stderr)
    print(os.path.relpath(smali_dir, root).split(os.sep)[0] if os.path.relpath(smali_dir, root) != "." else os.path.basename(smali_dir))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
