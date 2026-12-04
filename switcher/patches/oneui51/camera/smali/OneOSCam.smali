.class public final Lcom/android/internal/oneos/OneOSCam;
.super Ljava/lang/Object;
.source "OneOSCam.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/oneos/OneOSCam$Fmq;
    }
.end annotation


# static fields
.field static final CB:Ljava/lang/String; = "android.hardware.camera2.ICameraDeviceCallbacks"

.field static final C_CAPTURE_STARTED:I = 0x3

.field static final C_DEVICE_ERROR:I = 0x1

.field static final C_DEVICE_IDLE:I = 0x2

.field static final C_PREPARED:I = 0x5

.field static final C_QUEUE_EMPTY:I = 0x7

.field static final C_REPEATING_ERROR:I = 0x6

.field static final C_RESULT:I = 0x4

.field static final C_SHARED_PRIORITY:I = 0x8

.field static final DEV:Ljava/lang/String; = "android.hardware.camera2.ICameraDeviceUser"

.field static final D_CREATE_DEFAULT_REQUEST:I = 0xf

.field static final D_CREATE_STREAM:I = 0xb

.field static final D_FINALIZE_OUTPUT:I = 0x17

.field static final D_GET_CAMERA_INFO:I = 0x10

.field static final D_GET_RESULT_QUEUE:I = 0x18

.field static final D_IS_SESSION_SUPPORTED:I = 0x8

.field static final D_UPDATE_OUTPUT:I = 0x16

.field private static final ENTRY:I = 0x10

.field private static final FIRST_SYSTEM:I = 0xffffff

.field private static final HDR:I = 0x30

.field static final LS:Ljava/lang/String; = "android.hardware.ICameraServiceListener"

.field static final L_ACCESS_PRIORITIES:I = 0x5

.field static final L_CLOSED:I = 0x8

.field static final L_DEVICE_STATE:I = 0x9

.field static final L_OPENED:I = 0x6

.field static final L_OPENED_SHARED:I = 0x7

.field static final L_PHYSICAL_STATUS:I = 0x2

.field static final L_STATUS:I = 0x1

.field static final L_TORCH_STATUS:I = 0x3

.field static final L_TORCH_STRENGTH:I = 0x4

.field static final SVC:Ljava/lang/String; = "android.hardware.ICameraService"

.field static final S_ADD_LISTENER:I = 0x5

.field static final S_CONNECT:I = 0x3

.field static final S_CONNECT_DEVICE:I = 0x4

.field static final S_GET_CAMERA_INFO:I = 0x2

.field static final S_GET_CHARACTERISTICS:I = 0xa

.field static final S_GET_NUMBER_OF_CAMERAS:I = 0x1

.field static final S_GET_TORCH_STRENGTH:I = 0x12

.field static final S_IS_CONCURRENT:I = 0x7

.field static final S_SET_TORCH_MODE:I = 0x10

.field static final S_TORCH_STRENGTH_ON:I = 0x11

.field private static final TAG:Ljava/lang/String; = "OneOSCam"

.field private static final TYPE_SIZE:[I

.field private static final USE_CALLING_PID:I = -0x1

.field private static final USE_CALLING_UID:I = -0x1

.field private static sFallbackToken:Landroid/os/IBinder;

.field private static final sFields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final sFmq:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/internal/oneos/OneOSCam$Fmq;",
            ">;"
        }
    .end annotation
.end field

.field private static final sKnownTag:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final sOnce:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sReadBlob:Ljava/lang/reflect/Method;

.field private static sTypeFromTag:Ljava/lang/reflect/Method;

