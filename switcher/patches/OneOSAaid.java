import android.content.pm.PackageInfo;
import android.os.*;
import java.io.File;
import java.lang.reflect.Method;

/**
 * Key attestation application ids for One UI 9's keystore2, from an Android 13 guest (oneos-oneui51 round 29).
 *
 * The guest uses One UI 9's (Android 17) keystore2. To attest a key, keystore2 asks the service
 * "sec_key_att_app_id_provider" which app the calling uid is, through the interface
 * android.security.keystore.IKeyAttestationApplicationIdProvider (Android 14 and later). Android 13's system_server
 * registers that name with its own android.security.keymaster.IKeyAttestationApplicationIdProvider, so every
 * attestation in the guest failed ("Binder invocation to an incorrect interface", "get_aaid returned status 27"):
 * no hardware-backed key certificate for any app, and Play Integrity failed every verdict (TIDAL: "You have been
 * blocked" at sign-in; Samsung's own attestation for its apps too).
 *
 * This registers the name with the Android 14+ interface and answers it as AOSP's
 * KeyAttestationApplicationIdProviderService does: the packages of the uid, each with its long version code and
 * the raw bytes of each signing certificate (Signature.toByteArray()). Parcel layout of the AIDL parcelables:
 * KeyAttestationApplicationId { KeyAttestationPackageInfo[] packageInfos }, KeyAttestationPackageInfo
 * { String packageName; long versionCode; Signature[] signatures }, Signature { byte[] data }.
 * Registered again whenever the name answers with another interface (the guest system_server registering its
 * own after a restart). Exits with the guest system_server given as args[0]. Runs as root through app_process.
 */
public final class OneOSAaid {
 private static final String NAME = "sec_key_att_app_id_provider";
 private static final String DESC = "android.security.keystore.IKeyAttestationApplicationIdProvider";
 private static final int ERROR_GET_ATTESTATION_APPLICATION_ID_FAILED = 1;
 private static final int GET_SIGNATURES = 0x40;

 private static Object pm;

 // android.os.ServiceSpecificException is not in the SDK's android.jar.
 private static Exception sse(int code, String msg) {
  try { return (Exception) Class.forName("android.os.ServiceSpecificException").getConstructor(int.class, String.class).newInstance(code, msg); }
  catch (Throwable t) { return new IllegalStateException(msg); }
 }
 private static Method getPackagesForUid, getPackageInfo;

 // AIDL parcelable framing: an int32 size (including itself) before the fields.
 private static int begin(Parcel p) { int start = p.dataPosition(); p.writeInt(0); return start; }
 private static void end(Parcel p, int start) {
  int endPos = p.dataPosition();
  p.setDataPosition(start); p.writeInt(endPos - start); p.setDataPosition(endPos);
 }

 private static void answer(int uid, Parcel reply) throws Exception {
  // Taken at the first request: this starts with the guest's system_server, before its package service.
  if (pm == null) {
   Object b = Class.forName("android.os.ServiceManager").getMethod("waitForService", String.class).invoke(null, "package");
   pm = Class.forName("android.content.pm.IPackageManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
  }
  String[] pkgs = (String[]) getPackagesForUid.invoke(pm, uid);
  if (pkgs == null || pkgs.length == 0) {
   reply.writeException(sse(ERROR_GET_ATTESTATION_APPLICATION_ID_FAILED, "No package for uid: " + uid));
   return;
  }
  PackageInfo[] infos = new PackageInfo[pkgs.length];
  for (int i = 0; i < pkgs.length; i++) {
   infos[i] = (PackageInfo) getPackageInfo.invoke(pm, pkgs[i], (long) GET_SIGNATURES, uid / 100000);
   if (infos[i] == null) {
    reply.writeException(new RemoteException("NameNotFoundException: " + pkgs[i]));
    return;
   }
  }
  reply.writeNoException();
  reply.writeInt(1);                         // non-null return value
  int app = begin(reply);                    // KeyAttestationApplicationId
  reply.writeInt(infos.length);              // packageInfos[]
  for (PackageInfo pi : infos) {
   reply.writeInt(1);                         // element present
   int pki = begin(reply);                    // KeyAttestationPackageInfo
   reply.writeString(pi.packageName);
   reply.writeLong(pi.getLongVersionCode());
   android.content.pm.Signature[] sigs = pi.signatures;
   if (sigs == null) { reply.writeInt(-1); } else {
    reply.writeInt(sigs.length);              // signatures[]
    for (android.content.pm.Signature s : sigs) {
     reply.writeInt(1);
     int sg = begin(reply);                   // Signature
     reply.writeByteArray(s.toByteArray());
     end(reply, sg);
    }
   }
   end(reply, pki);
  }
  end(reply, app);
 }

 public static void main(String[] args) throws Exception {
  final int guest = Integer.parseInt(args[0]);
  Looper.prepareMainLooper();
  Class<?> ipm = Class.forName("android.content.pm.IPackageManager");
  getPackagesForUid = ipm.getMethod("getPackagesForUid", int.class);
  getPackageInfo = ipm.getMethod("getPackageInfo", String.class, long.class, int.class);

  final Binder b = new Binder() {
   @Override protected boolean onTransact(int code, Parcel data, Parcel reply, int flags) throws RemoteException {
    if (code != IBinder.FIRST_CALL_TRANSACTION) return super.onTransact(code, data, reply, flags);
    data.enforceInterface(DESC);
    int uid = data.readInt();
    int caller = Binder.getCallingUid();
    if (caller != 1017 && caller != 0 && caller != 1000) {   // keystore (and root/system for tests)
     reply.writeException(new SecurityException("This service can only be used by Keystore"));
     return true;
    }
    long id = Binder.clearCallingIdentity();
    try {
     answer(uid, reply);
    } catch (Throwable t) {
     reply.setDataPosition(0); reply.setDataSize(0);
     reply.writeException(sse(ERROR_GET_ATTESTATION_APPLICATION_ID_FAILED, String.valueOf(t)));
    } finally {
     Binder.restoreCallingIdentity(id);
    }
    return true;
   }
  };
  b.attachInterface(null, DESC);

  final Class<?> sm = Class.forName("android.os.ServiceManager");
  final Method add = sm.getMethod("addService", String.class, IBinder.class, boolean.class, int.class);
  final Method check = sm.getMethod("checkService", String.class);
  final Runnable ensure = new Runnable() { public void run() {
   try {
    IBinder cur = (IBinder) check.invoke(null, NAME);
    String d = null;
    if (cur == b) d = DESC; else if (cur != null) { try { d = cur.getInterfaceDescriptor(); } catch (Throwable t) { d = null; } }
    if (!DESC.equals(d)) {
     add.invoke(null, NAME, b, Boolean.FALSE, Integer.valueOf(1));
     System.out.println("REGISTERED " + NAME + " (was " + d + ") at " + SystemClock.elapsedRealtime());
     System.out.flush();
    }
   } catch (Throwable t) {
    System.out.println("register failed: " + t);
    System.out.flush();
   }
  } };
  ensure.run();
  final long t0 = SystemClock.elapsedRealtime();
  final Handler h = new Handler(Looper.myLooper());
  h.postDelayed(new Runnable() { public void run() {
   if (!new File("/proc/" + guest).exists()) { System.out.println("EXIT guest " + guest + " gone"); System.out.flush(); System.exit(0); }
   ensure.run();
   h.postDelayed(this, SystemClock.elapsedRealtime() - t0 < 180000 ? 1000 : 10000);
  } }, 1000);
  Looper.loop();
 }
}
