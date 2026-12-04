#!/usr/bin/env python3
"""Android 13 guest (oneos-oneui51 fork): KeyStore.state(int) without One UI 9's IKeystoreMaintenance.getState.

Android 13's android.security.KeyStore.state(int) (framework.jar) asks keystore2 for the user's state
through AndroidKeyStoreMaintenance.getState and throws AssertionError for any answer other than
UNINITIALIZED (0), LSKF_UNLOCKED (1) and LSKF_LOCKED (2). keystore2 is One UI 9's (shared), and Android 15
removed getState from IKeystoreMaintenance: guest_host_aidl_guard.py blocks the call before transact,
AndroidKeyStoreMaintenance answers SYSTEM_ERROR (4), and the AssertionError ended system_server the moment
the user unlocked (LockSettingsService.ensureProfileKeystoreUnlocked, run from onUnlockUser; Knox's
CertificatePolicy, SecurityPolicy and EmailKeystoreService call it too).

Any other answer now reports what the guest's own StorageManagerService knows (StorageManager
.isUserKeyUnlocked, a guest service, nothing of One UI's): the user's storage unlocked is UNLOCKED,
otherwise LOCKED, and LOCKED as well if even that call fails. The three keystore answers are unchanged.
Fails closed: state(I) must hold exactly one AssertionError throw, on the packed-switch's default path.

    guest_keystore_state_a13.py <framework smali dir>   -> prints the smali dir it changed
"""
import os
import re
import sys

CLS = "android/security/KeyStore.smali"
MARK = "OneOS: keystore2 has no getState"
THROW = re.compile(r"(?:    \.line \d+\n)?    new-instance (v\d+), Ljava/lang/AssertionError;\n\n"
                   r"    invoke-direct \{\1, (v\d+)\}, Ljava/lang/AssertionError;-><init>\(I\)V\n\n"
                   r"    throw \1\n")


def main(root):
    hits = [os.path.join(d, f) for d, _, fs in os.walk(root) for f in fs
            if os.path.join(d, f).endswith(os.sep + CLS.replace("/", os.sep))]
    if len(hits) != 1:
        sys.exit(f"guest_keystore_state_a13: {len(hits)} KeyStore classes")
    path = hits[0]
    src = open(path).read()
    if MARK in src:
        sys.exit("guest_keystore_state_a13: already patched")
    start = src.find("\n.method public greylist-max-r state(I)Landroid/security/KeyStore$State;\n")
    if start < 0:
        start = src.find(" state(I)Landroid/security/KeyStore$State;\n")
        start = src.rfind("\n.method", 0, start) if start >= 0 else -1
    if start < 0:
        sys.exit("guest_keystore_state_a13: no KeyStore.state(I)")
    end = src.index("\n.end method", start)
    body = src[start:end]
    if body.count("AndroidKeyStoreMaintenance;->getState(I)I") != 1 or "packed-switch v" not in body:
        sys.exit("guest_keystore_state_a13: state(I) is not getState + packed-switch")
    m = list(THROW.finditer(body))
    if len(m) != 1:
        sys.exit(f"guest_keystore_state_a13: {len(m)} AssertionError throws in state(I)")
    sw = re.search(r"    packed-switch (v\d+), (:pswitch_data_\d+)\n", body)
    if not sw or sw.end() > m[0].start() or body[sw.end():m[0].start()].strip():
        sys.exit("guest_keystore_state_a13: the throw is not the packed-switch's default path")
    if m[0].group(2) != sw.group(1):
        sys.exit("guest_keystore_state_a13: the AssertionError does not carry the keystore answer")
    if not re.search(r"^    \.locals ([2-9]|\d\d)$", body, re.M):
        sys.exit("guest_keystore_state_a13: state(I) has fewer than 2 locals")
    r = m[0].group(1)
    repl = (f"    # {MARK} on One UI 9 (Android 15 removed it; the guard answers SYSTEM_ERROR):\n"
            f"    # the guest's own StorageManagerService says whether the user is unlocked.\n"
            f"    :oneos_try_start\n"
            f"    invoke-static {{p1}}, Landroid/os/storage/StorageManager;->isUserKeyUnlocked(I)Z\n\n"
            f"    move-result {r}\n"
            f"    :oneos_try_end\n"
            f"    .catch Ljava/lang/RuntimeException; {{:oneos_try_start .. :oneos_try_end}} :oneos_locked\n\n"
            f"    if-eqz {r}, :oneos_locked\n\n"
            f"    sget-object {r}, Landroid/security/KeyStore$State;->UNLOCKED:Landroid/security/KeyStore$State;\n\n"
            f"    return-object {r}\n\n"
            f"    :oneos_locked\n"
            f"    sget-object {r}, Landroid/security/KeyStore$State;->LOCKED:Landroid/security/KeyStore$State;\n\n"
            f"    return-object {r}\n")
    body = body[:m[0].start()] + repl + body[m[0].end():]
    src = src[:start] + body + src[end:]
    with open(path, "w") as f:
        f.write(src)
    print("KeyStore.state(I): unknown keystore answers follow the guest's StorageManager (no AssertionError)", file=sys.stderr)
    print(os.path.relpath(path, root).split(os.sep)[0])


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
