"""One UI 5.1 (Android 13) guest: its tethering module on One UI 9's netd.

oneos-oneui51 fork, round 22. Turning the hotspot on froze the guest: the guest's tethering module (the
Android 13 com.android.tethering APEX, TetheringGoogle.apk, run in com.android.networkstack.process)
calls INetd.networkAddRoute (62) to route the hotspot's subnet, One UI 9's netd answers it with
EX_UNSUPPORTED_OPERATION (the String variant is gone; networkAddRouteParcel, 97, replaced it in
Android 12), nothing in the module catches UnsupportedOperationException, the network stack process
died, and the guest's system_server crashed on purpose ("Lost network stack").

In the APK's android.net.INetd$Stub$Proxy (its own copy, not the framework's):
  - networkAddRoute / networkRemoveRoute send the same route as networkAddRouteParcel (97) /
    networkRemoveRouteParcel (99), a RouteInfoParcel (destination, ifName, nextHop, mtu 0), which is
    what Android 13's netd did with the String variant;
  - every readException() goes through com.oneos.OneOSTetherNetd.readException(Parcel), which logs and
    ignores UnsupportedOperationException (the call had no effect, as on a netd without it) and
    rethrows everything else.
The codes are INetd's (a stable, frozen interface; the same on One UI 9: TRANSACTION_networkAddRoute 62,
networkAddRouteParcel 97 in its services.jar). Every edit must match exactly (fail closed).

Usage: a13_tethering_netd.py <apktool-decoded TetheringGoogle.apk>
Prints the smali directories it changed.
"""
import os
import re
import sys

PROXY = os.path.join("android", "net", "INetd$Stub$Proxy.smali")
PARCEL = os.path.join("android", "net", "RouteInfoParcel.smali")
HELPER_REL = os.path.join("com", "oneos", "OneOSTetherNetd.smali")
HELPER = """.class public final Lcom/oneos/OneOSTetherNetd;
.super Ljava/lang/Object;
.source "OneOSTetherNetd.java"


# OneOS (oneos-oneui51 fork, patches/a13_tethering_netd.py): an INetd call One UI 9's netd no longer
# implements is ignored, not fatal to the network stack process.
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

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p0, "tethering: an INetd call One UI 9's netd does not implement, ignored: "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-static {v1, p0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
"""
CALL = re.compile(r"^(\s*)invoke-virtual \{([vp]\d+)\}, Landroid/os/Parcel;->readException\(\)V\s*$", re.M)
WRITES = re.compile(r"    invoke-virtual \{v0, p2\}, Landroid/os/Parcel;->writeString\(Ljava/lang/String;\)V\n\n"
                    r"(?:    \.line \d+\n)?    invoke-virtual \{v0, p3\}, Landroid/os/Parcel;->writeString\(Ljava/lang/String;\)V\n\n"
                    r"(?:    \.line \d+\n)?    invoke-virtual \{v0, p4\}, Landroid/os/Parcel;->writeString\(Ljava/lang/String;\)V\n")
PARCEL_WRITES = ("    # OneOS (a13_tethering_netd.py): as a RouteInfoParcel for One UI 9's netd.\n"
                 "    const/4 v2, 0x1\n\n"
                 "    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V\n\n"
                 "    new-instance v2, Landroid/net/RouteInfoParcel;\n\n"
                 "    invoke-direct {v2}, Landroid/net/RouteInfoParcel;-><init>()V\n\n"
                 "    iput-object p3, v2, Landroid/net/RouteInfoParcel;->destination:Ljava/lang/String;\n\n"
                 "    iput-object p2, v2, Landroid/net/RouteInfoParcel;->ifName:Ljava/lang/String;\n\n"
                 "    iput-object p4, v2, Landroid/net/RouteInfoParcel;->nextHop:Ljava/lang/String;\n\n"
                 "    const/4 p2, 0x0\n\n"
                 "    iput p2, v2, Landroid/net/RouteInfoParcel;->mtu:I\n\n"
                 "    invoke-virtual {v2, v0, p2}, Landroid/net/RouteInfoParcel;->writeToParcel(Landroid/os/Parcel;I)V\n")


def die(msg):
    sys.exit(f"a13_tethering_netd: {msg}")


def find(root, rel):
    hits = [os.path.join(root, d, rel) for d in sorted(os.listdir(root))
            if d.startswith("smali") and os.path.isfile(os.path.join(root, d, rel))]
    if len(hits) != 1:
        die(f"{rel}: found {len(hits)} times")
    return hits[0]


def main(root):
    path = find(root, PROXY)
    pdir = os.path.relpath(path, root).split(os.sep)[0]
    ptext = open(find(root, PARCEL)).read()
    for f in ("destination:Ljava/lang/String;", "ifName:Ljava/lang/String;", "nextHop:Ljava/lang/String;", "mtu:I"):
        if f".field public {f}" not in ptext:
            die(f"RouteInfoParcel has no {f}")
    if ".method public final writeToParcel(Landroid/os/Parcel;I)V" not in ptext:
        die("RouteInfoParcel.writeToParcel")
    text = open(path).read()
    for name, old, new in (("networkAddRoute", 0x3e, 0x61), ("networkRemoveRoute", 0x3f, 0x63)):
        head = f".method public {name}(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V"
        if text.count(head) != 1:
            die(f"{name}: {text.count(head)} methods")
        s = text.index(head)
        e = text.index(".end method", s)
        body = text[s:e]
        if len(WRITES.findall(body)) != 1:
            die(f"{name}: the three writeString calls not found once")
        body = WRITES.sub(lambda m: PARCEL_WRITES, body)
        c = f"    const/16 p1, {hex(old)}\n"
        if body.count(c) != 1:
            die(f"{name}: transaction code {hex(old)} not found once")
        body = body.replace(c, f"    const/16 p1, {hex(new)}\n")
        text = text[:s] + body + text[e:]
    n = len(CALL.findall(text))
    if n == 0:
        die("no readException() in the proxy")
    text = CALL.sub(lambda m: f"{m.group(1)}invoke-static {{{m.group(2)}}}, Lcom/oneos/OneOSTetherNetd;->readException(Landroid/os/Parcel;)V", text)
    open(path, "w").write(text)
    hp = os.path.join(root, pdir, HELPER_REL)
    os.makedirs(os.path.dirname(hp), exist_ok=True)
    open(hp, "w").write(HELPER)
    print(f"a13_tethering_netd: routes as RouteInfoParcel, {n} readException calls tolerant", file=sys.stderr)
    print(pdir)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
