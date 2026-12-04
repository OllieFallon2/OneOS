#!/usr/bin/env python3
"""Android 13 guest (oneos-oneui51 fork): initialize One UI 9's DnsResolver the way One UI 9's own
ConnectivityService does, before the guest's ConnectivityService starts.

One UI 9's DnsResolver (libnetd_resolv.so in its tethering module, loaded by its netd: shared) answers every
call with IllegalStateException "Resolver is not initialized" until IDnsResolverUnstable.initialize() is called.
One UI 9's ConnectivityService does that at start (BaseDnsConfigService.initializeDnsResolverUnstable):

    IBinder u = IDnsResolver.getUnstableInterface();                 // IDnsResolver transaction 17
    IDnsResolverUnstable.initialize(callback, "libresolvrs_doh_ffi.so", useNewDnsProxy = false)  // transaction 2

with a callback (IDnsResolverUnstableCallback, transaction 1) answering checkPermission(permission, pid, uid)
as Context.checkPermission(...) == PERMISSION_GRANTED. Android 13's ConnectivityService (the image's own
tethering module) knows nothing of it, so the guest's first network (round 13: mobile data on LTE) died in
IDnsResolver.createNetworkCache and took system_server with it.

netd is restarted for every session (guest_start.sh) and again at the return (return_to_oneui.sh), so the
resolver this initializes is the session's own: One UI 9 initializes a fresh one after the return.

This adds com.android.server.OneOSDnsResolverInit (once per boot; any failure is logged and ignored, the guest
then behaves as before) and calls it in SystemServer.startOtherServices right before "StartConnectivityService".
The callback answers with the guest system_server's own permission check (pid/uid are the guest's callers);
should that check itself fail, uids below 10000 are allowed and apps are not.
Fails closed: the "StartConnectivityService" trace string must be found exactly once in SystemServer.

    guest_dns_resolver_init_a13.py <services smali dir>   -> prints the smali dir it changed
"""
import os
import re
import sys

MARK = "OneOS: IDnsResolverUnstable.initialize"
CALL = "    invoke-static {}, Lcom/android/server/OneOSDnsResolverInit;->init()V\n\n"

INIT = r""".class public final Lcom/android/server/OneOSDnsResolverInit;
.super Ljava/lang/Object;
.source "OneOSDnsResolverInit.java"

# OneOS: IDnsResolverUnstable.initialize for One UI 9's DnsResolver (patches/guest_dns_resolver_init_a13.py)

.field private static sCallback:Landroid/os/IBinder;

.field private static sDone:Z


.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 8

    sget-boolean v0, Lcom/android/server/OneOSDnsResolverInit;->sDone:Z

    if-eqz v0, :cond_run

    return-void

    :cond_run
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/server/OneOSDnsResolverInit;->sDone:Z

    :try_start_0
    const-string v0, "dnsresolver"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_have

    const-string v1, "OneOS"

    const-string v2, "dnsresolver: no service; IDnsResolverUnstable not initialized"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_have
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const-string v3, "android.net.IDnsResolver"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/16 v3, 0x11

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    if-nez v5, :cond_have2

    const-string v1, "OneOS"

    const-string v2, "dnsresolver: no unstable interface; IDnsResolverUnstable not initialized"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_have2
    new-instance v6, Lcom/android/server/OneOSDnsResolverInit$Callback;

    invoke-direct {v6}, Lcom/android/server/OneOSDnsResolverInit$Callback;-><init>()V

    sput-object v6, Lcom/android/server/OneOSDnsResolverInit;->sCallback:Landroid/os/IBinder;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const-string v3, "android.net.resolv.unstable.descriptor.IDnsResolverUnstable"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    const-string v3, "libresolvrs_doh_ffi.so"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    const/4 v3, 0x2

    invoke-interface {v5, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    const-string v1, "OneOS"

    const-string v2, "DnsResolver initialized (IDnsResolverUnstable.initialize, as One UI 9's ConnectivityService does)"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "OneOS"

    const-string v2, "IDnsResolverUnstable.initialize failed; the guest goes on without it"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
"""

CALLBACK = r""".class final Lcom/android/server/OneOSDnsResolverInit$Callback;
.super Landroid/os/Binder;
.source "OneOSDnsResolverInit.java"


.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const/4 v0, 0x0

    const-string v1, "android.net.resolv.unstable.descriptor.IDnsResolverUnstableCallback"

    invoke-virtual {p0, v0, v1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_super

    const-string v1, "android.net.resolv.unstable.descriptor.IDnsResolverUnstableCallback"

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    :try_start_0
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v4

    invoke-virtual {v4, v1, v2, v3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_denied

    goto :goto_granted

    :catch_0
    const/16 v1, 0x2710

    if-lt v3, v1, :goto_granted

    :cond_denied
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    return v0

    :goto_granted
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    return v0

    :cond_super
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0
.end method
"""


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + os.path.join("com", "android", "server", "SystemServer.smali"))]
    if len(hits) != 1:
        sys.exit(f"guest_dns_resolver_init_a13: {len(hits)} SystemServer classes")
    path = hits[0]
    src = open(path).read()
    if MARK in src or "OneOSDnsResolverInit" in src:
        sys.exit("guest_dns_resolver_init_a13: already patched")
    m = list(re.finditer(r'^    const-string (v\d+), "StartConnectivityService"\n', src, re.M))
    if len(m) != 1:
        sys.exit(f"guest_dns_resolver_init_a13: StartConnectivityService found {len(m)} times")
    after = src[m[0].end():m[0].end() + 600]
    if "ConnectivityServiceInitializer" not in after:
        sys.exit("guest_dns_resolver_init_a13: StartConnectivityService is not followed by ConnectivityServiceInitializer")
    src = src[:m[0].start()] + f"    # {MARK} before the guest's ConnectivityService starts\n" + CALL + src[m[0].start():]
    with open(path, "w") as f:
        f.write(src)
    d = os.path.dirname(path)
    for name, body in (("OneOSDnsResolverInit.smali", INIT), ("OneOSDnsResolverInit$Callback.smali", CALLBACK)):
        p = os.path.join(d, name)
        if os.path.exists(p):
            sys.exit(f"guest_dns_resolver_init_a13: {name} already exists")
        with open(p, "w") as f:
            f.write(body)
    print("SystemServer: One UI 9's DnsResolver initialized (IDnsResolverUnstable) before ConnectivityService", file=sys.stderr)
    print(os.path.relpath(path, root).split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
