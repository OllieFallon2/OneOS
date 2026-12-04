package com.android.internal.oneos;

import android.content.AttributionSourceState;
import android.hardware.CameraInfo;
import android.hardware.CameraStatus;
import android.hardware.ICamera;
import android.hardware.ICameraClient;
import android.hardware.ICameraServiceListener;
import android.hardware.camera2.ICameraDeviceCallbacks;
import android.hardware.camera2.ICameraDeviceUser;
import android.hardware.camera2.impl.CameraMetadataNative;
import android.hardware.camera2.impl.CaptureResultExtras;
import android.hardware.camera2.impl.PhysicalCaptureResultInfo;
import android.hardware.camera2.params.InputConfiguration;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.hardware.camera2.utils.CameraIdAndSessionConfiguration;
import android.hardware.camera2.utils.ConcurrentCameraIdCombination;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.ParcelFileDescriptor;
import android.os.RemoteException;
import android.system.OsConstants;
import android.util.Log;
import android.util.Size;
import android.view.Surface;

import java.io.FileDescriptor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * OneOS, One UI 5.1 (Android 13) guest on One UI 9 (Android 17): the guest's Java camera clients
 * talk to One UI 9's cameraserver (patches/a13_camera_bridge.py, docs/oneui51-camera).
 *
 * Outbound: the ICameraService and ICameraDeviceUser proxy methods whose arguments or results
 * differ on One UI 9 come here and are written in One UI 9's layout (its framework.jar's
 * Stub$Proxy is the reference): AttributionSourceState + device policy, CameraCompatibilityInfo,
 * OutputConfiguration and SessionConfiguration with One UI 9's fields. Metadata from the host is
 * read here and every tag Android 13 does not know is dropped before Android 13's native code
 * validates it. Result metadata One UI 9 sends through its result FMQ is read from that queue.
 *
 * Inbound: ICameraDeviceCallbacks and ICameraServiceListener calls from the host arrive with
 * One UI 9's codes and layouts; they are parsed here and handed to the guest's objects.
 *
 * Every failure is logged under the tag "OneOSCam" (logging stays heavy while this is tested).
 */
public final class OneOSCam {
    private static final String TAG = "OneOSCam";
    static final String SVC = "android.hardware.ICameraService";
    static final String DEV = "android.hardware.camera2.ICameraDeviceUser";
    static final String CB = "android.hardware.camera2.ICameraDeviceCallbacks";
    static final String LS = "android.hardware.ICameraServiceListener";

    // One UI 9 (S911BXXUAGZIF) transaction codes; a13_camera_bridge.py checks them against
    // oneui51/host_camera_S911BXXUAGZIF.txt when it builds the jar.
    static final int S_GET_NUMBER_OF_CAMERAS = 1, S_GET_CAMERA_INFO = 2, S_CONNECT = 3, S_CONNECT_DEVICE = 4,
            S_ADD_LISTENER = 5, S_GET_CONCURRENT_IDS = 6, S_IS_CONCURRENT = 7, S_GET_CHARACTERISTICS = 10, S_SET_TORCH_MODE = 16,
            S_TORCH_STRENGTH_ON = 17, S_GET_TORCH_STRENGTH = 18;
    static final int D_IS_SESSION_SUPPORTED = 8, D_CREATE_STREAM = 11, D_CREATE_DEFAULT_REQUEST = 15,
            D_GET_CAMERA_INFO = 16, D_UPDATE_OUTPUT = 22, D_FINALIZE_OUTPUT = 23, D_GET_RESULT_QUEUE = 24;
    static final int C_DEVICE_ERROR = 1, C_DEVICE_IDLE = 2, C_CAPTURE_STARTED = 3, C_RESULT = 4, C_PREPARED = 5,
            C_REPEATING_ERROR = 6, C_QUEUE_EMPTY = 7, C_SHARED_PRIORITY = 8;
    static final int L_STATUS = 1, L_PHYSICAL_STATUS = 2, L_TORCH_STATUS = 3, L_TORCH_STRENGTH = 4,
            L_ACCESS_PRIORITIES = 5, L_OPENED = 6, L_OPENED_SHARED = 7, L_CLOSED = 8, L_DEVICE_STATE = 9;

    private static final int USE_CALLING_UID = -1, USE_CALLING_PID = -1;
    private static final int FIRST_SYSTEM = 0x00ffffff;

    private OneOSCam() {}

    // ---------------------------------------------------------------- helpers

    private static IBinder remote(IInterface self) {
        return self.asBinder();
    }

    private static String currentPackage() {
        try {
            Object s = Class.forName("android.app.ActivityThread").getMethod("currentOpPackageName").invoke(null);
            if (s != null) return (String) s;
        } catch (Throwable t) {
            Log.w(TAG, "currentOpPackageName", t);
        }
        return "android";
    }

    private static IBinder myToken() {
        try {
            Object as = Class.forName("android.content.AttributionSource").getMethod("myAttributionSource").invoke(null);
            if (as != null) {
                Object tok = as.getClass().getMethod("getToken").invoke(as);
                if (tok != null) return (IBinder) tok;
            }
        } catch (Throwable t) {
            Log.w(TAG, "attribution token", t);
        }
        return null;
    }

    private static IBinder sFallbackToken;

