#!/usr/bin/env python3
"""The guest's own screen lock (guest_local_lock.py) for an Android 13 guest on One UI 9 (oneos-oneui51 fork).

guest_local_lock.py was written for Android 16/17 frameworks and leaves Android 13 alone: Android 13's
VerifyCredentialResponse has no credIncorrect(Duration) / fromTimeout(Duration). This is the same lock, with
the same helper (OneOSGuestLock: a salted PBKDF2 record in the guest's /data/system, the wrong-try waits),
the same set, verify, credential-type and token hooks and the same PreAuthInfo change, and Android 13's
answers for a guess:

  * match:            onCredentialVerified, strong auth reported, OK holding OneOSGuestLock.HANDLE
  * wrong, no wait:   VerifyCredentialResponse.fromError()     (Android 13's RESPONSE_ERROR)
  * wrong, a wait:    fromTimeout(ms) and STRONG_AUTH_REQUIRED_AFTER_LOCKOUT
  * during a wait:    fromTimeout(ms left), the same

Left out on Android 13, each because there is nothing to do:
  * enforceFrpNotActive: Android 13 has none; its enforceFrpResolved reads only the guest's own
    secure_frp_mode setting.
  * invalidateCredentialTypeCaches and the lock settings state listeners: added in Android 14.
  * TrustManagerService.notifyKeystoreOfDeviceLockState: Android 13 reports lock and unlock through
    IKeystoreAuthorization.onLockScreenEvent, which One UI 9's keystore2 no longer has; the binder ABI
    guard (guest_host_aidl_guard.py, framework_patched.jar) refuses it before transact and
    android.security.Authorization catches that. A locked guest therefore never reaches One UI 9's keystore,
    as on every boot so far. This patcher checks the guard is in the set (the oneui51 guest table lists
    onLockScreenEvent, One UI 9's host table does not).

Nothing of the phone is reached: no gatekeeper enrolment, no weaver slot, no auth token, no keystore call.

Usage: guest_local_lock_a13.py <smali root dir> [helper smali]
Prints the smali_* directories (dex files) it changed, one per line. A tree of another shape is left alone (a
note on stderr, nothing on stdout, exit 0), as guest_local_lock.py does.
"""
import os
import re
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import guest_local_lock as gll  # noqa: E402

LSS, AUTH, HELPER, CRED, VCR, BUILDER, CALLBACK, SLOG = (gll.LSS, gll.AUTH, gll.HELPER, gll.CRED, gll.VCR,
                                                         gll.BUILDER, gll.CALLBACK, gll.SLOG)
Skip = gll.Skip

# Used by Android 13's own lock service package (checked here). VerifyCredentialResponse.fromError() and
# fromTimeout(I), which the added code calls, are Android 13's framework methods (framework.jar of One UI 5.1).
FRAMEWORK_REFS = [
    CRED + "->isNone()Z",
    CRED + "->getType()I",
    CRED + "->getCredential()[B",
    CALLBACK + "->onCredentialVerified()V",
]


def guard_blocks_keystore_lock_event():
    tab = os.path.join(HERE, "oneui51")
    try:
        guest = open(os.path.join(tab, "guest_aidl.tab")).read()
        host = "".join(open(os.path.join(tab, f)).read() for f in os.listdir(tab) if f.startswith("host_aidl_"))
    except OSError:
        return False
    key = "android.security.authorization.IKeystoreAuthorization onLockScreenEvent "
    return key in guest and key not in host


