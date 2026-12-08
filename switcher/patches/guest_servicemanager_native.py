"""Android 13 guest (oneos-oneui51 fork): the guest's native libbinder speaks One UI 9's servicemanager numbering.

The native twin of guest_servicemanager_codes.py. Every native guest process (surfaceflinger, audioserver,
wificond, gvld, the guest's own system_server half in C++, ...) reaches servicemanager through
android::os::BpServiceManager in /system/lib64/libbinder.so and /system/lib/libbinder.so. Each Bp method
passes its transaction code to IBinder::transact as an immediate right before the indirect call:
  - aarch64: `movz w1, #N` within the 6 instructions before `blr xM`;
  - arm (Thumb-2): `movs r1, #N` within the 6 instructions before `blx rM`.
Each becomes One UI 9's code for the same method (oneui51/*.tab, the tables guest_servicemanager_codes.py
reads), or for the method ALIAS names. Fails closed: every Bp method of the guest table must have exactly one such site, holding the guest
table's code, and the method must have the same signature on the phone; otherwise nothing is written.

Usage: guest_servicemanager_native.py <in libbinder.so> <out.so> [<guest table> <host table>]
Writes <out.so> and prints "changed", or prints "unchanged" for an already translated library.
No dependencies: ELF32/ELF64 symbol tables and the two encodings are read here.
"""
import os
import re
import struct
import sys

IFACE = "android.os.IServiceManager"
MANGLED = "_ZN7android2os16BpServiceManager"
# Guest methods sent as another phone method of the same signature. checkService -> getService (2026-12-08):
# Android 13's native ServiceManagerShim::getService waits for a service with checkService only, which never
# starts a lazy service; One UI 5.1's HALs ran from boot, One UI 9's vendor starts some only on demand
# (media.converter, media.mpp, frcmc, snap, hostapd, ...). Gallery's pause froze in mediaserver's
# getCurrentFrame: libimageconverter waited 5 s at a time for ISehColorConverterStore, which never came.
# One UI 9's getService is checkService that also asks init to start a declared lazy service (it never
# blocks), as Android 14+'s own getService does.
ALIAS = {"checkService": "getService"}


def die(msg):
    sys.exit(f"guest_servicemanager_native: {msg}")


def load(path):
    t = {}
    for line in open(path):
        if line.startswith("#"):
            continue
        f = line.split()
        if len(f) >= 4:
            t.setdefault(f[0], {})[f[1]] = (int(f[2]), f[3])
    return t