.field private static sWriteBlob:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 150
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->sFields:Ljava/util/Map;

    .line 260
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->sKnownTag:Ljava/util/HashMap;

    const/4 v0, 0x6

    .line 302
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->TYPE_SIZE:[I

    .line 504
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->sFmq:Ljava/util/WeakHashMap;

    .line 542
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->sOnce:Ljava/util/HashMap;

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x4
        0x4
        0x8
        0x8
        0x8
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static align(II)I
    .locals 0

    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    neg-int p1, p1

    and-int/2addr p0, p1

    return p0
.end method

.method public static callbacksIn(Landroid/hardware/camera2/ICameraDeviceCallbacks;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 11

    .line 913
    const-string p3, "OneOSCam"

    .line 0
    const-string p4, "ICameraDeviceCallbacks code "

    const-string v0, "onDeviceError "

    const-string v1, "cb"

    const/4 v2, 0x1

    if-lt p1, v2, :cond_6

    const v2, 0xffffff

    if-le p1, v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v2, -0x2

    .line 915
    :try_start_0
    const-string v3, "android.hardware.camera2.ICameraDeviceCallbacks"

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_0

    .line 963
    new-instance p0, Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :pswitch_0
    return v2

    .line 958
    :pswitch_1
    invoke-interface {p0}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onRequestQueueEmpty()V

    return v2

    .line 953
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 954
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    invoke-interface {p0, v0, v1, p2}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onRepeatingRequestError(JI)V

    return v2

    .line 950
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    invoke-interface {p0, p2}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onPrepared(I)V

    return v2

    .line 933
    :pswitch_4
    invoke-interface {p0}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 934
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p2, v0}, Lcom/android/internal/oneos/OneOSCam;->readMetadataInfo(Landroid/os/Parcel;Landroid/os/IBinder;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 935
    :goto_0
    invoke-static {p2}, Lcom/android/internal/oneos/OneOSCam;->readExtras(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CaptureResultExtras;

    move-result-object v3

    .line 936
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 937
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    move v7, v6

    :goto_1
    if-ge v7, v4, :cond_4

    .line 939
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    if-nez v8, :cond_2

    goto :goto_2

    .line 940
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v8

    .line 941
    invoke-static {p2, v0}, Lcom/android/internal/oneos/OneOSCam;->readMetadataInfo(Landroid/os/Parcel;Landroid/os/IBinder;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object v9

    if-eqz v9, :cond_3

    .line 942
    new-instance v10, Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;

    invoke-direct {v10, v8, v9}, Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;-><init>(Ljava/lang/String;Landroid/hardware/camera2/impl/CameraMetadataNative;)V

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    if-nez v1, :cond_5

    return v2

    .line 945
    :cond_5
    const-string p2, "result"

    const-string v0, "first results reach the guest"

    invoke-static {p2, v0}, Lcom/android/internal/oneos/OneOSCam;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    .line 946
    new-array p2, v6, [Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;

    invoke-virtual {v5, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;

    invoke-interface {p0, v1, v3, p2}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onResultReceived(Landroid/hardware/camera2/impl/CameraMetadataNative;Landroid/hardware/camera2/impl/CaptureResultExtras;[Landroid/hardware/camera2/impl/PhysicalCaptureResultInfo;)V

    return v2

    .line 928
    :pswitch_5
    invoke-static {p2}, Lcom/android/internal/oneos/OneOSCam;->readExtras(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CaptureResultExtras;

    move-result-object v0

    .line 929
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    invoke-interface {p0, v0, v3, v4}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onCaptureStarted(Landroid/hardware/camera2/impl/CaptureResultExtras;J)V

    return v2

    .line 925
    :pswitch_6
    invoke-interface {p0}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onDeviceIdle()V

    return v2

    .line 918
    :pswitch_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 919
    invoke-static {p2}, Lcom/android/internal/oneos/OneOSCam;->readExtras(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CaptureResultExtras;

    move-result-object p2

    .line 920
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    invoke-interface {p0, v1, p2}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->onDeviceError(ILandroid/hardware/camera2/impl/CaptureResultExtras;)V

    return v2

    .line 963
    :goto_3
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " from One UI 9: ignored"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/android/internal/oneos/OneOSCam;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, -0x1

    return p0

    :catchall_0
    move-exception p0

    .line 967
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2

    :cond_6
    :goto_4
    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static check(Landroid/os/Parcel;)V
    .locals 0

    .line 555
    invoke-virtual {p0}, Landroid/os/Parcel;->readException()V

    return-void
.end method

.method private static currentPackage()Ljava/lang/String;
    .locals 3

    .line 87
    const-string v0, "currentOpPackageName"

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 88
    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v1

    .line 90
    const-string v2, "OneOSCam"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    :cond_0
    const-string v0, "android"

    return-object v0
.end method

.method private static dev()Landroid/os/Parcel;
    .locals 2

    .line 565
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 566
    const-string v1, "android.hardware.camera2.ICameraDeviceUser"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    return-object v0
.end method

.method public static devCreateDefaultRequest(Landroid/os/IInterface;I)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/16 v0, 0xf

    .line 900
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/android/internal/oneos/OneOSCam;->devMetadata(Landroid/os/IInterface;ILjava/lang/Integer;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    .line 901
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createDefaultRequest("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p0, :cond_0

    const-string p1, "null"

    goto :goto_0

    :cond_0
    const-string p1, "read"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "OneOSCam"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public static devCreateStream(Landroid/os/IInterface;Landroid/hardware/camera2/params/OutputConfiguration;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "createStream: stream "

    const-string v1, "createStream: "

    .line 813
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->dev()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 815
    const-string v4, "OneOSCam"

    const/4 v5, 0x0

    if-nez p1, :cond_0

    .line 816
    :try_start_0
    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_0
    const/4 v6, 0x1

    .line 818
    invoke-virtual {v2, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 819
    invoke-static {v2, p1}, Lcom/android/internal/oneos/OneOSCam;->writeOutputConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/OutputConfiguration;)V

    .line 821
    :goto_0
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/16 p1, 0xb

    invoke-interface {p0, p1, v2, v3, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 822
    invoke-static {v3}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 823
    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 824
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 830
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 831
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 827
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 830
    :goto_1
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 831
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 832
    throw p0
.end method

.method public static devFinalizeOutputConfigurations(Landroid/os/IInterface;ILandroid/hardware/camera2/params/OutputConfiguration;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/16 v0, 0x17

    .line 860
    invoke-static {p0, v0, p1, p2}, Lcom/android/internal/oneos/OneOSCam;->devOutput(Landroid/os/IInterface;IILandroid/hardware/camera2/params/OutputConfiguration;)V

    return-void
.end method

.method public static devGetCameraInfo(Landroid/os/IInterface;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/16 v0, 0x10

    const/4 v1, 0x0

    .line 906
    invoke-static {p0, v0, v1}, Lcom/android/internal/oneos/OneOSCam;->devMetadata(Landroid/os/IInterface;ILjava/lang/Integer;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    return-object p0
.end method

.method public static devIsSessionConfigurationSupported(Landroid/os/IInterface;Landroid/hardware/camera2/params/SessionConfiguration;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 865
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->dev()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    .line 868
    :try_start_0
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 870
    :cond_0
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 871
    invoke-static {v0, p1}, Lcom/android/internal/oneos/OneOSCam;->writeSessionConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/SessionConfiguration;)V

    .line 873
    :goto_0
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/16 p1, 0x8

    invoke-interface {p0, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 874
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 875
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    .line 877
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 878
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v2

    :catchall_0
    move-exception p0

    .line 877
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 878
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 879
    throw p0
.end method

.method private static devMetadata(Landroid/os/IInterface;ILjava/lang/Integer;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "OneOS: device metadata "

    .line 883
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->dev()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    if-eqz p2, :cond_0

    .line 885
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 886
    :cond_0
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 p2, 0x0

    invoke-interface {p0, p1, v1, v2, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 887
    invoke-static {v2}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 888
    invoke-static {v2}, Lcom/android/internal/oneos/OneOSCam;->readTypedMetadata(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 894
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 895
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 892
    :try_start_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p0

    .line 890
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 894
    :goto_0
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 895
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 896
    throw p0
.end method

.method private static devOutput(Landroid/os/IInterface;IILandroid/hardware/camera2/params/OutputConfiguration;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 836
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->dev()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 838
    :try_start_0
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p2, 0x0

    if-nez p3, :cond_0

    .line 840
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 842
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 843
    invoke-static {v0, p3}, Lcom/android/internal/oneos/OneOSCam;->writeOutputConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/OutputConfiguration;)V

    .line 845
    :goto_0
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 846
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 848
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 849
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception p0

    .line 848
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 849
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 850
    throw p0
.end method

.method public static devUpdateOutputConfiguration(Landroid/os/IInterface;ILandroid/hardware/camera2/params/OutputConfiguration;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/16 v0, 0x16

    .line 855
    invoke-static {p0, v0, p1, p2}, Lcom/android/internal/oneos/OneOSCam;->devOutput(Landroid/os/IInterface;IILandroid/hardware/camera2/params/OutputConfiguration;)V

    return-void
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 154
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 156
    sget-object v1, Lcom/android/internal/oneos/OneOSCam;->sFields:Ljava/util/Map;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 157
    :try_start_1
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/reflect/Field;

    if-nez v2, :cond_1

    .line 159
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 162
    :goto_0
    :try_start_2
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v3, 0x1

    .line 169
    :try_start_3
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 170
    sget-object v3, Lcom/android/internal/oneos/OneOSCam;->sFields:Ljava/util/Map;

    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :catch_0
    move-exception v3

    .line 165
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    throw v3

    .line 172
    :cond_1
    :goto_1
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 173
    :try_start_4
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    return-object p0

    :catchall_0
    move-exception v0

    .line 172
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    move-exception v0

    .line 175
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "OneOS: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static filterMetadata([BI)[B
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 310
    array-length v2, v0

    sub-int/2addr v2, v1

    const/16 v3, 0x30

    if-ge v2, v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v1, 0xc

    .line 311
    invoke-static {v0, v2}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v2

    add-int/lit8 v4, v1, 0x14

    .line 312
    invoke-static {v0, v4}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x20

    .line 313
    invoke-static {v0, v5}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v5

    add-int/lit8 v6, v1, 0x28

    .line 314
    invoke-static {v0, v6}, Lcom/android/internal/oneos/OneOSCam;->u64([BI)J

    move-result-wide v6

    const/4 v8, 0x0

    move v9, v8

    move v10, v9

    :goto_0
    if-ge v9, v2, :cond_2

    add-int v11, v1, v4

    mul-int/lit8 v12, v9, 0x10

    add-int/2addr v11, v12

    .line 317
    invoke-static {v0, v11}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v11

    invoke-static {v11, v6, v7}, Lcom/android/internal/oneos/OneOSCam;->guestKnows(IJ)Z

    move-result v11

    if-nez v11, :cond_1

    add-int/lit8 v10, v10, 0x1

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_2
    if-nez v10, :cond_4

    if-nez v1, :cond_3

    :goto_1
    return-object v0

    .line 321
    :cond_3
    array-length v2, v0

    sub-int/2addr v2, v1

    new-array v3, v2, [B

    .line 322
    invoke-static {v0, v1, v3, v8, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3

    :cond_4
    sub-int v9, v2, v10

    mul-int/lit8 v10, v9, 0x10

    add-int/2addr v10, v3

    const/16 v11, 0x8

    .line 326
    invoke-static {v10, v11}, Lcom/android/internal/oneos/OneOSCam;->align(II)I

    move-result v10

    move v12, v8

    move v13, v12

    :goto_2
    const/4 v14, 0x4

    if-ge v12, v2, :cond_8

    add-int v15, v1, v4

    mul-int/lit8 v16, v12, 0x10

    add-int v15, v15, v16

    .line 330
    invoke-static {v0, v15}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v3

    invoke-static {v3, v6, v7}, Lcom/android/internal/oneos/OneOSCam;->guestKnows(IJ)Z

    move-result v3

    if-nez v3, :cond_5

    move v8, v11

    goto :goto_4

    :cond_5
    add-int/lit8 v3, v15, 0xc

    .line 331
    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    .line 332
    sget-object v8, Lcom/android/internal/oneos/OneOSCam;->TYPE_SIZE:[I

    array-length v11, v8

    if-ge v3, v11, :cond_6

    aget v3, v8, v3

    add-int/lit8 v15, v15, 0x4

    invoke-static {v0, v15}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v8

    mul-int/2addr v3, v8

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    :goto_3
    const/16 v8, 0x8

    if-le v3, v14, :cond_7

    .line 333
    invoke-static {v13, v8}, Lcom/android/internal/oneos/OneOSCam;->align(II)I

    move-result v11

    add-int v13, v11, v3

    :cond_7
    :goto_4
    add-int/lit8 v12, v12, 0x1

    move v11, v8

    const/16 v3, 0x30

    const/4 v8, 0x0

    goto :goto_2

    :cond_8
    move v8, v11

    .line 335
    invoke-static {v13, v8}, Lcom/android/internal/oneos/OneOSCam;->align(II)I

    move-result v3

    add-int v8, v10, v3

    .line 336
    new-array v11, v8, [B

    const/4 v12, 0x0

    const/16 v13, 0x30

    .line 337
    invoke-static {v0, v1, v11, v12, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 338
    invoke-static {v11, v12, v8}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    const/16 v8, 0xc

    .line 339
    invoke-static {v11, v8, v9}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    const/16 v8, 0x10

    .line 340
    invoke-static {v11, v8, v9}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    const/16 v9, 0x14

    .line 341
    invoke-static {v11, v9, v13}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    const/16 v9, 0x18

    .line 342
    invoke-static {v11, v9, v3}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    const/16 v9, 0x1c

    .line 343
    invoke-static {v11, v9, v3}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    const/16 v3, 0x20

    .line 344
    invoke-static {v11, v3, v10}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    move v3, v12

    move v9, v3

    move v13, v9

    :goto_5
    if-ge v3, v2, :cond_c

    add-int v15, v1, v4

    mul-int/lit8 v16, v3, 0x10

    add-int v15, v15, v16

    .line 348
    invoke-static {v0, v15}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v12

    invoke-static {v12, v6, v7}, Lcom/android/internal/oneos/OneOSCam;->guestKnows(IJ)Z

    move-result v12

    if-nez v12, :cond_9

    const/16 v14, 0x8

    goto :goto_7

    :cond_9
    mul-int/lit8 v12, v9, 0x10

    add-int/lit8 v14, v12, 0x30

    .line 350
    invoke-static {v0, v15, v11, v14, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v14, v15, 0xc

    .line 351
    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    .line 352
    sget-object v8, Lcom/android/internal/oneos/OneOSCam;->TYPE_SIZE:[I

    array-length v1, v8

    if-ge v14, v1, :cond_a

    aget v1, v8, v14

    add-int/lit8 v8, v15, 0x4

    invoke-static {v0, v8}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v8

    mul-int/2addr v1, v8

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    const/4 v8, 0x4

    const/16 v14, 0x8

    if-le v1, v8, :cond_b

    .line 354
    invoke-static {v13, v14}, Lcom/android/internal/oneos/OneOSCam;->align(II)I

    move-result v13

    add-int v16, p1, v5

    add-int/lit8 v15, v15, 0x8

    .line 355
    invoke-static {v0, v15}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v15

    add-int v15, v16, v15

    add-int v8, v10, v13

    invoke-static {v0, v15, v11, v8, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v12, v12, 0x38

    .line 356
    invoke-static {v11, v12, v13}, Lcom/android/internal/oneos/OneOSCam;->put32([BII)V

    add-int/2addr v13, v1

    :cond_b
    add-int/lit8 v9, v9, 0x1

    :goto_7
    add-int/lit8 v3, v3, 0x1

    move/from16 v1, p1

    const/16 v8, 0x10

    const/4 v12, 0x0

    const/4 v14, 0x4

    goto :goto_5

    :cond_c
    return-object v11
.end method

.method private static fmqFor(Landroid/os/IBinder;)Lcom/android/internal/oneos/OneOSCam$Fmq;
    .locals 1

    .line 507
    sget-object v0, Lcom/android/internal/oneos/OneOSCam;->sFmq:Ljava/util/WeakHashMap;

    monitor-enter v0

    .line 508
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/internal/oneos/OneOSCam$Fmq;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 509
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static declared-synchronized guestKnows(IJ)Z
    .locals 8

    const-string v0, "metadata tag 0x"

    const-class v1, Lcom/android/internal/oneos/OneOSCam;

    monitor-enter v1

    ushr-int/lit8 v2, p0, 0x10

    const v3, 0x8000

    const/4 v4, 0x1

    if-lt v2, v3, :cond_0

    .line 265
    monitor-exit v1

    return v4

    .line 266
    :cond_0
    :try_start_0
    sget-object v2, Lcom/android/internal/oneos/OneOSCam;->sKnownTag:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    .line 267
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v1

    return p0

    :cond_1
    const/4 v2, 0x0

    .line 270
    :try_start_1
    sget-object v3, Lcom/android/internal/oneos/OneOSCam;->sTypeFromTag:Ljava/lang/reflect/Method;

    if-nez v3, :cond_2

    .line 271
    const-class v3, Landroid/hardware/camera2/impl/CameraMetadataNative;

    const-string v5, "nativeGetTypeFromTag"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    invoke-virtual {v3, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/android/internal/oneos/OneOSCam;->sTypeFromTag:Ljava/lang/reflect/Method;

    .line 272
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 274
    :cond_2
    sget-object v3, Lcom/android/internal/oneos/OneOSCam;->sTypeFromTag:Ljava/lang/reflect/Method;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {v5, p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v3, p2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 279
    :try_start_2
    const-string p2, "OneOSCam"

    const-string v2, "nativeGetTypeFromTag"

    invoke-static {p2, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_0
    move v4, v2

    .line 282
    :goto_0
    sget-object p1, Lcom/android/internal/oneos/OneOSCam;->sKnownTag:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v4, :cond_3

    .line 283
    const-string p1, "OneOSCam"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is One UI 9\'s only: dropped"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 284
    :cond_3
    monitor-exit v1

    return v4

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static i(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 179
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static l(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 0

    .line 180
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method public static listenerIn(Landroid/hardware/ICameraServiceListener;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 9

    const-string p3, "ICameraServiceListener code "

    const-string p4, "ls"

    const/4 v0, 0x1

    if-lt p1, v0, :cond_7

    const v0, 0xffffff

    if-le p1, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v1, -0x2

    .line 976
    :try_start_0
    const-string v0, "android.hardware.ICameraServiceListener"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_0

    .line 1028
    new-instance p0, Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 1020
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 1021
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 1022
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 1023
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    move-object v2, p0

    .line 1024
    invoke-interface/range {v2 .. v8}, Landroid/hardware/ICameraServiceListener;->onCameraDeviceStateChanged(Ljava/lang/String;IILjava/lang/String;II)V

    return v1

    :pswitch_1
    move-object v2, p0

    .line 1015
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 1016
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_1

    invoke-interface {v2, p0}, Landroid/hardware/ICameraServiceListener;->onCameraClosed(Ljava/lang/String;)V

    :cond_1
    :pswitch_2
    return v1

    :pswitch_3
    move-object v2, p0

    .line 1007
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 1008
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 1009
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_2

    invoke-interface {v2, p0, p4}, Landroid/hardware/ICameraServiceListener;->onCameraOpened(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return v1

    :pswitch_4
    move-object v2, p0

    .line 1004
    invoke-interface {v2}, Landroid/hardware/ICameraServiceListener;->onCameraAccessPrioritiesChanged()V

    return v1

    :pswitch_5
    move-object v2, p0

    .line 998
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    .line 999
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 1000
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_3

    invoke-interface {v2, p0, p4}, Landroid/hardware/ICameraServiceListener;->onTorchStrengthLevelChanged(Ljava/lang/String;I)V

    :cond_3
    return v1

    :pswitch_6
    move-object v2, p0

    .line 992
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 993
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 994
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_4

    invoke-interface {v2, p0, p4}, Landroid/hardware/ICameraServiceListener;->onTorchStatusChanged(ILjava/lang/String;)V

    :cond_4
    return v1

    :pswitch_7
    move-object v2, p0

    .line 985
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 986
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 987
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 988
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_5

    invoke-interface {v2, p0, p4, v0}, Landroid/hardware/ICameraServiceListener;->onPhysicalCameraStatusChanged(ILjava/lang/String;Ljava/lang/String;)V

    :cond_5
    return v1

    :pswitch_8
    move-object v2, p0

    .line 979
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 980
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    .line 981
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_6

    invoke-interface {v2, p0, p4}, Landroid/hardware/ICameraServiceListener;->onStatusChanged(ILjava/lang/String;)V

    :cond_6
    return v1

    .line 1028
    :goto_0
    invoke-direct {p0, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, " from One UI 9: ignored"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/android/internal/oneos/OneOSCam;->logOnce(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, -0x1

    return p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1032
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OneOSCam"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    :cond_7
    :goto_1
    return p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static logOnce(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 546
    sget-object v0, Lcom/android/internal/oneos/OneOSCam;->sOnce:Ljava/util/HashMap;

    monitor-enter v0

    .line 547
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v2, 0x1

    if-nez v1, :cond_0

    goto :goto_0

    .line 548
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v2, v1

    .line 549
    :goto_0
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x3

    if-le v2, p0, :cond_2

    const/16 p0, 0xa

    if-eq v2, p0, :cond_2

    const/16 p0, 0x64

    if-eq v2, p0, :cond_2

    .line 551
    rem-int/lit16 p0, v2, 0x3e8

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    return-void

    :cond_2
    :goto_1
    const-string p0, "OneOSCam"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    .line 550
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static metadataFromBytes([BI)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 4

    const-string v0, "metadata from One UI 9 ("

    .line 380
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 382
    :try_start_0
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->filterMetadata([BI)[B

    move-result-object p1

    .line 383
    invoke-static {v1, p1}, Lcom/android/internal/oneos/OneOSCam;->writeBlob(Landroid/os/Parcel;[B)V

    const/4 p1, 0x0

    .line 384
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 385
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 386
    sget-object p1, Landroid/hardware/camera2/impl/CameraMetadataNative;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/impl/CameraMetadataNative;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 391
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 388
    :try_start_1
    const-string v2, "OneOSCam"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " bytes) not readable"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    new-instance p0, Landroid/hardware/camera2/impl/CameraMetadataNative;

    invoke-direct {p0}, Landroid/hardware/camera2/impl/CameraMetadataNative;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 391
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 392
    throw p0
.end method

.method private static myToken()Landroid/os/IBinder;
    .locals 5

    const/4 v0, 0x0

    .line 97
    :try_start_0
    const-string v1, "android.content.AttributionSource"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "myAttributionSource"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 99
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getToken"

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 100
    check-cast v1, Landroid/os/IBinder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v1

    .line 103
    const-string v2, "OneOSCam"

    const-string v3, "attribution token"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-object v0
.end method

.method private static put32([BII)V
    .locals 2

    int-to-byte v0, p2

    .line 296
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    .line 297
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    .line 298
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    .line 299
    aput-byte p2, p0, p1

    return-void
.end method

.method private static readBlob(Landroid/os/Parcel;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 369
    sget-object v0, Lcom/android/internal/oneos/OneOSCam;->sReadBlob:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-class v0, Landroid/os/Parcel;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-string v2, "readBlob"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->sReadBlob:Ljava/lang/reflect/Method;

    .line 370
    :cond_0
    sget-object v0, Lcom/android/internal/oneos/OneOSCam;->sReadBlob:Ljava/lang/reflect/Method;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method static readExtras(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CaptureResultExtras;
    .locals 5

    .line 529
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 530
    :cond_0
    sget-object v0, Landroid/hardware/camera2/impl/CaptureResultExtras;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/impl/CaptureResultExtras;

    .line 531
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 532
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    .line 533
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 535
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 536
    :cond_1
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    .line 537
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    add-int/2addr v3, v4

    invoke-virtual {p0, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static readMetadataBody(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 397
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 398
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-nez v1, :cond_0

    .line 399
    new-instance p0, Landroid/hardware/camera2/impl/CameraMetadataNative;

    invoke-direct {p0}, Landroid/hardware/camera2/impl/CameraMetadataNative;-><init>()V

    return-object p0

    .line 400
    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 401
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->readBlob(Landroid/os/Parcel;)[B

    move-result-object v0

    .line 402
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz v0, :cond_1

    .line 404
    invoke-static {v0, p0}, Lcom/android/internal/oneos/OneOSCam;->metadataFromBytes([BI)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    return-object p0

    .line 403
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no metadata blob"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static readMetadataInfo(Landroid/os/Parcel;Landroid/os/IBinder;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 514
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 515
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->readTypedMetadata(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    return-object p0

    :cond_0
    if-nez v0, :cond_3

    .line 517
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 518
    invoke-static {p1}, Lcom/android/internal/oneos/OneOSCam;->fmqFor(Landroid/os/IBinder;)Lcom/android/internal/oneos/OneOSCam$Fmq;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_1

    .line 520
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "result metadata in an FMQ the guest has not mapped ("

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " bytes): result dropped"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "nofmq"

    invoke-static {v0, p0}, Lcom/android/internal/oneos/OneOSCam;->logOnce(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 523
    :cond_1
    invoke-virtual {p0, v0, v1}, Lcom/android/internal/oneos/OneOSCam$Fmq;->read(J)[B

    move-result-object p0

    if-nez p0, :cond_2

    return-object p1

    :cond_2
    const/4 p1, 0x0

    .line 524
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->metadataFromBytes([BI)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    return-object p0

    .line 516
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "CameraMetadataInfo tag "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static readTypedMetadata(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 408
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->readMetadataBody(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    return-object p0
.end method

.method private static remote(Landroid/os/IInterface;)Landroid/os/IBinder;
    .locals 0

    .line 82
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method private static svc()Landroid/os/Parcel;
    .locals 2

    .line 559
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 560
    const-string v1, "android.hardware.ICameraService"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    return-object v0
.end method

.method public static svcAddListener(Landroid/os/IInterface;Landroid/hardware/ICameraServiceListener;)[Landroid/hardware/CameraStatus;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 677
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    move-object p1, v2

    goto :goto_0

    .line 679
    :cond_0
    :try_start_0
    invoke-interface {p1}, Landroid/hardware/ICameraServiceListener;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 680
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 p1, 0x5

    const/4 v3, 0x0

    invoke-interface {p0, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 681
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 682
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez p0, :cond_1

    .line 697
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 698
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    .line 684
    :cond_1
    :try_start_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 685
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move v4, v3

    :goto_1
    if-ge v4, p0, :cond_4

    .line 687
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-nez v5, :cond_2

    goto :goto_2

    .line 688
    :cond_2
    sget-object v5, Landroid/hardware/CameraStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v5, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/CameraStatus;

    .line 689
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    .line 691
    :cond_3
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x20

    .line 692
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, "cameraId"

    invoke-static {v5, v6}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v6, 0x3a

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, "status"

    invoke-static {v5, v6}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 694
    :cond_4
    const-string p0, "OneOSCam"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "addListener: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " camera(s)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    new-array p0, v3, [Landroid/hardware/CameraStatus;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/hardware/CameraStatus;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 697
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 698
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 697
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 698
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 699
    throw p0
.end method

.method public static svcConnect(Landroid/os/IInterface;Landroid/hardware/ICameraClient;ILjava/lang/String;III)Landroid/hardware/ICamera;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "connect (API 1) camera "

    .line 607
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v3, 0x0

    if-nez p1, :cond_0

    move-object p1, v3

    goto :goto_0

    .line 609
    :cond_0
    :try_start_0
    invoke-interface {p1}, Landroid/hardware/ICameraClient;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    :goto_0
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 610
    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 611
    invoke-virtual {v1, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 612
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->writeCompat(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 613
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 614
    invoke-static {v1, p3, v3, p4, p5}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;Ljava/lang/String;Ljava/lang/String;II)V

    .line 615
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 616
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 p4, 0x3

    invoke-interface {p0, p4, v1, v2, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 617
    invoke-static {v2}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 618
    const-string p0, "OneOSCam"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": ok"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Landroid/hardware/ICamera$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/ICamera;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 621
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 622
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 621
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 622
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 623
    throw p0
.end method

.method public static svcConnectDevice(Landroid/os/IInterface;Landroid/hardware/camera2/ICameraDeviceCallbacks;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/hardware/camera2/ICameraDeviceUser;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "camera "

    const-string v1, "connectDevice camera "

    const-string v2, "connectDevice camera "

    .line 629
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    if-nez p1, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    .line 632
    :cond_0
    :try_start_0
    invoke-interface {p1}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    :goto_0
    invoke-virtual {v3, v5}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 633
    invoke-virtual {v3, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 634
    invoke-virtual {v3, p6}, Landroid/os/Parcel;->writeInt(I)V

    .line 635
    invoke-virtual {v3, p7}, Landroid/os/Parcel;->writeInt(I)V

    .line 636
    invoke-static {v3}, Lcom/android/internal/oneos/OneOSCam;->writeCompat(Landroid/os/Parcel;)V

    const/4 p6, -0x1

    .line 637
    invoke-static {v3, p3, p4, p5, p6}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;Ljava/lang/String;Ljava/lang/String;II)V

    const/4 p4, 0x0

    .line 638
    invoke-virtual {v3, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 639
    invoke-virtual {v3, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 640
    const-string p6, "OneOSCam"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " (uid "

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", target SDK "

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p6, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 p3, 0x4

    invoke-interface {p0, p3, v3, v4, p4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 643
    invoke-static {v4}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 644
    invoke-virtual {v4}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 649
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 650
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    .line 653
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->dev()Landroid/os/Parcel;

    move-result-object p3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object p5

    const/16 p6, 0x18

    .line 655
    :try_start_1
    invoke-interface {p0, p6, p3, p5, p4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 656
    invoke-static {p5}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 657
    invoke-virtual {p5}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_1

    .line 658
    invoke-static {p5}, Lcom/android/internal/oneos/OneOSCam$Fmq;->parse(Landroid/os/Parcel;)Lcom/android/internal/oneos/OneOSCam$Fmq;

    move-result-object p4

    .line 659
    sget-object p6, Lcom/android/internal/oneos/OneOSCam;->sFmq:Ljava/util/WeakHashMap;

    monitor-enter p6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 660
    :try_start_2
    invoke-interface {p1}, Landroid/hardware/camera2/ICameraDeviceCallbacks;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p6, p1, p4}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    monitor-exit p6

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1

    .line 663
    :cond_1
    const-string p1, "OneOSCam"

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p6, ": no result FMQ (metadata comes inline)"

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 666
    :try_start_4
    const-string p4, "OneOSCam"

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "camera "

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p7, ": result FMQ not mapped; FMQ results will be dropped"

    invoke-virtual {p6, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-static {p4, p6, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 668
    :goto_1
    invoke-virtual {p5}, Landroid/os/Parcel;->recycle()V

    .line 669
    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 668
    invoke-virtual {p5}, Landroid/os/Parcel;->recycle()V

    .line 669
    invoke-virtual {p3}, Landroid/os/Parcel;->recycle()V

    .line 670
    throw p0

    .line 672
    :cond_2
    :goto_2
    const-string p1, "OneOSCam"

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "connectDevice camera "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_3

    const-string p2, "connected"

    goto :goto_3

    :cond_3
    const-string p2, "null"

    :goto_3
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    invoke-static {p0}, Landroid/hardware/camera2/ICameraDeviceUser$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/camera2/ICameraDeviceUser;

    move-result-object p0

    return-object p0

    :catchall_3
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception p0

    .line 646
    :try_start_5
    const-string p1, "OneOSCam"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 649
    :goto_4
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 650
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 651
    throw p0
.end method

.method public static svcGetCameraCharacteristics(Landroid/os/IInterface;Ljava/lang/String;I)Landroid/hardware/camera2/impl/CameraMetadataNative;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "getCameraCharacteristics("

    const-string v1, "OneOS: characteristics of camera "

    .line 734
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 736
    :try_start_0
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 737
    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 738
    invoke-static {v2}, Lcom/android/internal/oneos/OneOSCam;->writeCompat(Landroid/os/Parcel;)V

    .line 739
    invoke-static {v2}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    const/4 p2, 0x0

    .line 740
    invoke-virtual {v2, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 741
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/16 v4, 0xa

    invoke-interface {p0, v4, v2, v3, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 742
    invoke-static {v3}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 743
    invoke-static {v3}, Lcom/android/internal/oneos/OneOSCam;->readTypedMetadata(Landroid/os/Parcel;)Landroid/hardware/camera2/impl/CameraMetadataNative;

    move-result-object p0

    .line 744
    const-string p2, "OneOSCam"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "): "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p0, :cond_0

    const-string v0, "null"

    goto :goto_0

    :cond_0
    const-string v0, "read"

    :goto_0
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 751
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 752
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 749
    :try_start_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p0

    .line 747
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 751
    :goto_1
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 752
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 753
    throw p0
.end method

.method public static svcGetCameraInfo(Landroid/os/IInterface;I)Landroid/hardware/CameraInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 590
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 592
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 593
    invoke-static {v0}, Lcom/android/internal/oneos/OneOSCam;->writeCompat(Landroid/os/Parcel;)V

    .line 594
    invoke-static {v0}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 595
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 596
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 v2, 0x2

    invoke-interface {p0, v2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 597
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 598
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Landroid/hardware/CameraInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p0, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/CameraInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 600
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 601
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 600
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 601
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 602
    throw p0
.end method

.method public static svcGetNumberOfCameras(Landroid/os/IInterface;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "getNumberOfCameras("

    .line 573
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 575
    :try_start_0
    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 576
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    const/4 v3, 0x0

    .line 577
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 578
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 v4, 0x1

    invoke-interface {p0, v4, v1, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 579
    invoke-static {v2}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 580
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result p0

    .line 581
    const-string v3, "OneOSCam"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") = "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 584
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 585
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    .line 584
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 585
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 586
    throw p0
.end method

.method public static svcGetTorchStrengthLevel(Landroid/os/IInterface;Ljava/lang/String;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 796
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 798
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 799
    invoke-static {v0}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 800
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 801
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/16 v2, 0x12

    invoke-interface {p0, v2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 802
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 803
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 805
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 806
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    .line 805
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 806
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 807
    throw p0
.end method

.method public static svcIsConcurrentSessionConfigurationSupported(Landroid/os/IInterface;[Landroid/hardware/camera2/utils/CameraIdAndSessionConfiguration;I)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 704
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    const/4 p1, -0x1

    .line 707
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_2

    .line 709
    :cond_0
    array-length v4, p1

    invoke-virtual {v0, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 710
    array-length v4, p1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, p1, v5

    if-nez v6, :cond_1

    .line 712
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 715
    :cond_1
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 716
    invoke-virtual {v6}, Landroid/hardware/camera2/utils/CameraIdAndSessionConfiguration;->getCameraId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 717
    invoke-virtual {v6}, Landroid/hardware/camera2/utils/CameraIdAndSessionConfiguration;->getSessionConfiguration()Landroid/hardware/camera2/params/SessionConfiguration;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/android/internal/oneos/OneOSCam;->writeSessionConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/SessionConfiguration;)V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 720
    :cond_2
    :goto_2
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 721
    invoke-static {v0}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    .line 722
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 723
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/4 p1, 0x7

    invoke-interface {p0, p1, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 724
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V

    .line 725
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    .line 727
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 728
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return v2

    :catchall_0
    move-exception p0

    .line 727
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 728
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 729
    throw p0
.end method

.method public static svcSetTorchMode(Landroid/os/IInterface;Ljava/lang/String;ZLandroid/os/IBinder;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 763
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 765
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 766
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 767
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 768
    invoke-static {v0}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 769
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 770
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/16 p2, 0x10

    invoke-interface {p0, p2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 771
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 773
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 774
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception p0

    .line 773
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 774
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 775
    throw p0
.end method

.method public static svcSupportsCameraApi(Landroid/os/IInterface;Ljava/lang/String;I)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static svcTurnOnTorchWithStrengthLevel(Landroid/os/IInterface;Ljava/lang/String;ILandroid/os/IBinder;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 780
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->svc()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 782
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 783
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 784
    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 785
    invoke-static {v0}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;)V

    const/4 p1, 0x0

    .line 786
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 787
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSCam;->remote(Landroid/os/IInterface;)Landroid/os/IBinder;

    move-result-object p0

    const/16 p2, 0x11

    invoke-interface {p0, p2, v0, v1, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 788
    invoke-static {v1}, Lcom/android/internal/oneos/OneOSCam;->check(Landroid/os/Parcel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 790
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 791
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_0
    move-exception p0

    .line 790
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 791
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 792
    throw p0
.end method

.method private static declared-synchronized token()Landroid/os/IBinder;
    .locals 2

    const-class v0, Lcom/android/internal/oneos/OneOSCam;

    monitor-enter v0

    .line 111
    :try_start_0
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->myToken()Landroid/os/IBinder;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 112
    monitor-exit v0

    return-object v1

    .line 113
    :cond_0
    :try_start_1
    sget-object v1, Lcom/android/internal/oneos/OneOSCam;->sFallbackToken:Landroid/os/IBinder;

    if-nez v1, :cond_1

    new-instance v1, Landroid/os/Binder;

    invoke-direct {v1}, Landroid/os/Binder;-><init>()V

    sput-object v1, Lcom/android/internal/oneos/OneOSCam;->sFallbackToken:Landroid/os/IBinder;

    .line 114
    :cond_1
    sget-object v1, Lcom/android/internal/oneos/OneOSCam;->sFallbackToken:Landroid/os/IBinder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static u32([BI)I
    .locals 2

    .line 288
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static u64([BI)J
    .locals 4

    .line 292
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->u32([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x20

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method static writeAttribution(Landroid/os/Parcel;)V
    .locals 3

    .line 137
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->currentPackage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-static {p0, v0, v1, v2, v2}, Lcom/android/internal/oneos/OneOSCam;->writeAttribution(Landroid/os/Parcel;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method static writeAttribution(Landroid/os/Parcel;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    const/4 v0, 0x1

    .line 119
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 121
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 122
    invoke-virtual {p0, p4}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    invoke-virtual {p0, p3}, Landroid/os/Parcel;->writeInt(I)V

    .line 124
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 127
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam;->token()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 128
    new-array p1, v1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result p1

    .line 131
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p1, v0

    .line 132
    invoke-virtual {p0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 133
    invoke-virtual {p0, p1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method

.method private static writeBlob(Landroid/os/Parcel;[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 374
    sget-object v0, Lcom/android/internal/oneos/OneOSCam;->sWriteBlob:Ljava/lang/reflect/Method;

    if-nez v0, :cond_0

    const-class v0, Landroid/os/Parcel;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, [B

    aput-object v3, v1, v2

    const-string v2, "writeBlob"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/internal/oneos/OneOSCam;->sWriteBlob:Ljava/lang/reflect/Method;

    .line 375
    :cond_0
    sget-object v0, Lcom/android/internal/oneos/OneOSCam;->sWriteBlob:Ljava/lang/reflect/Method;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static writeCompat(Landroid/os/Parcel;)V
    .locals 3

    const/4 v0, 0x1

    .line 142
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, -0x1

    .line 143
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x0

    .line 144
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 145
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 146
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 147
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method static writeOutputConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/OutputConfiguration;)V
    .locals 12

    .line 186
    const-string v0, "mConfiguredSize"

    invoke-static {p1, v0}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    .line 187
    const-string v1, "mSurfaces"

    invoke-static {p1, v1}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 188
    const-string v2, "mSensorPixelModesUsed"

    invoke-static {p1, v2}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 189
    const-string v3, "mSurfaceType"

    invoke-static {p1, v3}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 190
    const-string v4, "mIsDeferredConfig"

    invoke-static {p1, v4}, Lcom/android/internal/oneos/OneOSCam;->z(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v4

    .line 191
    const-string v5, "mMirrorMode"

    invoke-static {p1, v5}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v5

    .line 192
    const-string v6, "mRotation"

    invoke-static {p1, v6}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 193
    const-string v6, "mSurfaceGroupId"

    invoke-static {p1, v6}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 194
    invoke-virtual {p0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 196
    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    invoke-virtual {p0, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 198
    const-string v7, "mIsShared"

    invoke-static {p1, v7}, Lcom/android/internal/oneos/OneOSCam;->z(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 199
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 200
    const-string v7, "mPhysicalCameraId"

    invoke-static {p1, v7}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 201
    const-string v7, "mIsMultiResolution"

    invoke-static {p1, v7}, Lcom/android/internal/oneos/OneOSCam;->z(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v7, 0x0

    if-nez v2, :cond_0

    move v8, v7

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    :goto_0
    new-array v9, v8, [I

    move v10, v7

    :goto_1
    if-ge v10, v8, :cond_1

    .line 203
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 204
    :cond_1
    invoke-virtual {p0, v9}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 205
    const-string v2, "mDynamicRangeProfile"

    invoke-static {p1, v2}, Lcom/android/internal/oneos/OneOSCam;->l(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8

    invoke-virtual {p0, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    const/4 v2, -0x1

    .line 206
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 207
    const-string v2, "mStreamUseCase"

    invoke-static {p1, v2}, Lcom/android/internal/oneos/OneOSCam;->l(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8

    invoke-virtual {p0, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    .line 208
    const-string v8, "mTimestampBase"

    invoke-static {p1, v8}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {p0, v8}, Landroid/os/Parcel;->writeInt(I)V

    .line 209
    invoke-virtual {p0, v5}, Landroid/os/Parcel;->writeInt(I)V

    if-nez v1, :cond_2

    move v1, v7

    goto :goto_2

    .line 210
    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_2
    new-array v8, v1, [I

    move v9, v7

    :goto_3
    if-ge v9, v1, :cond_3

    .line 211
    aput v5, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 212
    :cond_3
    invoke-virtual {p0, v8}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 213
    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 214
    const-string v5, "mConfiguredFormat"

    invoke-static {p1, v5}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    .line 215
    const-string v7, "mConfiguredDataspace"

    invoke-static {p1, v7}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Landroid/os/Parcel;->writeInt(I)V

    if-eqz v4, :cond_4

    if-nez v3, :cond_4

    const-wide/16 v7, 0x900

    goto :goto_4

    :cond_4
    if-eqz v4, :cond_5

    const/4 v7, 0x1

    if-ne v3, v7, :cond_5

    const-wide/16 v7, 0x100

    goto :goto_4

    :cond_5
    const-wide/16 v7, 0x0

    .line 219
    :goto_4
    invoke-virtual {p0, v7, v8}, Landroid/os/Parcel;->writeLong(J)V

    .line 220
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v7, "OutputConfiguration for One UI 9: "

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " type "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_6

    const-string v0, " deferred"

    goto :goto_5

    :cond_6
    const-string v0, ""

    :goto_5
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " surface(s), format 0x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    invoke-static {p1, v5}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", group "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-static {p1, v6}, Lcom/android/internal/oneos/OneOSCam;->i(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", use case "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, v2}, Lcom/android/internal/oneos/OneOSCam;->l(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 220
    const-string p1, "OneOSCam"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static writeSessionConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/SessionConfiguration;)V
    .locals 4

    .line 228
    invoke-virtual {p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getSessionType()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 229
    invoke-virtual {p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getInputConfiguration()Landroid/hardware/camera2/params/InputConfiguration;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {v0}, Landroid/hardware/camera2/params/InputConfiguration;->getWidth()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 232
    invoke-virtual {v0}, Landroid/hardware/camera2/params/InputConfiguration;->getHeight()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 233
    invoke-virtual {v0}, Landroid/hardware/camera2/params/InputConfiguration;->getFormat()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 234
    invoke-virtual {v0}, Landroid/hardware/camera2/params/InputConfiguration;->isMultiResolution()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_0

    .line 236
    :cond_0
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 237
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 238
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 239
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 241
    :goto_0
    invoke-virtual {p1}, Landroid/hardware/camera2/params/SessionConfiguration;->getOutputConfigurations()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_1

    .line 243
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_2

    .line 245
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 246
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/OutputConfiguration;

    if-nez v0, :cond_2

    .line 248
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    :cond_2
    const/4 v1, 0x1

    .line 250
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 251
    invoke-static {p0, v0}, Lcom/android/internal/oneos/OneOSCam;->writeOutputConfiguration(Landroid/os/Parcel;Landroid/hardware/camera2/params/OutputConfiguration;)V

    goto :goto_1

    .line 255
    :cond_3
    :goto_2
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method private static z(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 181
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSCam;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