    private static synchronized IBinder token() {
        IBinder t = myToken();
        if (t != null) return t;
        if (sFallbackToken == null) sFallbackToken = new Binder();
        return sFallbackToken;
    }

    /** One UI 9's AttributionSourceState (with deviceId) as a non-null typed object. */
    static void writeAttribution(Parcel p, String pkg, String tag, int uid, int pid) {
        p.writeInt(1);
        int start = p.dataPosition();
        p.writeInt(0);
        p.writeInt(pid);
        p.writeInt(uid);
        p.writeInt(0);                  // deviceId: DEVICE_ID_DEFAULT
        p.writeString(pkg);
        p.writeString(tag);
        p.writeStrongBinder(token());
        p.writeStringArray(new String[0]);
        p.writeInt(0);                  // next: empty
        int end = p.dataPosition();
        p.setDataPosition(start);
        p.writeInt(end - start);
        p.setDataPosition(end);
    }

    static void writeAttribution(Parcel p) {
        writeAttribution(p, currentPackage(), null, USE_CALLING_UID, USE_CALLING_PID);
    }

    /** One UI 9's CameraCompatibilityInfo, as its Builder makes it (no override), typed. */
    static void writeCompat(Parcel p) {
        p.writeInt(1);
        p.writeInt(-1);                 // rotateAndCropRotation: undefined
        p.writeInt(0);                  // shouldOverrideSensorOrientation
        p.writeInt(0);                  // shouldLetterboxForCameraCompat
        p.writeInt(-1);                 // displayRotationSandbox: undefined
        p.writeInt(1);                  // shouldAllowTransformInverseDisplay
    }

    private static final Map<String, Field> sFields = new HashMap<>();

    private static Object field(Object o, String name) {
        try {
            String key = o.getClass().getName() + "." + name;
            Field f;
            synchronized (sFields) {
                f = sFields.get(key);
                if (f == null) {
                    Class<?> c = o.getClass();
                    while (true) {
                        try {
                            f = c.getDeclaredField(name);
                            break;
                        } catch (NoSuchFieldException e) {
                            c = c.getSuperclass();
                            if (c == null) throw e;
                        }
                    }
                    f.setAccessible(true);
                    sFields.put(key, f);
                }
            }
            return f.get(o);
        } catch (Exception e) {
            throw new IllegalStateException("OneOS: " + o.getClass().getName() + "." + name, e);
        }
    }

    private static int i(Object o, String n) { return (Integer) field(o, n); }
    private static long l(Object o, String n) { return (Long) field(o, n); }
    private static boolean z(Object o, String n) { return (Boolean) field(o, n); }

    /** One UI 9's OutputConfiguration.writeToParcel, from the guest's object (not typed). */
    @SuppressWarnings("unchecked")
    static void writeOutputConfiguration(Parcel p, OutputConfiguration oc) {
        Size size = (Size) field(oc, "mConfiguredSize");
        ArrayList<Surface> surfaces = (ArrayList<Surface>) field(oc, "mSurfaces");
        ArrayList<Integer> pixelModes = (ArrayList<Integer>) field(oc, "mSensorPixelModesUsed");
        int surfaceType = i(oc, "mSurfaceType");
        boolean deferred = z(oc, "mIsDeferredConfig");
        int mirror = i(oc, "mMirrorMode");
        p.writeInt(i(oc, "mRotation"));
        p.writeInt(i(oc, "mSurfaceGroupId"));
        p.writeInt(surfaceType);
        p.writeInt(size.getWidth());
        p.writeInt(size.getHeight());
        p.writeInt(deferred ? 1 : 0);
        p.writeInt(z(oc, "mIsShared") ? 1 : 0);
        p.writeTypedList(surfaces);
        p.writeString((String) field(oc, "mPhysicalCameraId"));
        p.writeInt(z(oc, "mIsMultiResolution") ? 1 : 0);
        int[] modes = new int[pixelModes == null ? 0 : pixelModes.size()];
        for (int k = 0; k < modes.length; k++) modes[k] = pixelModes.get(k);
        p.writeIntArray(modes);
        p.writeLong(l(oc, "mDynamicRangeProfile"));
        p.writeInt(-1);                 // colorSpace: unspecified
        p.writeLong(l(oc, "mStreamUseCase"));
        p.writeInt(i(oc, "mTimestampBase"));
        p.writeInt(mirror);
        int[] mirrors = new int[surfaces == null ? 0 : surfaces.size()];
        for (int k = 0; k < mirrors.length; k++) mirrors[k] = mirror;
        p.writeIntArray(mirrors);
        p.writeInt(0);                  // readoutTimestampEnabled
        p.writeInt(i(oc, "mConfiguredFormat"));
        p.writeInt(i(oc, "mConfiguredDataspace"));
        long usage = 0;
        if (deferred && surfaceType == 0) usage = 0x900;      // SurfaceView: HW_COMPOSER | HW_TEXTURE
        else if (deferred && surfaceType == 1) usage = 0x100; // SurfaceTexture: HW_TEXTURE
        p.writeLong(usage);
        Log.i(TAG, "OutputConfiguration for One UI 9: " + size + " type " + surfaceType + (deferred ? " deferred" : "")
                + ", " + mirrors.length + " surface(s), format 0x" + Integer.toHexString(i(oc, "mConfiguredFormat"))
                + ", group " + i(oc, "mSurfaceGroupId") + ", use case " + l(oc, "mStreamUseCase"));
    }

