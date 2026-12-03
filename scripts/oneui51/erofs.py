#!/usr/bin/env python3
"""Minimal read-only EROFS reader (OneOS One UI 5.1 research).

Written from the on-disk format in the Linux kernel's fs/erofs (erofs_fs.h, zmap.c,
decompressor.c). LZ4 via the system liblz4 (ctypes). Reads files one at a time;
memory use is the size of the largest file extracted.

  erofs.py info  <img>
  erofs.py ls    <img> <dir>
  erofs.py find  <img> [dir]                 every path with size (type, size, path)
  erofs.py cat   <img> <path>                file to stdout
  erofs.py get   <img> <outdir> <path>...    files (or whole dirs) into outdir
"""
import ctypes, os, stat, struct, sys

_lz4 = ctypes.CDLL("liblz4.so.1")
_lz4.LZ4_decompress_safe_partial.restype = ctypes.c_int

FLAT_PLAIN, COMPRESSED_FULL, FLAT_INLINE, COMPRESSED_COMPACT, CHUNK_BASED = range(5)
PLAIN, HEAD1, NONHEAD, HEAD2 = range(4)
ADV_2B, ADV_BIG1, ADV_BIG2, ADV_INLINE, ADV_INTERLACED, ADV_FRAGMENT = 1, 2, 4, 8, 0x10, 0x20
D0_CBLKCNT = 1 << 11


class Inode:
    pass