def added_methods():
    return f"""\

# OneOS: sets, changes or removes the guest's own screen lock (OneOSGuestLock) for user 0.
# 1: done. 0: refused (wrong saved credential, a wait is running, unusable new credential).
# Below zero: nothing to do here; setLockCredentialInternal then answers with its guard, as before.
.method private oneosGuestLockSet({CRED}{CRED}I)I
    .locals 8

    const/4 v7, -0x1

    if-nez p3, :oneos_gl_done

    if-eqz p1, :oneos_gl_done

    :oneos_gl_try_start
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {{p1}}, {CRED}->isNone()Z

    move-result v0

    if-eqz v0, :oneos_gl_new

    const/4 v0, -0x1

    goto :oneos_gl_saved

    :oneos_gl_new
    invoke-virtual {{p1}}, {CRED}->getCredential()[B

    move-result-object v1

    invoke-virtual {{p1}}, {CRED}->getType()I

    move-result v0

    :oneos_gl_saved
    if-eqz p2, :oneos_gl_call

    invoke-virtual {{p2}}, {CRED}->isNone()Z

    move-result v3

    if-nez v3, :oneos_gl_call

    invoke-virtual {{p2}}, {CRED}->getCredential()[B

    move-result-object v2

    :oneos_gl_call
    invoke-static {{}}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {{}}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static/range {{v0 .. v6}}, {HELPER}->change(I[B[BJJ)I

    move-result v7
    :oneos_gl_try_end
    .catch Ljava/lang/Throwable; {{:oneos_gl_try_start .. :oneos_gl_try_end}} :oneos_gl_catch

    const/4 v0, 0x1

    if-ne v7, v0, :oneos_gl_done

    const-string v0, "LockSettingsService"

    const-string v1, "OneOS: guest screen lock set, changed or removed"

    invoke-static {{v0, v1}}, {SLOG}->i(Ljava/lang/String;Ljava/lang/String;)I

    :oneos_gl_done
    return v7

    :oneos_gl_catch
    move-exception v0

    const-string v1, "LockSettingsService"

    const-string v2, "OneOS: the guest screen lock cannot be used"

    invoke-static {{v1, v2, v0}}, {SLOG}->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v7, -0x1

    goto :oneos_gl_done
.end method

# OneOS: one guess at the guest's own screen lock (OneOSGuestLock) for user 0, with Android 13's answers.
# Null: there is none (or another user, no credential, or the helper cannot be used) and doVerifyCredential
# goes its own way.
.method private oneosGuestLockVerify({CRED}I{CALLBACK}){VCR}
    .locals 8

    const/4 v7, 0x0

    if-nez p2, :oneos_gl_native

    if-eqz p1, :oneos_gl_native

    :oneos_gl_try_start
    invoke-virtual {{p1}}, {CRED}->isNone()Z

    move-result v0

    if-nez v0, :oneos_gl_native

    invoke-virtual {{p1}}, {CRED}->getCredential()[B

    move-result-object v0

    invoke-static {{}}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {{}}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static/range {{v0 .. v4}}, {HELPER}->verify([BJJ)J

    move-result-wide v0
    :oneos_gl_try_end
    .catch Ljava/lang/Throwable; {{:oneos_gl_try_start .. :oneos_gl_try_end}} :oneos_gl_catch

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :oneos_gl_native

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :oneos_gl_failed

    # A match. The lock screen opens on this callback, not on the result.
    if-eqz p3, :oneos_gl_matched

    :oneos_gl_cb_start
    invoke-interface {{p3}}, {CALLBACK}->onCredentialVerified()V
    :oneos_gl_cb_end
    .catch Ljava/lang/Throwable; {{:oneos_gl_cb_start .. :oneos_gl_cb_end}} :oneos_gl_cb_catch

    :oneos_gl_matched
    iget-object v0, p0, {LSS}->mStrongAuth:{AUTH}

    invoke-virtual {{v0, p2}}, {AUTH}->reportSuccessfulStrongAuthUnlock(I)V

    # The guest lock's gatekeeper-password handle (no handle or token of the phone's gatekeeper behind it).
    new-instance v7, {BUILDER}

    invoke-direct {{v7}}, {BUILDER}-><init>()V

    const-wide v0, 0x4f4e454f53L

    invoke-virtual {{v7, v0, v1}}, {BUILDER}->setGatekeeperPasswordHandle(J){BUILDER}

    move-result-object v7

    invoke-virtual {{v7}}, {BUILDER}->build(){VCR}

    move-result-object v7

    return-object v7

    :oneos_gl_failed
    if-lez v4, :oneos_gl_waiting

    # A wrong guess: result - 1 ms to wait before the next one (may be none).
    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    goto :oneos_gl_respond

    :oneos_gl_waiting
    # Not looked at, a wait is running: -result - 2 ms are left.
    neg-long v0, v0

    const-wide/16 v2, 0x2

    sub-long/2addr v0, v2

    :oneos_gl_respond
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :oneos_gl_timeout

    invoke-static {{}}, {VCR}->fromError(){VCR}

    move-result-object v7

    return-object v7

    :oneos_gl_timeout
    long-to-int v5, v0

    invoke-static {{v5}}, {VCR}->fromTimeout(I){VCR}

    move-result-object v7

    # STRONG_AUTH_REQUIRED_AFTER_LOCKOUT, as doVerifyCredential does on a timeout.
    const/16 v4, 0x8

    invoke-virtual {{p0, v4, p2}}, {LSS}->requireStrongAuth(II)V

    return-object v7

    :oneos_gl_native
    return-object v7

    :oneos_gl_catch
    move-exception v0

    const-string v1, "LockSettingsService"

    const-string v2, "OneOS: the guest screen lock cannot be used"

    invoke-static {{v1, v2, v0}}, {SLOG}->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :oneos_gl_native

    :oneos_gl_cb_catch
    move-exception v0

    goto :oneos_gl_matched
.end method""".split("\n")