    /** One UI 9's SessionConfiguration.writeToParcel (not typed). */
    @SuppressWarnings("unchecked")
    static void writeSessionConfiguration(Parcel p, SessionConfiguration sc) {
        p.writeInt(sc.getSessionType());
        InputConfiguration in = sc.getInputConfiguration();
        if (in != null) {
            p.writeInt(in.getWidth());
            p.writeInt(in.getHeight());
            p.writeInt(in.getFormat());
            p.writeInt(in.isMultiResolution() ? 1 : 0);
        } else {
            p.writeInt(0);
            p.writeInt(0);
            p.writeInt(-1);
            p.writeInt(0);
        }
        List<OutputConfiguration> outs = sc.getOutputConfigurations();
        if (outs == null) {
            p.writeInt(-1);
        } else {
            p.writeInt(outs.size());
            for (OutputConfiguration oc : outs) {
                if (oc == null) {
                    p.writeInt(0);
                } else {
                    p.writeInt(1);
                    writeOutputConfiguration(p, oc);
                }
            }
        }
        p.writeInt(0);                  // no session parameters
    }

    // ---------------------------------------------------------------- metadata from the host

    private static final HashMap<Integer, Boolean> sKnownTag = new HashMap<>();
    private static Method sTypeFromTag;
    private static Method sReadBlob, sWriteBlob;

    private static synchronized boolean guestKnows(int tag, long vendorId) {
        if ((tag >>> 16) >= 0x8000) return true;   // vendor section: not type-checked
        Boolean k = sKnownTag.get(tag);
        if (k != null) return k;
        boolean known;
        try {
            if (sTypeFromTag == null) {
                sTypeFromTag = CameraMetadataNative.class.getDeclaredMethod("nativeGetTypeFromTag", int.class, long.class);
                sTypeFromTag.setAccessible(true);
            }
            sTypeFromTag.invoke(null, tag, vendorId);
            known = true;
        } catch (InvocationTargetException e) {
            known = false;
        } catch (Throwable t) {
            Log.w(TAG, "nativeGetTypeFromTag", t);
            known = true;
        }
        sKnownTag.put(tag, known);
        if (!known) Log.i(TAG, "metadata tag 0x" + Integer.toHexString(tag) + " is One UI 9's only: dropped");
        return known;
    }

    private static int u32(byte[] b, int o) {
        return (b[o] & 0xff) | (b[o + 1] & 0xff) << 8 | (b[o + 2] & 0xff) << 16 | (b[o + 3] & 0xff) << 24;
    }

    private static long u64(byte[] b, int o) {
        return (u32(b, o) & 0xffffffffL) | ((long) u32(b, o + 4)) << 32;
    }

    private static void put32(byte[] b, int o, int v) {
        b[o] = (byte) v;
        b[o + 1] = (byte) (v >> 8);
        b[o + 2] = (byte) (v >> 16);
        b[o + 3] = (byte) (v >> 24);
    }

    private static final int[] TYPE_SIZE = {1, 4, 4, 8, 8, 8};  // BYTE INT32 FLOAT INT64 DOUBLE RATIONAL
    private static final int HDR = 48, ENTRY = 16;

    /**
     * camera_metadata_t (bionic layout, version 1, 48-byte header, 16-byte entries) without the
     * tags Android 13 does not know. Returns the input when nothing is dropped.
     */
    static byte[] filterMetadata(byte[] b, int off) {
        if (b.length - off < HDR) return b;
        int count = u32(b, off + 12);
        int entriesStart = u32(b, off + 20);
        int dataStart = u32(b, off + 32);
        long vendorId = u64(b, off + 40);
        int drop = 0;
        for (int k = 0; k < count; k++) {
            if (!guestKnows(u32(b, off + entriesStart + k * ENTRY), vendorId)) drop++;
        }
        if (drop == 0) {
            if (off == 0) return b;
            byte[] c = new byte[b.length - off];
            System.arraycopy(b, off, c, 0, c.length);
            return c;
        }
        int keep = count - drop;
        int newDataStart = align(HDR + keep * ENTRY, 8);
        int dataLen = 0;
        for (int k = 0; k < count; k++) {
            int e = off + entriesStart + k * ENTRY;
            if (!guestKnows(u32(b, e), vendorId)) continue;
            int type = b[e + 12] & 0xff;
            int sz = type < TYPE_SIZE.length ? TYPE_SIZE[type] * u32(b, e + 4) : 0;
            if (sz > 4) dataLen = align(dataLen, 8) + sz;
        }
        dataLen = align(dataLen, 8);
        byte[] o = new byte[newDataStart + dataLen];
        System.arraycopy(b, off, o, 0, HDR);
        put32(o, 0, o.length);          // size
        put32(o, 12, keep);             // entry_count
        put32(o, 16, keep);             // entry_capacity
        put32(o, 20, HDR);              // entries_start
        put32(o, 24, dataLen);          // data_count
        put32(o, 28, dataLen);          // data_capacity
        put32(o, 32, newDataStart);     // data_start
        int w = 0, d = 0;
        for (int k = 0; k < count; k++) {
            int e = off + entriesStart + k * ENTRY;
            if (!guestKnows(u32(b, e), vendorId)) continue;
            int ne = HDR + w * ENTRY;
            System.arraycopy(b, e, o, ne, ENTRY);
            int type = b[e + 12] & 0xff;
            int sz = type < TYPE_SIZE.length ? TYPE_SIZE[type] * u32(b, e + 4) : 0;
            if (sz > 4) {
                d = align(d, 8);
                System.arraycopy(b, off + dataStart + u32(b, e + 8), o, newDataStart + d, sz);
                put32(o, ne + 8, d);
                d += sz;
            }
            w++;
        }
        return o;
    }

