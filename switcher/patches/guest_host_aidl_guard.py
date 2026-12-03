"""Android 13 guest (oneos-oneui51 fork): no binder call to a One UI daemon unless it means the same there.

The guest shares One UI's binder services, and binder dispatches by transaction code. An Android 13
proxy sends Android 13's codes; where One UI 9 numbered an interface differently, a call lands on another
method (IKeystoreMaintenance.getState would run clearNamespace, IApexService.getActivePackage would run
stagePackages, IKeystoreAuthorization.onLockScreenEvent would run onDeviceUnlocked).

For each interface named here, every method of the guest's Stub$Proxy (framework.jar, on the boot class
path, so every guest process uses it) that calls transact() is classified against the phone's table:
  - same name, same code and same signature as on One UI 9: left alone;
  - anything else (renumbered, different signature, missing on the phone, or the phone's table has no
    entry for the interface at all): throws RemoteException("OneOS: ...") before any parcel is written.
Fails closed: a proxy method calling transact() that the guest's own Stub has no code for stops the build.

Tables: "interface method code signature" lines (aidl_codes.py on the guest's and on the phone's
framework.jar). Interfaces whose Stub$Proxy is not in this jar are reported and skipped.

Usage: guest_host_aidl_guard.py <smali root> [<guest table> <host table> <interface> ...]
With only the smali root (scripts/patch-built-jar.sh), the One UI 5.1 on S911BXXUAGZIF tables in
oneui51/ are used: guest_aidl.tab, host_aidl_S911BXXUAGZIF.tab and host_interfaces.txt (the interfaces
whose server is a One UI daemon the guest shares: apexd, keystore2, credstore, gatekeeperd, gsid,
dumpstate, incidentd, suspend_service, cameraserver). The phone must run S911BXXUAGZIF: guest_prepare
checks ro.build.version.incremental before binding the jar.
Prints the smali_* directories it changed.
"""
import os
import re
import sys

TRANSACT = re.compile(r"->transact\(ILandroid/os/Parcel;Landroid/os/Parcel;I\)Z")
# apktool writes hidden-API flags (whitelist, blacklist, greylist-max-o, ...) among the modifiers.
HEADER = re.compile(r"^\.method (?:[\w-]+ )*?([\w$<>]+)(\([^)]*\)\S+)$")


def load(path):
    t = {}
    for line in open(path):
        if line.startswith("#"):
            continue
        f = line.split()
        if len(f) >= 4 and not f[1].startswith("#"):
            t.setdefault(f[0], {})[f[1]] = (int(f[2]), f[3])
    return t


def first_instruction(lines, i, end):
    j = i + 1
    while j < end:
        s = lines[j].strip()
        if s.startswith(".annotation"):
            j = next(k for k in range(j, end) if lines[k].strip() == ".end annotation") + 1
            continue
        if s == "" or s.startswith((".locals", ".registers", ".param", ".end param", ".line", ".prologue", "#")):
            j += 1
            continue
        return j
    sys.exit(f"{lines[i]}: no instruction")


def main(root, guest_t, host_t, ifaces):
    guest, host = load(guest_t), load(host_t)
    changed = set()
    for iface in ifaces:
        rel = iface.replace(".", os.sep) + "$Stub$Proxy.smali"
        hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
                if os.path.join(d, f).endswith(os.sep + rel)]
        if not hits:
            print(f"{iface}: no Stub$Proxy in this jar, skipped", file=sys.stderr)
            continue
        if len(hits) != 1:
            sys.exit(f"{iface}: {len(hits)} Stub$Proxy classes")
        path = hits[0]
        g, h = guest.get(iface, {}), host.get(iface, {})
        if not g:
            sys.exit(f"{iface}: the guest table has no codes for it; not patched")
        lines = open(path).read().split("\n")
        if any("OneOS: binder guard" in l for l in lines):
            sys.exit(f"{iface}: already patched")
        kept, blocked = [], []
        i = 0
        while i < len(lines):
            m = HEADER.match(lines[i])
            if not m:
                i += 1
                continue
            name, sig = m.groups()
            end = lines.index(".end method", i)
            if not any(TRANSACT.search(l) for l in lines[i:end]):
                i = end + 1
                continue
            if name not in g:
                sys.exit(f"{iface}.{name}{sig}: calls transact but the guest's Stub has no code for it")
            gc, gs = g[name]
            if gs != sig:
                sys.exit(f"{iface}.{name}: proxy signature {sig} differs from the guest table's {gs}")
            if h.get(name) == (gc, gs):
                kept.append(name)
                i = end + 1
                continue
            why = ("not on this phone" if name not in h else
                   f"code {gc} here, {h[name][0]} on the phone" if h[name][1] == gs else "another signature on the phone")
            # .locals at least 2 for the exception and its message (parameters are p-registers: unaffected).
            for k in range(i + 1, end):
                lm = re.match(r"^(\s*)\.locals (\d+)$", lines[k])
                if lm:
                    if int(lm.group(2)) < 2:
                        lines[k] = f"{lm.group(1)}.locals 2"
                    break
            else:
                sys.exit(f"{iface}.{name}: no .locals")
            j = first_instruction(lines, i, end)
            lines[j:j] = [
                f"    # OneOS: binder guard: {iface}.{name} ({why}); never sent to One UI's daemon.",
                "    new-instance v0, Landroid/os/RemoteException;",
                "",
                f'    const-string v1, "OneOS: {iface}.{name} blocked ({why})"',
                "",
                "    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V",
                "",
                "    throw v0",
                "",
            ]
            blocked.append(f"{name} ({why})")
            i = lines.index(".end method", i) + 1
        if blocked:
            with open(path, "w") as f:
                f.write("\n".join(lines))
            changed.add(os.path.relpath(path, root).split(os.sep)[0])
        print(f"{iface}: {len(kept)} kept, {len(blocked)} blocked" + (": " + "; ".join(blocked) if blocked else ""),
              file=sys.stderr)
    for d in sorted(changed):
        print(d)


if __name__ == "__main__":
    if len(sys.argv) == 2:
        here = os.path.join(os.path.dirname(os.path.abspath(__file__)), "oneui51")
        ifaces = [l.strip() for l in open(os.path.join(here, "host_interfaces.txt")) if l.strip()]
        main(sys.argv[1], os.path.join(here, "guest_aidl.tab"),
             os.path.join(here, "host_aidl_S911BXXUAGZIF.tab"), ifaces)
    elif len(sys.argv) >= 5:
        main(sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:])
    else:
        sys.exit(__doc__)
