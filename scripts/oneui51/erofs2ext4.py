#!/usr/bin/env python3
"""Build a OneOS guest image (raw ext4, MysticGSI layout) from a Samsung firmware's EROFS partitions.

OneOS mounts the guest image read-only as ext4 (guest_prepare.sh: losetup -r, mount -t ext4) and
expects MysticGSI's merged layout: the system image's root, with system_ext and product copied to
/system/system_ext and /system/product and /system_ext, /product as symlinks to them; vendor and
odm are not merged (One UI's are bound in). Ownership, modes, mtimes and the stock xattrs
(security.selinux, security.capability) are carried over from the EROFS inodes.

Every step is resumable and bounded (the Mac workspace stops a call after ~180 s):
  erofs2ext4.py plan     <work> <system.img> <system_ext.img> <product.img>
  erofs2ext4.py mkfs     <work>
  erofs2ext4.py fill     <work> [seconds]       debugfs batches, checkpointed
  erofs2ext4.py meta     <work> [seconds]       owner/mode/time/xattrs, checkpointed
  erofs2ext4.py gzip     <work> [seconds]       single-member gzip, deflate full-flush checkpoints
Memory: one file's extent at a time (files are streamed to a local staging file).
"""
import json, os, stat, struct, subprocess, sys, time, zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import erofs as E  # the read-only EROFS reader written for this research

PREFIX = {1: "user.", 2: "system.posix_acl_access", 3: "system.posix_acl_default", 4: "trusted.", 6: "security."}
STAGE = os.path.join(os.environ.get("HOME", "/tmp"), "e2e-stage")  # VM-local disk, not the Mac volume
BATCH_BYTES = 400 << 20


class Img(E.Erofs):
    def __init__(self, path):
        super().__init__(path)
        sb = self.pread(1024, 128)
        self.xattr_blk = struct.unpack_from("<I", sb, 44)[0]
        self.build_time = struct.unpack_from("<Q", sb, 24)[0]

    def inode_meta(self, ino):
        h = self.pread(ino.loc, 64)
        if ino.ext:
            uid, gid = struct.unpack_from("<II", h, 24)
            mtime = struct.unpack_from("<Q", h, 32)[0]
            nlink = struct.unpack_from("<I", h, 44)[0]
        else:
            uid, gid = struct.unpack_from("<HH", h, 24)
            mtime = self.build_time
            nlink = struct.unpack_from("<H", h, 6)[0]
        return uid, gid, mtime, nlink

    def xattrs(self, ino):
        out = {}
        if not ino.xsize:
            return out
        raw = self.pread(ino.loc + ino.isize, ino.xsize)
        shared = raw[4]
        ids = struct.unpack_from("<%dI" % shared, raw, 12) if shared else ()
        def entry(buf, p):
            nlen, idx, vsz = struct.unpack_from("<BBH", buf, p)
            name = PREFIX.get(idx, "idx%d." % idx) + buf[p + 4:p + 4 + nlen].decode()
            return name, buf[p + 4 + nlen:p + 4 + nlen + vsz], (4 + nlen + vsz + 3) & ~3
        for sid in ids:
            buf = self.pread(self.xattr_blk * self.bs + sid * 4, 4 + 255 + 4096)
            n, v, _ = entry(buf, 0)
            out[n] = v
        p = 12 + 4 * shared
        while p + 4 <= len(raw):
            if raw[p] == 0 and raw[p + 1] == 0:
                break
            n, v, step = entry(raw, p)
            out[n] = v
            p += step
        return out

    def extract_to(self, ino, path):
        """Stream a regular file to path without holding it whole (layouts as in erofs.py)."""
        with open(path, "wb") as o:
            if ino.layout in (E.FLAT_PLAIN, E.FLAT_INLINE):
                nblk = ino.size // self.bs if ino.layout == E.FLAT_INLINE else (ino.size + self.bs - 1) // self.bs
                done = 0
                full = min(ino.size, nblk * self.bs)
                while done < full:
                    k = min(4 << 20, full - done)
                    o.write(self.pread(ino.u * self.bs + done, k)); done += k
                if ino.layout == E.FLAT_INLINE and ino.size > full:
                    o.write(self.pread(ino.loc + ino.isize + ino.xsize, ino.size - full))
            else:
                o.write(self.read(ino))  # compressed: erofs.py decompresses per extent
            o.truncate(ino.size)