    private static int align(int v, int a) {
        return (v + a - 1) & -a;
    }

    private static byte[] readBlob(Parcel p) throws Exception {
        if (sReadBlob == null) sReadBlob = Parcel.class.getMethod("readBlob");
        return (byte[]) sReadBlob.invoke(p);
    }

    private static void writeBlob(Parcel p, byte[] b) throws Exception {
        if (sWriteBlob == null) sWriteBlob = Parcel.class.getMethod("writeBlob", byte[].class);
        sWriteBlob.invoke(p, (Object) b);
    }

    /** The guest's CameraMetadataNative from raw camera_metadata_t bytes. */
    static CameraMetadataNative metadataFromBytes(byte[] raw, int off) {
        Parcel q = Parcel.obtain();
        try {
            byte[] f = filterMetadata(raw, off);
            // Android 13's CameraMetadata::readFromParcel takes blob size - alignment (8) as the
            // metadata's size, as its writer pads the blob by that much (round 19: every metadata was
            // "Metadata size (21736) should be <= expected size (21728)").
            int size = u32(f, 0);
            byte[] padded = new byte[size + 8];
            System.arraycopy(f, 0, padded, 0, Math.min(size, f.length));
            writeBlob(q, padded);        // int32 blob size + blob
            q.writeInt(0);               // offset of the metadata in the blob
            q.setDataPosition(0);
            return CameraMetadataNative.CREATOR.createFromParcel(q);
        } catch (Exception e) {
            Log.e(TAG, "metadata from One UI 9 (" + raw.length + " bytes) not readable", e);
            return new CameraMetadataNative();
        } finally {
            q.recycle();
        }
    }

    /** CameraMetadataNative as One UI 9 writes it, after the typed-object marker. */
    static CameraMetadataNative readMetadataBody(Parcel p) throws Exception {
        int pos = p.dataPosition();
        int blobSize = p.readInt();
        if (blobSize == 0) return new CameraMetadataNative();
        p.setDataPosition(pos);
        byte[] blob = readBlob(p);
        int off = p.readInt();
        if (blob == null) throw new IllegalStateException("no metadata blob");
        return metadataFromBytes(blob, off);
    }

    static CameraMetadataNative readTypedMetadata(Parcel p) throws Exception {
        return p.readInt() == 0 ? null : readMetadataBody(p);
    }

    // ---------------------------------------------------------------- the result FMQ

    static final class Fmq {
        final long readPtr, writePtr, data, capacity;

        Fmq(long readPtr, long writePtr, long data, long capacity) {
            this.readPtr = readPtr;
            this.writePtr = writePtr;
            this.data = data;
            this.capacity = capacity;
        }

        private static Method sPeekLong, sPokeLong, sPeekBytes, sMmap;

        static void init() throws Exception {
            if (sPeekLong != null) return;
            Class<?> m = Class.forName("libcore.io.Memory");
            sPeekLong = m.getMethod("peekLong", long.class, boolean.class);
            sPokeLong = m.getMethod("pokeLong", long.class, long.class, boolean.class);
            sPeekBytes = m.getMethod("peekByteArray", long.class, byte[].class, int.class, int.class);
            sMmap = Class.forName("android.system.Os").getMethod("mmap", long.class, long.class, int.class, int.class,
                    FileDescriptor.class, long.class);
        }

        static long map(FileDescriptor fd, long offset, long extent) throws Exception {
            long page = 4096;
            long mapOff = offset & -page;
            long delta = offset - mapOff;
            long addr = (Long) sMmap.invoke(null, 0L, extent + delta, OsConstants.PROT_READ | OsConstants.PROT_WRITE,
                    OsConstants.MAP_SHARED, fd, mapOff);
            return addr + delta;
        }

        synchronized byte[] read(long n) throws Exception {
            long w = (Long) sPeekLong.invoke(null, writePtr, false);
            long r = (Long) sPeekLong.invoke(null, readPtr, false);
            if (w - r < n || n <= 0 || n > capacity) {
                Log.w(TAG, "result FMQ: " + n + " bytes asked, " + (w - r) + " there (read " + r + ", write " + w + ")");
                return null;
            }
            byte[] out = new byte[(int) n];
            long at = r % capacity;
            int first = (int) Math.min(n, capacity - at);
            sPeekBytes.invoke(null, data + at, out, 0, first);
            if (first < n) sPeekBytes.invoke(null, data, out, first, (int) n - first);
            sPokeLong.invoke(null, readPtr, r + n, false);
            return out;
        }