def patch_lss(lines, rel, pkg_text):
    for ref in FRAMEWORK_REFS:
        if ref not in pkg_text:
            raise Skip(f"the lock service does not use {ref}")
    if not any(re.fullmatch(r"\.field (?:[a-z]+ )*mStrongAuth:" + re.escape(AUTH), l) for l in lines):
        raise Skip(f"{rel}: no field mStrongAuth")
    s_i, s_end, s_locals = gll.method(lines, "setLockCredentialInternal", f"({CRED}{CRED}IZ)Z", rel)
    v_i, v_end, v_locals = gll.method(lines, "doVerifyCredential", f"({CRED}I{CALLBACK}I){VCR}", rel)
    t_i, t_end, t_locals = gll.method(lines, "getCredentialType", "(I)I", rel)
    g_i, _, g_locals = gll.method(lines, "verifyGatekeeperPasswordHandle", f"(JJI){VCR}", rel)
    req_i, _, _ = gll.method(lines, "requireStrongAuth", "(II)V", rel)
    if " private " in lines[req_i]:
        raise Skip(f"{rel}: requireStrongAuth is private")
    if s_locals < 1 or v_locals < 1:
        raise Skip(f"{rel}: setLockCredentialInternal or doVerifyCredential has no local register")

    s_at = gll.entry(lines, s_i)
    guard = [t for _, t in gll.code(lines, s_i, s_end)[:2]]
    if (len(guard) < 2 or guard[0] != 'const-string v0, "LockSettingsService"'
            or not guard[1].startswith("const-string v1, " + gll.GUARD_TEXT)):
        raise Skip(f"{rel}: setLockCredentialInternal does not start with the gatekeeper guard")
    v_at = gll.entry(lines, v_i)

    t_code = gll.code(lines, t_i, t_end)
    call = re.compile(r"invoke-(?:direct|virtual) \{p0, p1\}, " + re.escape(LSS) + r"->getCredentialTypeInternal\(I\)I")
    if len(t_code) not in (3, 4, 7) or not call.fullmatch(t_code[-3][1]):
        raise Skip(f"{rel}: getCredentialType has another shape")
    m = re.fullmatch(r"move-result ([vp]\d+)", t_code[-2][1])
    if not m or t_code[-1][1] != "return " + m.group(1) or t_locals > 8:
        raise Skip(f"{rel}: getCredentialType has another shape")
    if any(".catch" in l or l.strip().startswith(":") for l in lines[t_i:t_end]):
        raise Skip(f"{rel}: getCredentialType has labels of its own")
    front, back = gll.type_hook(m.group(1), f"v{t_locals}")
    g_at = gll.entry(lines, g_i)

    edits = [
        (s_at, s_at, gll.set_hook()),
        (v_at, v_at, gll.verify_hook()),
        (t_i + 1, t_i + 2, [f"    .locals {t_locals + 1}"]),
        (t_code[-2][0] + 1, t_code[-2][0] + 1, front),
        (t_code[-1][0] + 1, t_code[-1][0] + 1, back),
        (g_i + 1, g_i + 2, [f"    .locals {max(g_locals, 2)}"]),
        (g_at, g_at, gll.GK_HOOK),
    ]
    for first, last, new in sorted(edits, reverse=True):
        lines[first:last] = new
    while lines and lines[-1] == "":
        lines.pop()
    lines += added_methods() + [""]
    return lines


