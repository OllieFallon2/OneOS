"""Android 13 guest (oneos-oneui51 fork): the guest's Java IServiceManager speaks One UI 9's numbering.

The guest shares One UI's servicemanager. Android 17 inserted getService2 (2) and checkService2 (4) and
getUpdatableNames (12), so 12 of Android 13's 13 codes name another method there: an Android 13
addService (3) would run One UI's checkService, listServices (4) checkService2, and so on.

Every transact() in android.os.IServiceManager$Stub$Proxy (framework.jar) gets the phone's code for
the same method. Fails closed: each method must load its code with one `const/4|const/16 vX, N`
right before transact where N is the guest table's code, have the same signature in both tables, and
every guest method must exist on the phone. The callbacks servicemanager makes into the guest
(IServiceCallback.onRegistration, IClientCallback.onClients) are code 1 with one signature on both.

Usage: guest_servicemanager_codes.py <smali root> [<guest table> <host table>]
(default: oneui51/guest_aidl.tab and oneui51/host_aidl_S911BXXUAGZIF.tab). Prints the changed smali dir.
"""
import os
import re
import sys

IFACE = "android.os.IServiceManager"
CALLBACKS = ("android.os.IServiceCallback", "android.os.IClientCallback")
HEADER = re.compile(r"^\.method (?:[\w-]+ )*?([\w$<>]+)(\([^)]*\)\S+)$")
TRANSACT = re.compile(r"invoke-interface \{v\d+, (v\d+), v\d+, v\d+, v\d+\}, Landroid/os/IBinder;->transact\(")


def load(path):
    t = {}
    for line in open(path):
        if line.startswith("#"):
            continue
        f = line.split()
        if len(f) >= 4:
            t.setdefault(f[0], {})[f[1]] = (int(f[2]), f[3])
    return t


def main(root, gpath, hpath):
    g, h = load(gpath), load(hpath)
    for cb in CALLBACKS:
        if cb in g and cb in h and g[cb] != h[cb]:
            sys.exit(f"{cb}: differs on the phone ({g[cb]} vs {h[cb]}); servicemanager's callbacks would misparse")
    gm, hm = g.get(IFACE), h.get(IFACE)
    if not gm or not hm:
        sys.exit(f"{IFACE}: missing from a table")
    rel = IFACE.replace(".", os.sep) + "$Stub$Proxy.smali"
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs if os.path.join(d, f).endswith(os.sep + rel)]
    if len(hits) != 1:
        sys.exit(f"{IFACE}$Stub$Proxy: {len(hits)} copies")
    lines = open(hits[0]).read().split("\n")
    if any("OneOS: servicemanager code" in l for l in lines):
        sys.exit("already patched")
    done, method = {}, None
    out = []
    for line in lines:
        m = HEADER.match(line)
        if m:
            method = m.groups()
        t = TRANSACT.search(line)
        if t:
            name, sig = method
            if name not in gm:
                sys.exit(f"{name}: no guest code")
            gc, gs = gm[name]
            if gs != sig or name not in hm or hm[name][1] != gs:
                sys.exit(f"{name}{sig}: not the same method on the phone ({hm.get(name)})")
            reg = t.group(1)
            # The code is loaded among the constants just before transact (javac/d8: code, then flags).
            k, seen = len(out) - 1, 0
            while k >= 0 and seen < 4:
                st = out[k].strip()
                if st == "" or st.startswith((".line", ".local", "#")):
                    k -= 1
                    continue
                if not re.match(r"^const/(?:4|16) v\d+, ", st):
                    break
                if st.startswith(f"const/4 {reg},") or st.startswith(f"const/16 {reg},"):
                    break
                seen += 1
                k -= 1
            if k < 0 or not re.match(rf"^\s*const/(?:4|16) {reg}, ", out[k]):
                sys.exit(f"{name}: no constant code for {reg} right before transact")
            cm = re.match(rf"^(\s*)const/(?:4|16) {reg}, (-?0x[0-9a-f]+)$", out[k])
            if not cm or int(cm.group(2), 16) != gc:
                sys.exit(f"{name}: code load '{out[k].strip()}' is not the guest's {gc}")
            hc = hm[name][0]
            out[k] = f"{cm.group(1)}const/16 {reg}, {hex(hc)}  # OneOS: servicemanager code {gc} -> {hc} (One UI 9)"
            done[name] = (gc, hc)
        out.append(line)
    missing = set(gm) - set(done)
    if missing:
        sys.exit(f"guest methods without a translated transact: {sorted(missing)}")
    with open(hits[0], "w") as f:
        f.write("\n".join(out))
    print(f"{IFACE}: " + ", ".join(f"{n} {a}->{b}" for n, (a, b) in sorted(done.items(), key=lambda x: x[1][0])),
          file=sys.stderr)
    print(os.path.relpath(hits[0], root).split(os.sep)[0])


if __name__ == "__main__":
    here = os.path.join(os.path.dirname(os.path.abspath(__file__)), "oneui51")
    if len(sys.argv) == 2:
        main(sys.argv[1], os.path.join(here, "guest_aidl.tab"), os.path.join(here, "host_aidl_S911BXXUAGZIF.tab"))
    elif len(sys.argv) == 4:
        main(*sys.argv[1:])
    else:
        sys.exit(__doc__)