class Elf:
    def __init__(self, buf):
        if buf[:4] != b"\x7fELF" or buf[5] != 1:
            die("not a little-endian ELF")
        self.b, self.is64 = buf, buf[4] == 2
        b = buf
        if self.is64:
            self.machine = struct.unpack_from("<H", b, 0x12)[0]
            phoff, shoff = struct.unpack_from("<QQ", b, 0x20)
            phentsize, phnum, shentsize, shnum = struct.unpack_from("<HHHH", b, 0x36)
        else:
            self.machine = struct.unpack_from("<H", b, 0x12)[0]
            phoff, shoff = struct.unpack_from("<II", b, 0x1C)
            phentsize, phnum, shentsize, shnum = struct.unpack_from("<HHHH", b, 0x2A)
        if self.machine not in (183, 40):
            die(f"machine {self.machine}: neither aarch64 nor arm")
        self.loads = []
        for i in range(phnum):
            o = phoff + i * phentsize
            if self.is64:
                t, _, off, va, _, filesz = struct.unpack_from("<IIQQQQ", b, o)
            else:
                t, off, va, _, filesz = struct.unpack_from("<IIIII", b, o)
            if t == 1:
                self.loads.append((va, off, filesz))
        secs = []
        for i in range(shnum):
            o = shoff + i * shentsize
            if self.is64:
                _, typ, _, _, off, size, link, _, _, ent = struct.unpack_from("<IIQQQQIIQQ", b, o)
            else:
                _, typ, _, _, off, size, link, _, _, ent = struct.unpack_from("<IIIIIIIIII", b, o)
            secs.append((typ, off, size, link, ent))
        self.funcs = {}
        for typ, off, size, link, ent in secs:
            if typ != 11:  # SHT_DYNSYM
                continue
            stroff = secs[link][1]
            for j in range(size // ent):
                if self.is64:
                    nm, info, _, shndx, val, sz = struct.unpack_from("<IBBHQQ", b, off + j * ent)
                else:
                    nm, val, sz, info, _, shndx = struct.unpack_from("<IIIBBH", b, off + j * ent)
                if not (shndx and sz and (info & 0xF) == 2):
                    continue
                e = b.index(b"\0", stroff + nm)
                self.funcs.setdefault(bytes(b[stroff + nm:e]).decode(), []).append((val, sz))

    def off(self, va):
        for v, o, n in self.loads:
            if v <= va < v + n:
                return va - v + o
        die(f"address {va:#x} is in no segment")


def sites_a64(elf, va, size):
    """[(file offset, imm)] of `movz w1, #imm` within the 6 instructions before a `blr`, with no instruction
    in between whose low five bits (Rd/Rt) name register 1 (fail closed: such a site is not counted)."""
    o = elf.off(va)
    ws = [struct.unpack_from("<I", elf.b, o + 4 * i)[0] for i in range(size // 4)]
    out = set()
    for i, w in enumerate(ws):
        if (w & 0xFFFFFC1F) != 0xD63F0000:  # blr xN
            continue
        for k in range(i - 1, max(-1, i - 7), -1):
            x = ws[k]
            if (x & 0xFFE0001F) == 0x52800001:  # movz w1, #imm16
                out.add((o + 4 * k, (x >> 5) & 0xFFFF))
                break
            if (x & 0x1F) == 1:
                break
    return sorted(out)


def t32_writes_r1(h):
    """A 16-bit Thumb instruction that may write r1 (conservative: may also name r1 as a source)."""
    if (h & 0xF800) in (0x2000, 0x3000, 0x3800, 0x4800, 0x9800, 0xA000, 0xA800):  # movs/adds/subs/ldr lit/ldr sp/adr/add sp: Rd in 8-10
        return ((h >> 8) & 7) == 1
    if (h & 0xE000) == 0x0000 or (h & 0xFC00) == 0x4000 or (h & 0xF000) in (0x5000, 0x6000, 0x7000, 0x8000):
        return (h & 7) == 1  # shifts, add/sub reg/imm3, ALU ops, loads (Rd/Rt in 0-2)
    if (h & 0xFF00) in (0x4400, 0x4600):  # add/mov high registers: Rd = D:Rd
        return ((h >> 4) & 8 | h & 7) == 1
    if (h & 0xFE00) == 0xBC00:  # pop
        return bool(h & 2)
    return False


def sites_t32(elf, va, size):
    """[(file offset, imm)] of `movs r1, #imm8` within 6 instructions before a `blx rN` (Thumb-2), with only
    16-bit instructions that leave r1 alone in between."""
    va &= ~1
    o = elf.off(va)
    hw = [struct.unpack_from("<H", elf.b, o + 2 * i)[0] for i in range(size // 2)]
    insns, i = [], 0  # linear decode: (halfword index, length in halfwords)
    while i < len(hw):
        n = 2 if (hw[i] >> 11) in (0b11101, 0b11110, 0b11111) else 1
        insns.append((i, n))
        i += n
    out = set()
    for j, (i, n) in enumerate(insns):
        if n != 1 or (hw[i] & 0xFF87) != 0x4780:  # blx rM
            continue
        for k in range(j - 1, max(-1, j - 7), -1):
            ki, kn = insns[k]
            h = hw[ki]
            if kn == 1 and (h & 0xFF00) == 0x2100:  # movs r1, #imm8
                out.add((o + 2 * ki, h & 0xFF))
                break
            if kn != 1 or t32_writes_r1(h):
                break
    return sorted(out)


def main(src, dst, gpath, hpath):
    g, h = load(gpath)[IFACE], load(hpath)[IFACE]
    buf = bytearray(open(src, "rb").read())
    elf = Elf(buf)
    a64 = elf.machine == 183
    seen, edits, already = {}, [], 0
    for sym, defs in elf.funcs.items():
        m = re.match(rf"^{MANGLED}(\d+)(\w+)", sym)
        if not m:
            continue
        n = int(m.group(1))
        meth = m.group(2)[:n]
        if meth in ("BpServiceManager",) or m.group(2)[n:n + 1] != "E":
            continue
        if len(defs) != 1 or meth in seen:
            die(f"{meth}: {len(defs)} definitions or overloaded")
        if meth not in g:
            die(f"{meth}: a Bp method the guest table does not have")
        gc, gs = g[meth]
        hm = ALIAS.get(meth, meth)
        if hm not in h or h[hm][1] != gs:
            die(f"{meth}: not the same method on the phone as {hm} ({h.get(hm)})")
        hc = h[hm][0]
        s = (sites_a64 if a64 else sites_t32)(elf, *defs[0])
        if len(s) != 1:
            die(f"{meth}: {len(s)} transact code sites {[(hex(o), c) for o, c in s]}")
        o, code = s[0]
        if code == hc and gc != hc:
            already += 1
        elif code != gc:
            die(f"{meth}: transact code {code}, the guest table says {gc}")
        seen[meth] = (o, gc, hc)
    missing = set(g) - set(seen)
    if missing:
        die(f"no Bp method found for {sorted(missing)} (stripped or another library)")
    if already:
        if already != sum(1 for _, gc, hc in seen.values() if gc != hc):
            die("partly translated already")
        print("unchanged")
        return
    for meth, (o, gc, hc) in seen.items():
        if a64:
            w = struct.unpack_from("<I", buf, o)[0]
            struct.pack_into("<I", buf, o, (w & ~(0xFFFF << 5)) | (hc << 5))
        else:
            if hc > 0xFF:
                die(f"{meth}: code {hc} does not fit movs r1, #imm8")
            struct.pack_into("<H", buf, o, 0x2100 | hc)
        edits.append(f"{meth} {gc}->{hc}")
    tmp = dst + ".tmp"
    with open(tmp, "wb") as f:
        f.write(buf)
    os.replace(tmp, dst)
    print(f"{'arm64' if a64 else 'arm'} BpServiceManager: " + ", ".join(sorted(edits, key=lambda e: int(e.split()[1].split('-')[0]))),
          file=sys.stderr)
    print("changed")


if __name__ == "__main__":
    here = os.path.join(os.path.dirname(os.path.abspath(__file__)), "oneui51")
    if len(sys.argv) == 3:
        main(sys.argv[1], sys.argv[2], os.path.join(here, "guest_aidl.tab"), os.path.join(here, "host_aidl_S911BXXUAGZIF.tab"))
    elif len(sys.argv) == 5:
        main(*sys.argv[1:])
    else:
        sys.exit(__doc__)
