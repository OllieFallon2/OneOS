# Camera for the One UI 5.1 (Android 13) guest: static findings (round 18)

The S23's internal cameras are only reachable through One UI 9's AIDL provider
(`ICameraProvider/internal/0`); Android 13's cameraserver speaks HIDL only, and no NDK is
available here for a native HIDL->AIDL provider shim. So the guest's camera clients have to
use One UI 9's cameraserver (left running in every session), with translation on the
guest's side in both directions. Tables: `camera_tables.txt`, `reverse_tables.txt`
(guest = decoded One UI 5.1 framework.jar, host = One UI 9 S911BXXUAGZIF framework.jar).

## Guest -> host (guest framework.jar Proxies and parcelables)
- ICameraService: 15 methods same signature (8 of them renumbered); getNumberOfCameras,
  getCameraInfo, connect, connectDevice, isConcurrentSessionConfigurationSupported,
  getCameraCharacteristics, setTorchMode, turnOnTorchWithStrengthLevel and
  getTorchStrengthLevel gain AttributionSourceState + devicePolicy (and
  CameraCompatibilityInfo for the connect/info/characteristics calls). supportsCameraApi is
  gone on the host (answer locally). notifyPkgListParamChange: never to the host.
- addListener returns CameraStatus[]; the host's CameraStatus has one more trailing int.
- ICameraDeviceUser: all 24 guest methods have host equivalents with equal signatures, 21
  renumbered. OutputConfiguration (createStream, updateOutputConfiguration,
  finalizeOutputConfigurations) must be written in the host's layout: colorSpace after
  dynamicRangeProfile, then mirrorModeForSurfaces[], readoutTimestampEnabled,
  configuredFormat, configuredDataspace, usage. SessionConfiguration gains a trailing
  "has session parameters" boolean.

## Host -> guest callbacks (guest Stub.onTransact)
- ICameraServiceListener: trailing deviceId ints are harmless; host 7
  (onCameraOpenedInSharedMode), 8 (onCameraClosed) and 9 (onCameraDeviceStateChanged) are
  guest 7/8 shifted: remap.
- ICameraDeviceCallbacks: onResultReceived carries CameraMetadataInfo (a union: FMQ size
  or inline metadata). One UI 9 uses the result FMQ (CameraDeviceImpl.nativeCreateFMQReader
  after getCaptureResultMetadataQueue, host code 24), so the guest needs its own FMQ reader
  (Os.mmap + libcore Memory, MQDescriptor parsed by hand). CaptureResultExtras has three
  more trailing fields (boolean, long, typed array) that must be consumed;
  PhysicalCaptureResultInfo holds a CameraMetadataInfo too. Host 8: ignore.
- Metadata blobs from the host carry Android 17 tags; Android 13's native validation of
  unknown tags still to be checked (libcamera_metadata.so from the image).

## Host cameraserver -> guest system_server (reverse direction, same binders as guest apps)
Calls from uid 1047 (only One UI 9's cameraserver: the guest runs no cameraserver) arrive
with Android 17 codes:
- IActivityManager: 1-3 same; host 4-12 (registerUidObserverForUids .. logFgsApi*) land on
  the guest's isUidActive, getUidProcessState, checkPermission, handleApplicationCrash,
  startActivity, ... -> must be remapped or refused before the camera is turned on.
- IAppOpsService: 1-10 same, 11+ shifted. ISensorPrivacyManager: 1-12 same, 13+ shifted.
- IPackageManagerNative: 1 same, 2+ shifted. IProcessInfoService, IPermissionController,
  IUidObserver: same.
- ICameraServiceProxy (guest's, not running while config.disable_cameraservice is set):
  host 3 notifyFeatureCombinationStats / 4 getRotateAndCropOverride / 6 isCameraDisabled
  are guest 3/4/- : remap (a wrong getRotateAndCropOverride answer would rotate images).

## Still to read from the phone (One UI 9 binaries)
cameraserver + libcameraservice (which reverse calls it makes), libcamera_client (native
readers of the parcels above), libgui (IGraphicBufferProducer/QueueBufferInput: the host
cameraserver produces into Android 13 BufferQueues), libbinder (IActivityManager native
codes), the image's libcamera_metadata.so.

## Status after round 19f (2026-12-05): every camera works, face unlock too
Known leftovers, from round 19f's logs:
- setCameraAudioRestriction: the guest's AppOpsService refused One UI 9's cameraserver
  (MANAGE_APP_OPS_MODES is not granted to uid 1047 in the guest); OneOSHostIn now runs that call as
  the guest's system_server.
- Native camera clients (NDK ACameraManager, android.hardware.Camera / API 1): Android 13's
  libcamera_client sends connect, connectDevice, addListener and the stream calls to an unused code
  (refused). Rewriting them needs native code built against Android 13's libbinder; no Android
  toolchain here. Round 19f's logs show no native client trying.
- One UI 9's cameraserver queueBuffer into the guest's BufferQueues returns -12 (NO_MEMORY) for every
  frame (preview SurfaceView and ImageReader streams) although the frames arrive: almost certainly One
  UI 9's libgui reading Android 13's shorter QueueBufferOutput. Counted as dropped frames on One UI 9's
  side only. Fixing it means the guest's BnGraphicBufferProducer answering cameraserver in One UI 9's
  layout (native).
- syncTimestampToDisplayLocked: One UI 9's cameraserver cannot read the guest SurfaceFlinger's vsync
  data (-19); preview timestamps are not display-synced.
- Refused by design: ICameraServiceProxy.notifyCameraState (CameraSessionStats layout differs; usage
  statistics only), IActivityManager register/add/removeUidObserverForUids (cameraserver falls back to
  isUidActive, mapped), logFgsApi*.