def walk(img, graft, skip):
    """Yield (path, ino) for every entry under the image root, prefixed with graft."""
    root = img.inode(img.root)
    yield graft or "/", root
    stack = [(graft, root)]
    while stack:
        p, d = stack.pop()
        for name, nid, _ in sorted(img.readdir(d)):
            cp = f"{p}/{name}"
            if cp in skip:
                continue
            c = img.inode(nid)
            yield cp, c
            if stat.S_ISDIR(c.mode):
                stack.append((cp, c))


def plan(work, system, system_ext, product):
    os.makedirs(work, exist_ok=True)
    imgs = {"system": system, "system_ext": system_ext, "product": product}
    ents, total, files = [], 0, 0
    skip_sys = {"/system/system_ext", "/system/product", "/system_ext", "/product"}
    for key, graft, skip in (("system", "", skip_sys), ("system_ext", "/system/system_ext", set()), ("product", "/system/product", set())):
        img = Img(imgs[key])
        for path, ino in walk(img, graft, skip):
            uid, gid, mtime, nlink = img.inode_meta(ino)
            m = ino.mode
            x = {k: v.hex() for k, v in img.xattrs(ino).items()}
            e = {"p": path, "src": key, "nid": ino.nid, "mode": m, "uid": uid, "gid": gid, "mtime": mtime, "x": x}
            if stat.S_ISDIR(m):
                e["t"] = "d"
            elif stat.S_ISREG(m):
                e["t"] = "f"; e["size"] = ino.size; total += (ino.size + 4095) // 4096 * 4096; files += 1
            elif stat.S_ISLNK(m):
                e["t"] = "l"; e["target"] = img.read(ino).decode()
            else:
                raise SystemExit(f"unsupported file type {oct(m)} at {path}")
            ents.append(e)
    # MysticGSI's root symlinks for the merged partitions (system_file label, as /system's own links).
    sysroot = next(e for e in ents if e["p"] == "/system")
    for part in ("system_ext", "product"):
        ents.append({"p": f"/{part}", "t": "l", "target": f"/system/{part}", "src": "gsi", "nid": 0,
                     "mode": 0o120777, "uid": 0, "gid": 0, "mtime": sysroot["mtime"],
                     "x": {"security.selinux": sysroot["x"].get("security.selinux", "")}})
    for e in ents:
        for c in "\n\"\\":
            assert c not in e["p"] and c not in e.get("target", ""), e["p"]
    dirs = sum(1 for e in ents if e["t"] == "d")
    size = int(total * 1.06) + dirs * 4096 + (256 << 20)
    size = (size + (1 << 20) - 1) // (1 << 20) * (1 << 20)
    st = {"entries": len(ents), "files": files, "dirs": dirs, "data_bytes": total, "image_bytes": size,
          "inodes": int(len(ents) * 1.25) + 1024, "imgs": imgs}
    with open(os.path.join(work, "plan.jsonl"), "w") as f:
        for e in ents:
            f.write(json.dumps(e) + "\n")
    json.dump(st, open(os.path.join(work, "plan.json"), "w"), indent=1)
    print(json.dumps(st))


def load(work):
    st = json.load(open(os.path.join(work, "plan.json")))
    ents = [json.loads(l) for l in open(os.path.join(work, "plan.jsonl"))]
    return st, ents