        /** MQDescriptor (One UI 9's AIDL layout) after the typed-object marker. */
        static Fmq parse(Parcel p) throws Exception {
            init();
            int start = p.dataPosition();
            int size = p.readInt();
            int n = p.readInt();
            int[] fdIndex = new int[Math.max(n, 0)];
            int[] offset = new int[fdIndex.length];
            long[] extent = new long[fdIndex.length];
            for (int k = 0; k < fdIndex.length; k++) {
                if (p.readInt() == 0) continue;
                int gs = p.dataPosition();
                int gsz = p.readInt();
                fdIndex[k] = p.readInt();
                offset[k] = p.readInt();
                extent[k] = p.readLong();
                p.setDataPosition(gs + gsz);
            }
            ParcelFileDescriptor[] fds = new ParcelFileDescriptor[0];
            if (p.readInt() != 0) {
                int hs = p.dataPosition();
                int hsz = p.readInt();
                int nf = p.readInt();
                fds = new ParcelFileDescriptor[Math.max(nf, 0)];
                for (int k = 0; k < fds.length; k++) {
                    if (p.readInt() != 0) fds[k] = ParcelFileDescriptor.CREATOR.createFromParcel(p);
                }
                p.createIntArray();
                p.setDataPosition(hs + hsz);
            }
            int quantum = p.readInt();
            int flags = p.readInt();
            p.setDataPosition(start + size);
            if (fdIndex.length < 3 || quantum != 1) {
                throw new IllegalStateException("MQDescriptor: " + fdIndex.length + " grantors, quantum " + quantum);
            }
            long rp = map(fds[fdIndex[0]].getFileDescriptor(), offset[0], extent[0]);
            long wp = map(fds[fdIndex[1]].getFileDescriptor(), offset[1], extent[1]);
            long dp = map(fds[fdIndex[2]].getFileDescriptor(), offset[2], extent[2]);
            Log.i(TAG, "result FMQ mapped: " + extent[2] + " bytes, flags " + flags + ", " + fds.length + " fd(s)");
            return new Fmq(rp, wp, dp, extent[2]);
        }
    }

    private static final WeakHashMap<IBinder, Fmq> sFmq = new WeakHashMap<>();

    private static Fmq fmqFor(IBinder callbacks) {
        synchronized (sFmq) {
            return sFmq.get(callbacks);
        }
    }

    /** CameraMetadataInfo (union: 0 fmqSize long, 1 metadata typed CameraMetadataNative), not typed. */
    static CameraMetadataNative readMetadataInfo(Parcel p, IBinder callbacks) throws Exception {
        int tag = p.readInt();
        if (tag == 1) return readTypedMetadata(p);
        if (tag != 0) throw new IllegalStateException("CameraMetadataInfo tag " + tag);
        long n = p.readLong();
        Fmq q = fmqFor(callbacks);
        if (q == null) {
            logOnce("nofmq", "result metadata in an FMQ the guest has not mapped (" + n + " bytes): result dropped");
            return null;
        }
        byte[] raw = q.read(n);
        return raw == null ? null : metadataFromBytes(raw, 0);
    }

    /** CaptureResultExtras as One UI 9 writes it, typed: the guest's twelve fields, then its tail skipped. */
    static CaptureResultExtras readExtras(Parcel p) {
        if (p.readInt() == 0) return null;
        CaptureResultExtras e = CaptureResultExtras.CREATOR.createFromParcel(p);
        p.readInt();                     // hasReadoutTimestamp
        p.readLong();                    // readoutTimestamp
        int n = p.readInt();             // multiResConcurrentReadersStartInfo[]
        for (int k = 0; k < n; k++) {
            if (p.readInt() == 0) continue;
            int s = p.dataPosition();
            p.setDataPosition(s + p.readInt());
        }
        return e;
    }

    private static final HashMap<String, Integer> sOnce = new HashMap<>();

    static void logOnce(String key, String msg) {
        int n;
        synchronized (sOnce) {
            Integer c = sOnce.get(key);
            n = c == null ? 1 : c + 1;
            sOnce.put(key, n);
        }
        if (n <= 3 || n == 10 || n == 100 || n % 1000 == 0) Log.w(TAG, msg + " (" + n + ")");
    }

    private static void check(Parcel reply) {
        reply.readException();
    }

    /** A reply One UI 9 wrote that the guest cannot read: logged, and a RemoteException for the caller. */
    static RemoteException unreadable(String what, Throwable t) {
        Log.e(TAG, what + ": One UI 9's reply not readable", t);
        RemoteException e = new RemoteException("OneOS: " + what + ": One UI 9's reply not readable: " + t);
        e.initCause(t);
        return e;
    }

    private static Parcel svc() {
        Parcel d = Parcel.obtain();
        d.writeInterfaceToken(SVC);
        return d;
    }

    private static Parcel dev() {
        Parcel d = Parcel.obtain();
        d.writeInterfaceToken(DEV);
        return d;
    }

    // ---------------------------------------------------------------- ICameraService (outbound)

