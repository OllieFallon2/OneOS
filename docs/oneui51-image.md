# One UI 5.1 guest image (oneos-oneui51 fork)

`OneOS_OneUI5.1_S23_S911BXXS3AWIF.img.gz` is the Galaxy S23's own One UI 5.1 (Android 13, SDK 33), built
2026-12-04 in OneOS's image format. The app knows it (`Images.ONEUI51_S23`) but offers it to no phone and
refuses it by name when picked: see "Why the app does not offer it".

| | |
| --- | --- |
| Source firmware | SM-S911B XSA `S911BXXS3AWIF` (AP `…_meta_OS13.tar.md5`), security patch 2023-10-01 |
| `.img.gz` | 4,691,821,794 bytes, SHA-256 `ad17a65fa59a3c30b54ff41570aec422e375c94587c97f25210a915c205fc8bd` |
| Unpacked (`system.raw`) | 9,618,587,648 bytes, SHA-256 `f810e6adc1dfec31aad5605281b960cd892b2cfe06ff5b18e67dd314d6b616ca` |
| Contents | 8,420 entries: 6,810 files, 1,326 directories; system 7,283, system_ext 739, product 396 |

## How OneOS images are made (upstream)

1. **Partitions out of the firmware**: system, system_ext, product, odm (`scripts/payload-stream.py` for OTA
   payloads). Vendor is never part of a guest image.
2. **MysticGSI** (`scripts/mysticgsi-from-images.py`, MysticGSI's `make.RomPorter`): unpacks the partitions,
   applies its per-SDK, per-OEM patch set (`patches/<sdk>/<oem>`, `patches/all/<release>`), merges
   system_ext and product into `/system/system_ext` and `/system/product` with `/system_ext` and `/product`
   links at the root (`make.py`, `prepare()`; odm is not merged), keeps the stock SELinux labels and writes one
   ext4 image (`_write_image`).
3. **OneOS reads it as ext4**: `guest_prepare.sh` attaches `system.raw` with `losetup -r` and mounts it
   `-t ext4 -o ro` as the guest's root; `scripts/make-overlays.sh` reads files from it with `debugfs`. The
   app takes it as a single gzip and checks the gz size and SHA-256, the ext4 magic at byte 1080, the unpacked
   size and SHA-256 (`PrepareJob.kt`, `Images.kt`).
4. **The package set**: `make-overlays.sh` patches the image's `services.jar` and others (storage, installd,
   vold, keystore and app-id guards); the files are pinned in `PackageSets.kt` and
   `app-android/packages/<set>.sha256`, and root's table in `oneos_root.sh` ties phone, image and set together.

Of MysticGSI's work, OneOS relies on the merged layout and the stock labels. Its Treble additions
(`patches/all/13`: init scripts, `rw-system.sh`, device overlays) serve a GSI booted by its own init; a OneOS
guest has none, and MysticGSI's One UI 13 `rw-system-add.sh` binds over `/vendor`, which in a OneOS session is
One UI's own.

## How this image was made

MysticGSI needs PyPI packages and runs its own prebuilt native tools; neither was usable or acceptable on the
build machine. The same layout was produced with the scripts in `scripts/oneui51/` and Ubuntu's e2fsprogs
1.46.5 (`mke2fs`, `debugfs`, `e2fsck`). Every step is resumable (each run stops by itself in under three
minutes) and holds at most one file in memory.

```sh
T=scripts/oneui51; AP=…/AP_S911BXXS3AWIF_…_OS13.tar.md5; W=work/oneui51
python3 $T/fw2.py unlz4 "$AP" super.img.lz4 $W/super.sparse     # repeat until DONE
python3 $T/fw2.py index $W/super.sparse
for p in system system_ext product; do python3 $T/fw2.py part $W/super.sparse $p $W/$p.img; done  # repeat until DONE
python3 $T/erofs2ext4.py plan  $W/image $W/system.img $W/system_ext.img $W/product.img
python3 $T/erofs2ext4.py mkfs  $W/image
python3 $T/erofs2ext4.py fill  $W/image                         # repeat until DONE
python3 $T/erofs2ext4.py meta  $W/image                         # repeat until DONE
e2fsck -fy $W/image/system.raw                                  # see the note below
python3 $T/erofs2ext4.py gzip  $W/image                         # repeat until DONE
```