def debugfs(raw, cmds, tag, ok_missing=False):
    cf = os.path.join(STAGE, f"cmds-{tag}.txt")
    open(cf, "w").write("\n".join(cmds) + "\n")
    r = subprocess.run(["debugfs", "-w", "-f", cf, raw], capture_output=True, text=True)
    bad = [l for l in r.stderr.splitlines() if l.strip() and not l.startswith("debugfs ")
           and not (ok_missing and l.startswith("rm: File not found by ext2_lookup"))]
    if r.returncode != 0 or bad:
        raise SystemExit(f"debugfs {tag}: rc={r.returncode}\n" + "\n".join(bad[:20]))


def q(s):
    return f'"{s}"' if (" " in s or "'" in s) else s


def mkfs(work):
    st, _ = load(work)
    raw = os.path.join(work, "system.raw")
    if os.path.exists(raw):
        raise SystemExit("system.raw exists; move it aside first")
    subprocess.run(["mke2fs", "-q", "-t", "ext4", "-b", "4096", "-I", "256", "-N", str(st["inodes"]),
                    "-O", "^has_journal", "-m", "0", "-L", "/", "-U", "4f6e654f-5300-4f6e-6555-49352e310000",
                    "-E", "root_owner=0:0,hash_seed=4f6e654f-5300-4f6e-6555-49352e310001",
                    "-F", raw, str(st["image_bytes"] // 4096)], check=True)
    open(os.path.join(work, "fill.ckpt"), "w").write("0")
    print("mkfs", raw, st["image_bytes"])


def fill(work, seconds=100):
    """Writes files in debugfs batches. A batch killed mid-run (the call's time limit) is marked
    in-flight in the checkpoint; the next run removes every file of that batch first, so a
    half-written file can never stay in the image."""
    seconds = float(seconds); t0 = time.time()
    st, ents = load(work)
    raw = os.path.join(work, "system.raw")
    ck = os.path.join(work, "fill.ckpt")
    txt = open(ck).read().strip()
    s = json.loads(txt) if txt.startswith("{") else {"i": int(txt), "inflight": None}
    os.makedirs(STAGE, exist_ok=True)
    imgs = {k: Img(v) for k, v in st["imgs"].items()}
    def save():
        open(ck, "w").write(json.dumps(s))
    if s["i"] == 0:  # every directory and symlink first, parents before children
        cmds = ["cd /"]  # relative names: debugfs splits the parent off at the last slash
        for e in ents:
            if e["t"] == "d" and e["p"] != "/":
                cmds.append(f"mkdir {q(e['p'][1:])}")
        for e in ents:
            if e["t"] == "l":
                cmds.append(f"symlink {q(e['p'][1:])} {q(e['target'])}")
        debugfs(raw, cmds, "tree")
        s = {"i": 1, "inflight": None}; save()
    files = [k for k, e in enumerate(ents) if e["t"] == "f"]
    while s["i"] - 1 < len(files) and time.time() - t0 < seconds / 2:
        start = s["i"] - 1
        redo = s["inflight"]
        end = redo if redo else start
        if not redo:
            nbytes = 0
            while end < len(files) and (end == start or nbytes < BATCH_BYTES):
                nbytes += ents[files[end]]["size"]; end += 1
        cmds, cwd, staged = [], None, []
        if redo:  # clear whatever the killed run left of this batch
            for j in range(start, end):
                e = ents[files[j]]; d, name = e["p"].rsplit("/", 1)
                if d != cwd:
                    cmds.append(f"cd {q(d or '/')}"); cwd = d
                cmds.append(f"rm {q(name)}")
            cwd = None
        for j in range(start, end):
            e = ents[files[j]]
            src = os.path.join(STAGE, f"f{j}")
            imgs[e["src"]].extract_to(imgs[e["src"]].inode(e["nid"]), src)
            staged.append(src)
            d, name = e["p"].rsplit("/", 1)
            if d != cwd:
                cmds.append(f"cd {q(d or '/')}"); cwd = d
            cmds.append(f"write {src} {q(name)}")
        s["inflight"] = end; save()
        debugfs(raw, cmds, f"files{start + 1}", ok_missing=bool(redo))
        for f in staged:
            os.remove(f)
        s = {"i": end + 1, "inflight": None}; save()
    left = len(files) - (s["i"] - 1)
    print("DONE" if left == 0 else "PARTIAL", f"{s['i'] - 1}/{len(files)} files")


def meta(work, seconds=150):
    seconds = float(seconds); t0 = time.time()
    st, ents = load(work)
    raw = os.path.join(work, "system.raw")
    ck = os.path.join(work, "meta.ckpt")
    i = int(open(ck).read()) if os.path.exists(ck) else 0
    os.makedirs(STAGE, exist_ok=True)
    vals = {}
    while i < len(ents) and time.time() - t0 < seconds:
        cmds = []
        for e in ents[i:i + 4000]:
            p = q(e["p"])
            cmds += [f"sif {p} mode 0{e['mode']:o}", f"sif {p} uid {e['uid']}", f"sif {p} gid {e['gid']}",
                     f"sif {p} mtime @{e['mtime']}"]
            for name, hexv in sorted(e["x"].items()):
                if not hexv:
                    continue
                vf = vals.get(hexv)
                if vf is None:
                    vf = os.path.join(STAGE, f"x{len(vals)}")
                    open(vf, "wb").write(bytes.fromhex(hexv)); vals[hexv] = vf
                cmds.append(f"ea_set -f {vf} {p} {name}")
        debugfs(raw, cmds, f"meta{i}")
        i = min(i + 4000, len(ents))
        open(ck, "w").write(str(i))
    print("DONE" if i >= len(ents) else "PARTIAL", f"{i}/{len(ents)} entries")


def gz(work, seconds=150):
    """Single-member gzip, resumable: each run deflates whole 64 MB pieces and ends with a full flush,
    so a fresh raw deflater can carry on from the next piece; CRC32 and size are checkpointed."""
    seconds = float(seconds); t0 = time.time()
    raw = os.path.join(work, "system.raw"); out = os.path.join(work, "system.img.gz")
    ck = os.path.join(work, "gzip.ckpt")
    size = os.path.getsize(raw)
    if os.path.exists(ck):
        s = json.load(open(ck))
    else:
        with open(out, "wb") as o:
            o.write(b"\x1f\x8b\x08\x00\x00\x00\x00\x00\x00\x03")  # no name, mtime 0, OS unix
        s = {"in": 0, "out": 10, "crc": 0, "done": False}
    if s["done"]:
        print("DONE (already)"); return
    PIECE = 64 << 20
    with open(raw, "rb") as f, open(out, "r+b") as o:
        o.seek(s["out"]); o.truncate(s["out"])
        f.seek(s["in"])
        while s["in"] < size and time.time() - t0 < seconds:
            d = f.read(min(PIECE, size - s["in"]))
            c = zlib.compressobj(6, zlib.DEFLATED, -15, 9)
            last = s["in"] + len(d) >= size
            data = c.compress(d) + c.flush(zlib.Z_FINISH if last else zlib.Z_FULL_FLUSH)
            o.write(data)
            s["crc"] = zlib.crc32(d, s["crc"]); s["in"] += len(d); s["out"] += len(data)
            if last:
                o.write(struct.pack("<II", s["crc"] & 0xFFFFFFFF, size & 0xFFFFFFFF))
                s["out"] += 8; s["done"] = True
            o.flush(); os.fsync(o.fileno())
            json.dump(s, open(ck, "w"))
    print("DONE" if s["done"] else "PARTIAL", f"{s['in'] * 100 / size:.1f}%", s["out"])


if __name__ == "__main__":
    c, a = sys.argv[1], sys.argv[2:]
    {"plan": plan, "mkfs": mkfs, "fill": fill, "meta": meta, "gzip": gz}[c](*a)