def main(root, helper):
    if not os.path.isfile(helper):
        gll.fail(f"no helper smali at {helper}")
    try:
        if not guard_blocks_keystore_lock_event():
            raise Skip("the binder guard tables do not show IKeystoreAuthorization.onLockScreenEvent as refused")
        dirs = {rel: gll.one_dir(root, rel) for rel in (gll.LSS_REL, gll.AUTH_REL, gll.PRE_REL)}
        if dirs[gll.AUTH_REL] != dirs[gll.LSS_REL]:
            raise Skip("LockSettingsStrongAuth is in another dex than LockSettingsService")
        paths = {rel: os.path.join(root, dirs[rel], rel) for rel in dirs}
        text = {rel: gll.read(paths[rel]) for rel in dirs}
        helper_out = os.path.join(root, dirs[gll.LSS_REL], gll.PKG, gll.HELPER_NAME)
        have = [gll.MARK in text[gll.LSS_REL],
                any(os.path.isfile(os.path.join(root, d, gll.PKG, gll.HELPER_NAME))
                    for d in os.listdir(root) if d.startswith("smali"))]
        if all(have):
            print("guest_local_lock_a13: this services.jar already has the guest screen lock", file=sys.stderr)
            return
        if any(have):
            gll.fail("parts of the guest screen lock are already in this tree")
        if not re.search(r"^\.method public (?:[a-z-]+ )*reportSuccessfulStrongAuthUnlock\(I\)V$", text[gll.AUTH_REL], re.M):
            raise Skip("LockSettingsStrongAuth has no public reportSuccessfulStrongAuthUnlock(I)V")
        pkg_dir = os.path.dirname(paths[gll.LSS_REL])
        pkg_text = "".join(gll.read(os.path.join(pkg_dir, f)) for f in sorted(os.listdir(pkg_dir)) if f.endswith(".smali"))
        new = {
            gll.LSS_REL: patch_lss(text[gll.LSS_REL].split("\n"), gll.LSS_REL, pkg_text),
            gll.PRE_REL: gll.patch_pre(text[gll.PRE_REL].split("\n"), gll.PRE_REL),
        }
    except Skip as why:
        print(f"guest_local_lock_a13: {why}; this framework gets no guest screen lock", file=sys.stderr)
        return
    for rel, lines in new.items():
        with open(paths[rel], "w") as f:
            f.write("\n".join(lines))
    shutil.copy(helper, helper_out)
    print("guest_local_lock_a13: LockSettingsService set, verify (Android 13 answers), credential type and token; "
          "PreAuthInfo device credential; OneOSGuestLock", file=sys.stderr)
    for d in sorted({dirs[gll.LSS_REL], dirs[gll.PRE_REL]}):
        print(d)


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        sys.exit(__doc__.strip().split("\n")[-4])
    main(sys.argv[1], sys.argv[2] if len(sys.argv) == 3 else os.path.join(HERE, gll.HELPER_NAME))