    public static int svcGetNumberOfCameras(IInterface self, int type) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeInt(type);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_GET_NUMBER_OF_CAMERAS, d, r, 0);
            check(r);
            int n = r.readInt();
            Log.i(TAG, "getNumberOfCameras(" + type + ") = " + n);
            return n;
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static CameraInfo svcGetCameraInfo(IInterface self, int cameraId) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeInt(cameraId);
            writeCompat(d);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_GET_CAMERA_INFO, d, r, 0);
            check(r);
            return r.readInt() != 0 ? CameraInfo.CREATOR.createFromParcel(r) : null;
        } catch (RuntimeException e) {
            throw unreadable("getCameraInfo", e);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static ICamera svcConnect(IInterface self, ICameraClient client, int cameraId, String opPackageName,
            int clientUid, int clientPid, int targetSdkVersion) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeStrongBinder(client == null ? null : client.asBinder());
            d.writeInt(cameraId);
            d.writeInt(targetSdkVersion);
            writeCompat(d);
            d.writeInt(0);               // forceSlowJpegMode
            writeAttribution(d, opPackageName, null, clientUid, clientPid);
            d.writeInt(0);               // devicePolicy
            remote(self).transact(S_CONNECT, d, r, 0);
            check(r);
            Log.i(TAG, "connect (API 1) camera " + cameraId + " for " + opPackageName + ": ok");
            return ICamera.Stub.asInterface(r.readStrongBinder());
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static ICameraDeviceUser svcConnectDevice(IInterface self, ICameraDeviceCallbacks callbacks, String cameraId,
            String opPackageName, String featureId, int clientUid, int oomScoreOffset, int targetSdkVersion)
            throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        IBinder device;
        try {
            d.writeStrongBinder(callbacks == null ? null : callbacks.asBinder());
            d.writeString(cameraId);
            d.writeInt(oomScoreOffset);
            d.writeInt(targetSdkVersion);
            writeCompat(d);
            writeAttribution(d, opPackageName, featureId, clientUid, USE_CALLING_PID);
            d.writeInt(0);               // devicePolicy
            d.writeInt(0);               // sharedMode
            Log.i(TAG, "connectDevice camera " + cameraId + " for " + opPackageName + " (uid " + clientUid
                    + ", target SDK " + targetSdkVersion + ")");
            remote(self).transact(S_CONNECT_DEVICE, d, r, 0);
            check(r);
            device = r.readStrongBinder();
        } catch (RuntimeException e) {
            Log.w(TAG, "connectDevice camera " + cameraId + ": " + e);
            throw e;
        } finally {
            r.recycle();
            d.recycle();
        }
        if (device != null && callbacks != null) {
            Parcel qd = dev(), qr = Parcel.obtain();
            try {
                device.transact(D_GET_RESULT_QUEUE, qd, qr, 0);
                check(qr);
                if (qr.readInt() != 0) {
                    Fmq q = Fmq.parse(qr);
                    synchronized (sFmq) {
                        sFmq.put(callbacks.asBinder(), q);
                    }
                } else {
                    Log.i(TAG, "camera " + cameraId + ": no result FMQ (metadata comes inline)");
                }
            } catch (Throwable t) {
                Log.e(TAG, "camera " + cameraId + ": result FMQ not mapped; FMQ results will be dropped", t);
            } finally {
                qr.recycle();
                qd.recycle();
            }
        }
        Log.i(TAG, "connectDevice camera " + cameraId + ": " + (device != null ? "connected" : "null"));
        return ICameraDeviceUser.Stub.asInterface(device);
    }

    public static CameraStatus[] svcAddListener(IInterface self, ICameraServiceListener listener) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeStrongBinder(listener == null ? null : listener.asBinder());
            remote(self).transact(S_ADD_LISTENER, d, r, 0);
            check(r);
            int n = r.readInt();
            if (n < 0) return null;
            ArrayList<CameraStatus> out = new ArrayList<>();
            StringBuilder sb = new StringBuilder();
            for (int k = 0; k < n; k++) {
                if (r.readInt() == 0) continue;
                CameraStatus s = CameraStatus.CREATOR.createFromParcel(r);
                int deviceId = r.readInt();
                if (deviceId != 0) continue;
                out.add(s);
                sb.append(' ').append(field(s, "cameraId")).append(':').append(field(s, "status"));
            }
            Log.i(TAG, "addListener: " + out.size() + " camera(s)" + sb);
            return out.toArray(new CameraStatus[0]);
        } catch (RemoteException e) {
            throw e;
        } catch (RuntimeException e) {
            throw unreadable("addListener", e);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    /** ConcurrentCameraIdCombination[]: One UI 9 writes (id, deviceId) pairs; the guest reads ids. */
    public static ConcurrentCameraIdCombination[] svcGetConcurrentCameraIds(IInterface self) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain(), q = Parcel.obtain();
        try {
            remote(self).transact(S_GET_CONCURRENT_IDS, d, r, 0);
            check(r);
            int n = r.readInt();
            if (n < 0) return null;
            ArrayList<ConcurrentCameraIdCombination> out = new ArrayList<>();
            StringBuilder sb = new StringBuilder();
            for (int k = 0; k < n; k++) {
                if (r.readInt() == 0) continue;
                int m = r.readInt();
                ArrayList<String> ids = new ArrayList<>();
                for (int j = 0; j < m; j++) {
                    String id = r.readString();
                    if (r.readInt() == 0) ids.add(id);
                }
                q.setDataSize(0);
                q.setDataPosition(0);
                q.writeInt(ids.size());
                for (String id : ids) q.writeString(id);
                q.setDataPosition(0);
                out.add(ConcurrentCameraIdCombination.CREATOR.createFromParcel(q));
                sb.append(' ').append(ids);
            }
            Log.i(TAG, "getConcurrentCameraIds: " + out.size() + " combination(s)" + sb);
            return out.toArray(new ConcurrentCameraIdCombination[0]);
        } catch (RemoteException e) {
            throw e;
        } catch (RuntimeException e) {
            throw unreadable("getConcurrentCameraIds", e);
        } finally {
            q.recycle();
            r.recycle();
            d.recycle();
        }
    }

    public static boolean svcIsConcurrentSessionConfigurationSupported(IInterface self,
            CameraIdAndSessionConfiguration[] configs, int targetSdkVersion) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            if (configs == null) {
                d.writeInt(-1);
            } else {
                d.writeInt(configs.length);
                for (CameraIdAndSessionConfiguration c : configs) {
                    if (c == null) {
                        d.writeInt(0);
                        continue;
                    }
                    d.writeInt(1);
                    d.writeString(c.getCameraId());
                    writeSessionConfiguration(d, c.getSessionConfiguration());
                }
            }
            d.writeInt(targetSdkVersion);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_IS_CONCURRENT, d, r, 0);
            check(r);
            return r.readInt() != 0;
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static CameraMetadataNative svcGetCameraCharacteristics(IInterface self, String cameraId, int targetSdkVersion)
            throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeString(cameraId);
            d.writeInt(targetSdkVersion);
            writeCompat(d);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_GET_CHARACTERISTICS, d, r, 0);
            check(r);
            CameraMetadataNative m = readTypedMetadata(r);
            Log.i(TAG, "getCameraCharacteristics(" + cameraId + "): " + (m == null ? "null" : "read"));
            return m;
        } catch (RemoteException e) {
            throw e;
        } catch (Exception e) {
            throw unreadable("getCameraCharacteristics(" + cameraId + ")", e);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static boolean svcSupportsCameraApi(IInterface self, String cameraId, int apiVersion) {
        // Gone from One UI 9's ICameraService; every camera on it is a HAL3 device (API 1 and 2).
        return true;
    }

    public static void svcSetTorchMode(IInterface self, String cameraId, boolean enabled, IBinder clientBinder)
            throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeString(cameraId);
            d.writeInt(enabled ? 1 : 0);
            d.writeStrongBinder(clientBinder);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_SET_TORCH_MODE, d, r, 0);
            check(r);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static void svcTurnOnTorchWithStrengthLevel(IInterface self, String cameraId, int level, IBinder clientBinder)
            throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeString(cameraId);
            d.writeInt(level);
            d.writeStrongBinder(clientBinder);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_TORCH_STRENGTH_ON, d, r, 0);
            check(r);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static int svcGetTorchStrengthLevel(IInterface self, String cameraId) throws RemoteException {
        Parcel d = svc(), r = Parcel.obtain();
        try {
            d.writeString(cameraId);
            writeAttribution(d);
            d.writeInt(0);
            remote(self).transact(S_GET_TORCH_STRENGTH, d, r, 0);
            check(r);
            return r.readInt();
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    // ---------------------------------------------------------------- ICameraDeviceUser (outbound)

    public static int devCreateStream(IInterface self, OutputConfiguration oc) throws RemoteException {
        Parcel d = dev(), r = Parcel.obtain();
        try {
            if (oc == null) {
                d.writeInt(0);
            } else {
                d.writeInt(1);
                writeOutputConfiguration(d, oc);
            }
            remote(self).transact(D_CREATE_STREAM, d, r, 0);
            check(r);
            int id = r.readInt();
            Log.i(TAG, "createStream: stream " + id);
            return id;
        } catch (RuntimeException e) {
            Log.w(TAG, "createStream: " + e);
            throw e;
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    private static void devOutput(IInterface self, int code, int streamId, OutputConfiguration oc) throws RemoteException {
        Parcel d = dev(), r = Parcel.obtain();
        try {
            d.writeInt(streamId);
            if (oc == null) {
                d.writeInt(0);
            } else {
                d.writeInt(1);
                writeOutputConfiguration(d, oc);
            }
            remote(self).transact(code, d, r, 0);
            check(r);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static void devUpdateOutputConfiguration(IInterface self, int streamId, OutputConfiguration oc)
            throws RemoteException {
        devOutput(self, D_UPDATE_OUTPUT, streamId, oc);
    }

    public static void devFinalizeOutputConfigurations(IInterface self, int streamId, OutputConfiguration oc)
            throws RemoteException {
        devOutput(self, D_FINALIZE_OUTPUT, streamId, oc);
    }

    public static boolean devIsSessionConfigurationSupported(IInterface self, SessionConfiguration sc)
            throws RemoteException {
        Parcel d = dev(), r = Parcel.obtain();
        try {
            if (sc == null) {
                d.writeInt(0);
            } else {
                d.writeInt(1);
                writeSessionConfiguration(d, sc);
            }
            remote(self).transact(D_IS_SESSION_SUPPORTED, d, r, 0);
            check(r);
            return r.readInt() != 0;
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    private static CameraMetadataNative devMetadata(IInterface self, int code, Integer arg) throws RemoteException {
        Parcel d = dev(), r = Parcel.obtain();
        try {
            if (arg != null) d.writeInt(arg);
            remote(self).transact(code, d, r, 0);
            check(r);
            return readTypedMetadata(r);
        } catch (RemoteException e) {
            throw e;
        } catch (Exception e) {
            throw unreadable("ICameraDeviceUser code " + code, e);
        } finally {
            r.recycle();
            d.recycle();
        }
    }

    public static CameraMetadataNative devCreateDefaultRequest(IInterface self, int templateId) throws RemoteException {
        CameraMetadataNative m = devMetadata(self, D_CREATE_DEFAULT_REQUEST, templateId);
        Log.i(TAG, "createDefaultRequest(" + templateId + "): " + (m == null ? "null" : "read"));
        return m;
    }

    public static CameraMetadataNative devGetCameraInfo(IInterface self) throws RemoteException {
        return devMetadata(self, D_GET_CAMERA_INFO, null);
    }

    // ---------------------------------------------------------------- inbound (host -> guest)

    /** ICameraDeviceCallbacks$Stub.onTransact entry: >= 0 go on with that code, -1 false, -2 true. */
    public static int callbacksIn(ICameraDeviceCallbacks cb, int code, Parcel data, Parcel reply, int flags) {
        if (code < 1 || code > FIRST_SYSTEM) return code;
        try {
            data.enforceInterface(CB);
            switch (code) {
                case C_DEVICE_ERROR: {
                    int err = data.readInt();
                    CaptureResultExtras e = readExtras(data);
                    Log.w(TAG, "onDeviceError " + err);
                    cb.onDeviceError(err, e);
                    return -2;
                }
                case C_DEVICE_IDLE:
                    cb.onDeviceIdle();
                    return -2;
                case C_CAPTURE_STARTED: {
                    CaptureResultExtras e = readExtras(data);
                    cb.onCaptureStarted(e, data.readLong());
                    return -2;
                }
                case C_RESULT: {
                    IBinder me = cb.asBinder();
                    CameraMetadataNative m = data.readInt() != 0 ? readMetadataInfo(data, me) : null;
                    CaptureResultExtras e = readExtras(data);
                    int n = data.readInt();
                    ArrayList<PhysicalCaptureResultInfo> phys = new ArrayList<>();
                    for (int k = 0; k < n; k++) {
                        if (data.readInt() == 0) continue;
                        String id = data.readString();
                        CameraMetadataNative pm = readMetadataInfo(data, me);
                        if (pm != null) phys.add(new PhysicalCaptureResultInfo(id, pm));
                    }
                    if (m == null) return -2;
                    logOnce("result", "first results reach the guest");
                    cb.onResultReceived(m, e, phys.toArray(new PhysicalCaptureResultInfo[0]));
                    return -2;
                }
                case C_PREPARED:
                    cb.onPrepared(data.readInt());
                    return -2;
                case C_REPEATING_ERROR: {
                    long last = data.readLong();
                    cb.onRepeatingRequestError(last, data.readInt());
                    return -2;
                }
                case C_QUEUE_EMPTY:
                    cb.onRequestQueueEmpty();
                    return -2;
                case C_SHARED_PRIORITY:
                    return -2;
                default:
                    logOnce("cb" + code, "ICameraDeviceCallbacks code " + code + " from One UI 9: ignored");
                    return -1;
            }
        } catch (Throwable t) {
            Log.e(TAG, "ICameraDeviceCallbacks code " + code, t);
            return -2;
        }
    }

    /** ICameraServiceListener$Stub.onTransact entry: >= 0 go on with that code, -1 false, -2 true. */
    public static int listenerIn(ICameraServiceListener l, int code, Parcel data, Parcel reply, int flags) {
        if (code < 1 || code > FIRST_SYSTEM) return code;
        try {
            data.enforceInterface(LS);
            switch (code) {
                case L_STATUS: {
                    int s = data.readInt();
                    String id = data.readString();
                    if (data.readInt() == 0) l.onStatusChanged(s, id);
                    return -2;
                }
                case L_PHYSICAL_STATUS: {
                    int s = data.readInt();
                    String id = data.readString();
                    String phys = data.readString();
                    if (data.readInt() == 0) l.onPhysicalCameraStatusChanged(s, id, phys);
                    return -2;
                }
                case L_TORCH_STATUS: {
                    int s = data.readInt();
                    String id = data.readString();
                    if (data.readInt() == 0) l.onTorchStatusChanged(s, id);
                    return -2;
                }
                case L_TORCH_STRENGTH: {
                    String id = data.readString();
                    int level = data.readInt();
                    if (data.readInt() == 0) l.onTorchStrengthLevelChanged(id, level);
                    return -2;
                }
                case L_ACCESS_PRIORITIES:
                    l.onCameraAccessPrioritiesChanged();
                    return -2;
                case L_OPENED: {
                    String id = data.readString();
                    String pkg = data.readString();
                    if (data.readInt() == 0) l.onCameraOpened(id, pkg);
                    return -2;
                }
                case L_OPENED_SHARED:
                    return -2;
                case L_CLOSED: {
                    String id = data.readString();
                    if (data.readInt() == 0) l.onCameraClosed(id);
                    return -2;
                }
                case L_DEVICE_STATE: {
                    String id = data.readString();
                    int a = data.readInt(), b = data.readInt();
                    String c = data.readString();
                    int e = data.readInt(), f = data.readInt();
                    l.onCameraDeviceStateChanged(id, a, b, c, e, f);
                    return -2;
                }
                default:
                    logOnce("ls" + code, "ICameraServiceListener code " + code + " from One UI 9: ignored");
                    return -1;
            }
        } catch (Throwable t) {
            Log.e(TAG, "ICameraServiceListener code " + code, t);
            return -2;
        }
    }
}