class Erofs:
    def __init__(self, path):
        self.f = open(path, "rb")
        sb = self.pread(1024, 128)
        magic = struct.unpack_from("<I", sb, 0)[0]
        if magic != 0xE0F5E1E2:
            raise SystemExit("not EROFS")
        self.blkbits = sb[12]
        self.bs = 1 << self.blkbits
        self.root = struct.unpack_from("<H", sb, 14)[0]
        self.meta = struct.unpack_from("<I", sb, 40)[0]
        self.incompat = struct.unpack_from("<I", sb, 80)[0]
        self.zero_padding = bool(self.incompat & 1)
        self.packed_nid = struct.unpack_from("<Q", sb, 96)[0]
        self._packed = None

    def pread(self, off, n):
        self.f.seek(off)
        return self.f.read(n)

    # ---------- inodes ----------
    def inode(self, nid):
        i = Inode()
        i.nid = nid
        i.loc = self.meta * self.bs + nid * 32
        h = self.pread(i.loc, 64)
        fmt = struct.unpack_from("<H", h, 0)[0]
        i.ext = fmt & 1
        i.layout = (fmt >> 1) & 7
        xc = struct.unpack_from("<H", h, 2)[0]
        i.mode = struct.unpack_from("<H", h, 4)[0]
        if i.ext:
            i.isize = 64
            i.size = struct.unpack_from("<Q", h, 8)[0]
        else:
            i.isize = 32
            i.size = struct.unpack_from("<I", h, 8)[0]
        i.u = struct.unpack_from("<I", h, 16)[0]
        i.xsize = 0 if xc == 0 else 12 + (xc - 1) * 4
        return i

    # ---------- data ----------
    def read(self, ino):
        if ino.layout == FLAT_PLAIN:
            return self.pread(ino.u * self.bs, ino.size) if ino.size else b""
        if ino.layout == FLAT_INLINE:
            nblk = ino.size // self.bs
            head = self.pread(ino.u * self.bs, nblk * self.bs) if nblk else b""
            tail = self.pread(ino.loc + ino.isize + ino.xsize, ino.size - nblk * self.bs)
            return head + tail
        if ino.layout in (COMPRESSED_FULL, COMPRESSED_COMPACT):
            return self.read_z(ino)
        raise NotImplementedError(f"layout {ino.layout}")

    # ---------- compressed ----------
    def _lclusters(self, ino, ebase, adv, lbits, total):
        """Return per-lcluster (type, lo/clusterofs, pblk-or-delta) like the kernel."""
        out = []
        if ino.layout == COMPRESSED_FULL:
            pos = ((ino.loc + ino.isize + ino.xsize + 7) & ~7) + 16
            raw = self.pread(pos, total * 8)
            for k in range(total):
                adv_, cofs, u = struct.unpack_from("<HHI", raw, k * 8)
                t = adv_ & 3
                if t == NONHEAD:
                    out.append((t, cofs, u & 0xFFFF, u >> 16, pos + k * 8 + 8))
                else:
                    out.append((t, cofs, u, 0, pos + k * 8 + 8))
            return out
        # compact
        big = bool(adv & ADV_BIG1)
        c4i = (32 - ebase % 32) // 4
        if c4i == 8:
            c4i = 0
        c2b = ((total - c4i) // 16) * 16 if (adv & ADV_2B) and c4i < total else 0
        lobits = max(lbits, 12)
        for lcn in range(total):
            pos, l = ebase, lcn
            if l < c4i:
                ash = 2
            else:
                pos += c4i * 4; l -= c4i
                if l < c2b:
                    ash = 1
                else:
                    pos += c2b * 2; l -= c2b; ash = 2
            pos += l << ash
            vcnt = 2 if ash == 2 else 16
            psz = vcnt << ash
            base = pos - (pos % psz)
            pack = self.pread(base, psz)
            enc = (psz - 4) * 8 // vcnt
            i = (pos - base) >> ash

            def dec(j):
                bp = enc * j
                v = struct.unpack_from("<I", pack + b"\0\0\0\0", bp // 8)[0] >> (bp & 7)
                return (v >> lobits) & 3, v & ((1 << lobits) - 1)
            t, lo = dec(i)
            nextpack = base + psz
            if t == NONHEAD:
                if lo & D0_CBLKCNT:
                    out.append((t, 0, 1, 0, nextpack, lo & ~D0_CBLKCNT)); continue
                if i + 1 != vcnt:
                    out.append((t, 0, lo, 0, nextpack, None)); continue
                t2, lo2 = dec(i - 1)
                if t2 != NONHEAD:
                    lo2 = 0
                elif lo2 & D0_CBLKCNT:
                    lo2 = 1
                out.append((t, 0, lo2 + 1, 0, nextpack, None)); continue
            cofs = lo
            if not big:
                nblk, j = 1, i
                while j > 0:
                    j -= 1
                    tt, ll = dec(j)
                    if tt == NONHEAD:
                        j -= ll
                    if j >= 0:
                        nblk += 1
            else:
                nblk, j = 0, i
                while j > 0:
                    j -= 1
                    tt, ll = dec(j)
                    if tt == NONHEAD:
                        if ll & D0_CBLKCNT:
                            j -= 1; nblk += ll & ~D0_CBLKCNT; continue
                        j -= ll - 2; continue
                    nblk += 1
            pblk = struct.unpack_from("<I", pack, psz - 4)[0] + nblk
            out.append((t, cofs, pblk, 0, nextpack, None))
        return out

    def packed(self):
        if self._packed is None:
            self._packed = self.read(self.inode(self.packed_nid))
        return self._packed

    def read_z(self, ino):
        hpos = (ino.loc + ino.isize + ino.xsize + 7) & ~7
        h = self.pread(hpos, 8)
        if h[7] & 0x80:  # whole file is a fragment in the packed inode
            off = struct.unpack_from("<Q", h, 0)[0] & ((1 << 63) - 1)
            off = struct.unpack_from("<I", h, 0)[0]
            return self.packed()[off:off + ino.size]
        fragoff = struct.unpack_from("<I", h, 0)[0]
        idata = struct.unpack_from("<H", h, 2)[0]
        adv = struct.unpack_from("<H", h, 4)[0]
        alg = h[6]
        lbits = self.blkbits + (h[7] & 7)
        L = 1 << lbits
        total = (ino.size + L - 1) >> lbits
        ebase = hpos + 8
        lc = self._lclusters(ino, ebase, adv, lbits, total)
        # extents: (logical start, type, pblk, compressed blocks, inline pos)
        exts = []
        for k, e in enumerate(lc):
            t = e[0]
            if t == NONHEAD:
                continue
            start = k * L + e[1]
            if start >= ino.size and (adv & ADV_FRAGMENT):
                start = min(start, ino.size)
            nb = 1
            if (adv & (ADV_BIG1 | ADV_BIG2)) and k + 1 < len(lc) and lc[k + 1][0] == NONHEAD:
                nxt = lc[k + 1]
                if ino.layout == COMPRESSED_COMPACT:
                    if nxt[5] is not None:
                        nb = nxt[5]
                else:
                    d0 = nxt[2]
                    if d0 & D0_CBLKCNT:
                        nb = d0 & ~D0_CBLKCNT
            exts.append([start, t, e[2], nb, e[4]])
        exts.sort(key=lambda x: x[0])
        out = bytearray(ino.size)
        frag_start = None
        if adv & ADV_FRAGMENT:
            # tail fragment lives in the packed inode; it begins where the last extent ends
            pass
        for idx, (start, t, pblk, nb, nextpack) in enumerate(exts):
            end = exts[idx + 1][0] if idx + 1 < len(exts) else ino.size
            if start >= ino.size or end <= start:
                continue
            n = end - start
            is_tail = idx == len(exts) - 1
            if is_tail and (adv & ADV_INLINE) and idata:
                src = self.pread(nextpack, idata)
            else:
                src = self.pread(pblk * self.bs, nb * self.bs)
            if t == PLAIN:
                if adv & ADV_INTERLACED:
                    o = start % self.bs
                    right = min(n, len(src) - o)
                    data = src[o:o + right] + src[:n - right]
                else:
                    data = src[:n]
            else:
                margin = 0
                if self.zero_padding:
                    while margin < len(src) and src[margin] == 0:
                        margin += 1
                buf = ctypes.create_string_buffer(n)
                r = _lz4.LZ4_decompress_safe_partial(src[margin:], buf, len(src) - margin, n, n)
                if r < 0:
                    raise IOError(f"lz4 failed nid={ino.nid} ext@{start} r={r}")
                data = buf.raw[:r]
            out[start:start + len(data)] = data
        if adv & ADV_FRAGMENT:
            # bytes after the last real extent come from the packed inode
            last = exts[-1][0] if exts else 0
            covered = last if (exts and exts[-1][0] >= ino.size) else None
            tail_start = None
            # kernel: the fragment covers [ino.size - fragsize, size); the extent past EOF marks it
            for start, *_ in exts:
                pass
            fs = ino.size - (exts[-1][0] if exts and exts[-1][0] < ino.size else ino.size)
        return bytes(out)

    # ---------- directories ----------
    def readdir(self, ino):
        data = self.read(ino)
        ents = []
        for b0 in range(0, len(data), self.bs):
            blk = data[b0:b0 + self.bs]
            if len(blk) < 12:
                break
            n = struct.unpack_from("<H", blk, 8)[0] // 12
            raw = [struct.unpack_from("<QHBB", blk, k * 12) for k in range(n)]
            for k, (nid, noff, ft, _) in enumerate(raw):
                nend = raw[k + 1][1] if k + 1 < n else len(blk)
                name = blk[noff:nend].split(b"\0")[0].decode("utf-8", "replace")
                if name not in (".", ".."):
                    ents.append((name, nid, ft))
        return ents

    def lookup(self, path):
        ino = self.inode(self.root)
        for part in [p for p in path.split("/") if p]:
            if not stat.S_ISDIR(ino.mode):
                raise FileNotFoundError(path)
            for name, nid, _ in self.readdir(ino):
                if name == part:
                    ino = self.inode(nid); break
            else:
                raise FileNotFoundError(path)
        return ino

    def walk(self, path="/"):
        ino = self.lookup(path)
        stack = [(path.rstrip("/"), ino)]
        while stack:
            p, i = stack.pop()
            for name, nid, _ in sorted(self.readdir(i)):
                c = self.inode(nid)
                cp = f"{p}/{name}"
                yield cp, c
                if stat.S_ISDIR(c.mode):
                    stack.append((cp, c))


def kind(m):
    return "d" if stat.S_ISDIR(m) else "l" if stat.S_ISLNK(m) else "f" if stat.S_ISREG(m) else "o"


def main():
    c, img = sys.argv[1], sys.argv[2]
    e = Erofs(img)
    if c == "info":
        print(f"blksz={e.bs} root={e.root} meta={e.meta} incompat={e.incompat:#x} packed_nid={e.packed_nid}")
    elif c == "ls":
        for name, nid, ft in sorted(e.readdir(e.lookup(sys.argv[3]))):
            i = e.inode(nid)
            extra = " -> " + e.read(i).decode() if stat.S_ISLNK(i.mode) else ""
            print(kind(i.mode), i.size, name + extra)
    elif c == "find":
        for p, i in e.walk(sys.argv[3] if len(sys.argv) > 3 else "/"):
            extra = " -> " + e.read(i).decode(errors="replace") if stat.S_ISLNK(i.mode) else ""
            print(kind(i.mode), i.size, p + extra)
    elif c == "cat":
        sys.stdout.buffer.write(e.read(e.lookup(sys.argv[3])))
    elif c == "get":
        outdir = sys.argv[3]
        for path in sys.argv[4:]:
            ino = e.lookup(path)
            items = [(path, ino)] if not stat.S_ISDIR(ino.mode) else list(e.walk(path))
            for p, i in items:
                dst = os.path.join(outdir, p.lstrip("/"))
                if stat.S_ISDIR(i.mode):
                    os.makedirs(dst, exist_ok=True); continue
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                if stat.S_ISLNK(i.mode):
                    open(dst + ".symlink", "w").write(e.read(i).decode(errors="replace"))
                elif stat.S_ISREG(i.mode):
                    open(dst, "wb").write(e.read(i))


if __name__ == "__main__":
    main()
