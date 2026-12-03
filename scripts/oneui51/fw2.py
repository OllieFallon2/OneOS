#!/usr/bin/env python3
"""Resumable, low-memory Samsung super.img tools (OneOS One UI 5.1 research).

The Mac workspace kills processes at the end of each call (~180 s), so every
long step checkpoints and can be re-run until it prints DONE.

  fw2.py unlz4  <ap.tar.md5> <member> <out> [seconds]   resumable LZ4 (independent blocks)
  fw2.py index  <sparse.img>                            writes <sparse.img>.idx (json)
  fw2.py lpdump <sparse.img>
  fw2.py part   <sparse.img> <partition> <out.img> [seconds]   resumable partition copy
Memory: ~2 x 4 MB buffers.
"""
import ctypes, json, os, struct, sys, tarfile, time

_lz4 = ctypes.CDLL("liblz4.so.1")
_lz4.LZ4_decompress_safe.restype = ctypes.c_int
MAXBLK = 4 << 20


def unlz4(tarpath, member, out, seconds=160):
    seconds = float(seconds)
    ck = out + ".ckpt"
    t0 = time.time()
    with tarfile.open(tarpath, "r:") as t:
        m = t.getmember(member)
    base, end = m.offset_data, m.offset_data + m.size
    src = open(tarpath, "rb")
    if os.path.exists(ck):
        st = json.load(open(ck))
    else:
        src.seek(base)
        h = src.read(15)
        assert struct.unpack("<I", h[:4])[0] == 0x184D2204
        flg = h[4]
        assert flg & 0x20, "dependent blocks: not resumable"
        hdr = 7 + (8 if flg & 8 else 0) + (4 if flg & 1 else 0)
        st = {"in": base + hdr, "out": 0, "blkchk": bool(flg & 0x10), "done": False}
        open(out, "wb").close()
    if st["done"]:
        print("DONE (already)"); return
    dst = open(out, "r+b")
    obuf = ctypes.create_string_buffer(MAXBLK)
    n = 0
    while True:
        src.seek(st["in"])
        bh = src.read(4)
        bs = struct.unpack("<I", bh)[0]
        if bs == 0:
            st["done"] = True; break
        raw = bs & 0x80000000; bs &= 0x7FFFFFFF
        data = src.read(bs)
        if raw:
            dst.seek(st["out"]); dst.write(data); w = bs
        else:
            w = _lz4.LZ4_decompress_safe(data, obuf, bs, MAXBLK)
            if w < 0:
                raise RuntimeError(f"lz4 error at {st['in']}")
            dst.seek(st["out"]); dst.write(obuf.raw[:w])
        st["in"] += 4 + bs + (4 if st["blkchk"] else 0)
        st["out"] += w
        n += 1
        if n % 64 == 0:
            dst.flush(); json.dump(st, open(ck, "w"))
            if time.time() - t0 > seconds:
                break
    dst.flush(); dst.close()
    json.dump(st, open(ck, "w"))
    print("DONE" if st["done"] else "PARTIAL", st["out"], f"{(st['in']-base)*100/(end-base):.1f}%")


def index(sp):
    """Map raw offsets to sparse-file offsets: list of [raw_off, len, kind, arg]."""
    f = open(sp, "rb")
    hdr = f.read(28)
    magic, maj, mnr, fhs, chs, bsz, nblk, nchk, _ = struct.unpack("<IHHHHIIII", hdr)
    assert magic == 0xED26FF3A, "not sparse"
    pos, raw, ents = fhs, 0, []
    for _ in range(nchk):
        f.seek(pos)
        ctype, _, csz, tot = struct.unpack("<HHII", f.read(12))
        n = csz * bsz
        if ctype == 0xCAC1:
            ents.append([raw, n, "raw", pos + chs])
        elif ctype == 0xCAC2:
            f.seek(pos + chs); ents.append([raw, n, "fill", f.read(4).hex()])
        elif ctype == 0xCAC3:
            ents.append([raw, n, "hole", 0])
        if ctype != 0xCAC4:
            raw += n
        pos += tot
    json.dump({"bsz": bsz, "size": nblk * bsz, "ents": ents}, open(sp + ".idx", "w"))
    print("index", len(ents), "chunks, raw size", nblk * bsz)