- Layout as MysticGSI's: the system image's root; system_ext and product copied to `/system/system_ext` and
  `/system/product` (replacing the `/system/system_ext -> /system_ext` and `/system/product -> /product` links);
  `/system_ext` and `/product` at the root are links to them; `/vendor` and `/odm` stay empty mount points.
- Kept from the EROFS inodes: owner, group, mode, mtime and every xattr (8,420 SELinux labels, 2 file
  capabilities: `run-as`, `simpleperf_app_runner`; 3 `user.pa`).
- Not done (MysticGSI would): no debloat (every Samsung and Google app is in), no `ro.config.knox=false` /
  `ro.config.dmverity=false` (in a OneOS session the guest's props only add to One UI's, and One UI defines
  both), no Treble overlays or init scripts.
- ext4: 4 KiB blocks, 256-byte inodes, no journal (mounted read-only), fixed UUID and hash seed.
- Note: one `debugfs` batch was cut off by the build machine's time limit; the tool clears and rewrites a cut
  batch, and `e2fsck -fy` then only corrected 13 free-block and free-inode counters (passes 1-4 clean).

Checks done: `e2fsck -fn` clean; 65 files (690 MiB, including the three largest) byte-identical to the
firmware's EROFS partitions; labels, owners and capabilities read back with `debugfs stat`; `/system/build.prop`
reads `ro.build.version.oneui=50100`, SDK 33; `gzip -dc` of the `.gz` hashes to the unpacked SHA-256.
Not checked: mounting it on a phone, or any session.

## Why the app does not offer it

`Images.ONEUI51_S23` sits in `Images.NOT_YET`, outside `Images.ALL`: no phone profile lists it, no package
set exists for it, and root's table in `oneos_root.sh` does not know it, so nothing can stage or launch it.
A picked file is refused as "Not supported yet" (`ImageIdentifier.R_NOT_YET`, `NotYetImagesTest`).

The SDK rule it fails (`CompatEvaluator`: a guest's SDK equals the host's) protects the phone here. One UI 9's
servicemanager numbers 12 of Android 13's 13 `IServiceManager` methods differently, and its keystore2 maps
Android 13 `IKeystoreMaintenance` calls onto destructive methods (`getState` would run `clearNamespace`).
Offering this image needs, at least: servicemanager code translation in the guest's `libbinder.so` and
`framework.jar`, a keystore2 guard, a package set that `make-overlays.sh` can build from Android 13 smali,
and the guest's own Samsung APEXes instead of One UI 9's.

## Chrome (round 18)
The image's Chrome 111 (versionCode 556311633, Trichrome "32_64": a 32-bit browser, 64-bit
only for WebView) cannot run in this guest: OneOS gives no guest a 32-bit zygote
(guest_props.sh blanks ro.product.cpu.abilist32), so the package manager gave Chrome
primaryCpuAbi arm64-v8a and its Java side asked for libmonochrome.so, which exists only for
armeabi-v7a ("Failed at System.loadLibrary()", no nativeloader line: the library was never
found). Every start crashes, including GMS's background binds to
CustomTabsConnectionService (the random "Chrome keeps stopping"). Fix in the guest: update
Chrome from the Play Store, which delivers a 64-bit build for a 64-bit-only device.
WebView (64-bit libmonochrome_64.so) is not affected.

## Wi-Fi Calling (rounds 24-25, 2026-12-05)

One UI 5.1 shipped with `ro.telephony.iwlan_operation_mode=legacy`: Samsung's EPDG asks the modem to move the
IMS PDN (`IPC_NET_DATA_HANDOVER`), and One UI 9's modem never answers it (HandoverConnecting, SM_TIMEOUT, no IKE).
The session runs AP-assisted, as One UI 9 does:

- `guest_props.sh` sets `ro.telephony.iwlan_operation_mode=AP-assisted` (`ONEOS_A13_IWLAN=legacy` keeps the image's).
- `OneOSA13Iwlan.apk` (`switcher/overlays/a13_iwlan`, static RRO in the guest's `/oem/overlay`, target SDK 28 so
  framework-res's overlayable list does not apply) names `com.sec.epdg` as the IWLAN data, network and
  qualified-networks services; the image leaves those framework strings empty. Android 13's
  `cmd overlay fabricate` takes integers only, so a runtime overlay was not an option.
- `EpdgService_patched.apk` (`patches/a13_epdg_cid.py`): EPDG's apassist `TelephonyAdapter.setupDataCall` read the
  cid from `DataProfile.getProfileId()` bits 12-15; One UI 5.1's framework keeps it in `getCid()`. Without this
  the IMS PDN request was dropped (cid 0) and IMS did not register at all, not even over LTE.

Result: IKE with Optus's ePDG (EAP-AKA), the ePDG tunnel (host `eris` via `ctl.start`, `epdgN` TUN, host netd's
`enableEpdgViaMessage`), IMS registered over IWLAN; Wi-Fi ↔ LTE switching in about 10 s after that.

Open: the first registration after a switch timed out (TimerF) on the protected REGISTER (TCP to the P-CSCF's
port 7777 through the sec-agree xfrm SA inside the tunnel), after the unprotected REGISTER had its 401 over
the same tunnel; Samsung's 2-minute throttle, then the next PDN registered at once. Not explained yet: the
addresses differ from One UI 9's last ones, so no stale xfrm selector matches; One UI 9's own Wi-Fi Calling
registration was live at the switch and never deregistered.

Round 26 (2026-12-05): off by default. On a later boot the first IWLAN registration timed out again (with One UI
9's Wi-Fi Calling off, so not its stale registration), this time after a handover from a working LTE
registration (same address, same sec-agree SAs), and AP-assisted mode then kept IMS waiting on Wi-Fi: no VoLTE
for minutes. The default is the image's legacy mode again (`ONEOS_A13_IWLAN=AP-assisted` brings back the setup
above); the UI activator turns `wifi_call_enable1` and EPDG's `vowifisetting` off and hides the menus
(`vowifi_menu_enable`, `wfc_setting_menu1`, `wfc_call_menu1`, `wfc_quicksetting_menu1`). Pattern so far: on the
first tunnel after boot, sec-agree-protected SIP (ESP transport inside the ePDG tunnel) gets no answer while
unprotected SIP does; later tunnels carry both. Next: counters along the path (rmnet_dataN tc mirred, epdgN TUN,
xfrm SA counters) during the first tunnel.

## CSC carrier configuration (/optics), rounds 27-28 (2026-12-05)

The guest's `/optics`, `/prism` and `/omr` are empty folders, so `SemCscFeature` finds no carrier features
(e.g. `CscFeature_RIL_SupportEsim` false: `SecSimFeatureProviderImpl.isMultiSimModel()` false on the dual-SIM
S23, and Settings > Connections hides SIM manager; search still reaches it). Round 27 loop-mounted the
firmware's own `optics.img` (HOME_CSC S911BOXM3AWGJ, 30 MB, in `guards.txt`) on `/optics`. That boot froze
on the lock screen: RoleService re-granted the default roles in `onUserStarting` (the package/CSC state had
changed), waited 30 s on the PermissionController, whose process never started, and timed out; the boot
never reached `boot_progress_enable_screen`, input dispatch stayed disabled, user 0 never finished unlocking.
Round 28: off by default (`ONEOS_A13_OPTICS=1` turns it on). Open: why the PermissionController does not start
during `systemReady` (the same stall as a fresh first boot); fixing that should let the CSC go back on.

## Known broken / left as is (2026-12-05)

- Wi-Fi Calling: off and hidden by default (see above; `ONEOS_A13_IWLAN=AP-assisted` for the experimental setup).
- SIM manager missing from Settings > Connections (reachable from search): no CSC carrier configuration in the
  guest (`/optics` off by default, see above).
- RoleService's default-role grant at boot waits 30 s on a PermissionController that does not start yet; boot
  continues after the timeout (one frozen lock screen seen with `/optics` on).
- Camera: native camera API1/NDK clients refused (Java camera2 works); see docs/oneui51-camera/README.md.
- Not in the image: Google Assistant.
