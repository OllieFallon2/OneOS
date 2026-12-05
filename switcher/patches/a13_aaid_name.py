#!/usr/bin/env python3
"""oneos-oneui51 round 29: rename the Android 13 guest's key attestation id provider in services_patched.jar.

One UI 9's keystore2 (shared with the guest) gets the provider by the name "sec_key_att_app_id_provider" and keeps
the first live binder it gets for good (keystore_attestation_id.cpp drops it only on a failed transaction).
Android 13's SystemServer registers its own under that name, with the old interface
android.security.keymaster.IKeyAttestationApplicationIdProvider: keystore2's calls got a SecurityException
("Binder invocation to an incorrect interface"), never let go of it, and every key attestation in the guest failed.
OneOSAaid (OneOSEdmStub.dex) answers the name with Android 14's interface; the guest's own registration goes to
"sec_key_att_app_id_oneosa13" instead, unused.

A same-length string in place, so no offset in the dex moves; it sorts where the old one did (between "secW" and
"sec_location" in the S911BXXS3AWIF services.jar), and the dex checksum and signature are recomputed.

    a13_aaid_name.py <in services_patched.jar> <out jar>
"""
import hashlib, struct, sys, zipfile, zlib

OLD = b'sec_key_att_app_id_provider'
NEW = b'sec_key_att_app_id_oneosa13'
assert len(OLD) == len(NEW)


def strings(d):
    n, off = struct.unpack_from('<II', d, 0x38)
    for i in range(n):
        p = struct.unpack_from('<I', d, off + 4 * i)[0]
        while d[p] & 0x80:
            p += 1
        p += 1
        yield i, d[p:d.index(0, p)]


def patch(dex):
    d = bytearray(dex)
    if d.count(OLD) != 1:
        return None
    i = d.index(OLD)
    if d[i - 1] != len(OLD) or d[i + len(OLD)] != 0:
        raise SystemExit('the name is not a whole dex string')
    d[i:i + len(OLD)] = NEW
    ss = [s for _, s in strings(d)]
    k = ss.index(NEW)
    if not (ss[k - 1] < NEW < ss[k + 1]):
        raise SystemExit(f'new name would be out of order between {ss[k - 1]!r} and {ss[k + 1]!r}')
    d[12:32] = hashlib.sha1(d[32:]).digest()
    struct.pack_into('<I', d, 8, zlib.adler32(bytes(d[12:])) & 0xffffffff)
    return bytes(d)


def main():
    src, out = sys.argv[1], sys.argv[2]
    zin = zipfile.ZipFile(src)
    done = 0
    with zipfile.ZipFile(out, 'w') as zout:
        for info in zin.infolist():
            data = zin.read(info.filename)
            if info.filename.startswith('classes') and info.filename.endswith('.dex'):
                p = patch(data)
                if p is not None:
                    data = p; done += 1
                    print(f'{info.filename}: provider renamed')
            ni = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            ni.compress_type = info.compress_type
            ni.external_attr = info.external_attr
            zout.writestr(ni, data)
    if done != 1:
        raise SystemExit(f'renamed in {done} dex files, expected 1')


if __name__ == '__main__':
    main()