class Sparse:
    def __init__(self, sp):
        self.f = open(sp, "rb")
        ix = json.load(open(sp + ".idx"))
        self.ents = ix["ents"]; self.size = ix["size"]
        self.starts = [e[0] for e in self.ents]

    def pread(self, off, n):
        import bisect
        out = bytearray()
        while n > 0:
            i = bisect.bisect_right(self.starts, off) - 1
            r0, ln, kind, arg = self.ents[i]
            k = min(n, r0 + ln - off)
            if kind == "raw":
                self.f.seek(arg + off - r0); out += self.f.read(k)
            elif kind == "fill":
                out += (bytes.fromhex(arg) * (k // 4 + 1))[:k]
            else:
                out += bytes(k)
            off += k; n -= k
        return bytes(out)


def lp_read(sp):
    s = Sparse(sp)
    geo = s.pread(4096, 4096)
    assert struct.unpack("<I", geo[:4])[0] == 0x616C4467
    h = s.pread(4096 * 3, 256)
    assert struct.unpack("<I", h[:4])[0] == 0x414C5030
    hsz = struct.unpack("<I", h[8:12])[0]
    tsz = struct.unpack("<I", h[44:48])[0]
    desc = [struct.unpack("<III", h[80 + i * 12: 92 + i * 12]) for i in range(4)]
    tb = s.pread(4096 * 3 + hsz, tsz)
    def rows(k):
        o, n, es = desc[k]; return [tb[o + i * es: o + (i + 1) * es] for i in range(n)]
    exts = [struct.unpack("<QIQI", e[:24]) for e in rows(1)]
    groups = [e[:36].split(b"\0")[0].decode() for e in rows(2)]
    parts = {}
    for e in rows(0):
        nm = e[:36].split(b"\0")[0].decode()
        attrs, fe, ne, gi = struct.unpack("<IIII", e[36:52])
        parts[nm] = {"group": groups[gi], "extents": exts[fe:fe + ne]}
    return s, parts


def lpdump(sp):
    _, p = lp_read(sp)
    for nm, v in p.items():
        print(f"{nm:24s} {v['group']:24s} {sum(e[0] for e in v['extents'])*512:>14d}")


def part(sp, name, out, seconds=160):
    seconds = float(seconds); t0 = time.time()
    s, p = lp_read(sp)
    ext = p[name]["extents"]
    total = sum(e[0] for e in ext) * 512
    ck = out + ".ckpt"
    done = json.load(open(ck))["done"] if os.path.exists(ck) else 0
    if not os.path.exists(out):
        open(out, "wb").close()
    o = open(out, "r+b")
    pos = 0
    for sectors, typ, target, _ in ext:
        ln = sectors * 512
        if pos + ln <= done:
            pos += ln; continue
        cur = max(done - pos, 0)
        while cur < ln:
            k = min(4 << 20, ln - cur)
            d = s.pread(target * 512 + cur, k) if typ == 0 else bytes(k)
            o.seek(pos + cur); o.write(d); cur += k
            done = pos + cur
            if time.time() - t0 > seconds:
                o.close(); json.dump({"done": done}, open(ck, "w"))
                print("PARTIAL", done, total); return
        pos += ln
    o.truncate(total); o.close(); json.dump({"done": total}, open(ck, "w"))
    print("DONE", total)


if __name__ == "__main__":
    c, a = sys.argv[1], sys.argv[2:]
    {"unlz4": unlz4, "index": index, "lpdump": lpdump, "part": part}[c](*a)
