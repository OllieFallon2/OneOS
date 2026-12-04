.class public final Lcom/android/internal/oneos/OneOSHostIn;
.super Ljava/lang/Object;
.source "OneOSHostIn.java"


# static fields
.field private static final CAMERASERVER:I = 0x417

.field static final DROP_APPOPS:Ljava/lang/String; = "@APPOPS_DROP@"

.field private static final FIRST_SYSTEM:I = 0xffffff

.field static final MAP_ACTIVITY:Ljava/lang/String; = "@ACTIVITY@"

.field static final MAP_APPOPS:Ljava/lang/String; = "@APPOPS@"

.field static final MAP_BATTERY_STATS:Ljava/lang/String; = "@BATTERY_STATS@"

.field static final MAP_CAMERA_PROXY:Ljava/lang/String; = "@CAMERA_PROXY@"

.field static final MAP_CAMERA_WORKER:Ljava/lang/String; = "1:1,2:2,3:3,4:4,5:6,6:7,7:8"

.field static final MAP_PACKAGE_NATIVE:Ljava/lang/String; = "@PACKAGE_NATIVE@"

.field static final MAP_SENSOR_PRIVACY:Ljava/lang/String; = "@SENSOR_PRIVACY@"

.field private static final NAMES:[Ljava/lang/String;

.field private static final NESTED:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "OneOSHostIn"

.field private static sDrop:[Ljava/lang/String;

.field private static final sMaps:[Landroid/util/SparseIntArray;

.field private static sPc:I

.field private static final sSeen:Landroid/util/SparseIntArray;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 27
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    const/4 v0, 0x7

    .line 47
    new-array v0, v0, [Landroid/util/SparseIntArray;

    sput-object v0, Lcom/android/internal/oneos/OneOSHostIn;->sMaps:[Landroid/util/SparseIntArray;

    .line 48
    const-string v6, "IBatteryStats"

    const-string v7, "ICameraServiceWorker"

    const-string v1, "IActivityManager"

    const-string v2, "IAppOpsService"

    const-string v3, "ISensorPrivacyManager"

    const-string v4, "IPackageManagerNative"

    const-string v5, "ICameraServiceProxy"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/internal/oneos/OneOSHostIn;->NAMES:[Ljava/lang/String;

    .line 78
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSHostIn;->sSeen:Landroid/util/SparseIntArray;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized dropEntry(I)[Ljava/lang/String;
    .locals 6

    const-class v0, Lcom/android/internal/oneos/OneOSHostIn;

    monitor-enter v0

    .line 96
    :try_start_0
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sDrop:[Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "@APPOPS_DROP@"

    const-string v2, "\\|"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sDrop:[Ljava/lang/String;

    .line 97
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 98
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sDrop:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string p0, ":"

    const/4 v1, 0x3

    invoke-virtual {v4, p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 99
    :cond_2
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static dropInt(Landroid/os/Binder;I[Ljava/lang/String;Landroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 9

    const/4 v0, 0x1

    .line 104
    aget-object v1, p2, v0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    .line 105
    aget-object p2, p2, v2

    .line 106
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    .line 108
    :try_start_0
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 109
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 110
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 111
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 112
    invoke-virtual {p3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move v5, v4

    .line 114
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 115
    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v7, 0x4c

    .line 116
    const-string v8, "type "

    if-ne v6, v7, :cond_2

    const/16 v6, 0x3b

    .line 117
    :try_start_1
    invoke-virtual {p2, v6, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    add-int/2addr v6, v0

    .line 118
    invoke-virtual {p2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 119
    const-string v7, "Ljava/lang/String;"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {p3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    goto :goto_1

    .line 120
    :cond_0
    const-string v7, "Landroid/os/IBinder;"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {p3}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    :goto_1
    move v5, v6

    goto :goto_0

    .line 121
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/16 v7, 0x49

    if-eq v6, v7, :cond_4

    const/16 v7, 0x5a

    if-ne v6, v7, :cond_3

    goto :goto_2

    .line 127
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 124
    :cond_4
    :goto_2
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 130
    :cond_5
    invoke-virtual {p3}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    .line 131
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 132
    invoke-virtual {p3}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    .line 133
    invoke-virtual {v2, p3, v4, p2}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 134
    invoke-virtual {p3}, Landroid/os/Parcel;->dataSize()I

    move-result p2

    sub-int/2addr p2, v5

    invoke-virtual {v2, p3, v5, p2}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 135
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 136
    sget-object p2, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 138
    :try_start_2
    invoke-virtual {p0, v1, v2, p4, p5}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 139
    invoke-static {v0, p1, v1}, Lcom/android/internal/oneos/OneOSHostIn;->note(III)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_6

    const/4 p0, -0x2

    goto :goto_3

    :cond_6
    move p0, v3

    .line 142
    :goto_3
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 148
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    .line 142
    :try_start_4
    sget-object p2, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V

    .line 143
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    .line 145
    :try_start_5
    const-string p2, "OneOSHostIn"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "IAppOpsService code "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from One UI 9\'s cameraserver"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 148
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return v3

    :catchall_2
    move-exception p0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 149
    throw p0
.end method

.method private static in(II)I
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const v0, 0xffffff

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x417

    if-ne v0, v1, :cond_3

    sget-object v0, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 155
    :cond_1
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSHostIn;->map(I)Landroid/util/SparseIntArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 156
    invoke-static {p0, p1, v0}, Lcom/android/internal/oneos/OneOSHostIn;->note(III)V

    if-lez v0, :cond_2

    return v0

    :cond_2
    const/4 p0, -0x1

    return p0

    :cond_3
    :goto_0
    return p1
.end method

.method public static inActivity(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 0

    const/4 p0, 0x0

    .line 160
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inAppOps(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 8

    const/4 v0, 0x1

    if-lt p1, v0, :cond_2

    const v1, 0xffffff

    if-gt p1, v1, :cond_2

    .line 162
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const/16 v2, 0x417

    if-ne v1, v2, :cond_2

    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    .line 163
    invoke-static {p1}, Lcom/android/internal/oneos/OneOSHostIn;->dropEntry(I)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    move-object v2, p0

    move v3, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    .line 164
    invoke-static/range {v2 .. v7}, Lcom/android/internal/oneos/OneOSHostIn;->dropInt(Landroid/os/Binder;I[Ljava/lang/String;Landroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0

    :cond_0
    move-object v2, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 167
    invoke-static {v0, v1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    if-gez p0, :cond_1

    return p0

    :cond_1
    move-object v0, v2

    move v2, p0

    .line 169
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->logged(Landroid/os/Binder;IILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0

    :cond_2
    move v1, p1

    .line 171
    invoke-static {v0, v1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inBatteryStats(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 0

    const/4 p0, 0x5

    .line 222
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inCameraProxy(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 0

    const/4 p0, 0x4

    .line 221
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inCameraWorker(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 0

    const/4 p0, 0x6

    .line 223
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inPackageNative(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 0

    const/4 p0, 0x3

    .line 220
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inPermissionChecker(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 8

    const/4 v0, 0x1

    if-lt p1, v0, :cond_6

    const v1, 0xffffff

    if-le p1, v1, :cond_0

    goto/16 :goto_3

    .line 261
    :cond_0
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const/16 v2, 0x417

    if-ne v1, v2, :cond_6

    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    :cond_1
    const/4 v2, 0x3

    .line 262
    const-string v3, "OneOSHostIn"

    const/4 v4, -0x1

    const-string v5, "IPermissionChecker code "

    if-le p1, v2, :cond_2

    .line 263
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from One UI 9\'s cameraserver refused"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 266
    :cond_2
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v6, 0x0

    .line 268
    :try_start_0
    invoke-virtual {p2, v6}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 269
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 270
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 271
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 272
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    if-ne p1, v0, :cond_3

    .line 273
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    goto :goto_0

    :cond_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 274
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 275
    invoke-virtual {v2, p2, v6, v0}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 276
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_4

    .line 277
    invoke-static {p2}, Lcom/android/internal/oneos/OneOSHostIn;->readHostAttribution(Landroid/os/Parcel;)Landroid/content/AttributionSourceState;

    move-result-object v0

    .line 278
    invoke-virtual {v2, v0, v6}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto :goto_1

    .line 280
    :cond_4
    invoke-virtual {v2, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 282
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 283
    invoke-virtual {p2}, Landroid/os/Parcel;->dataSize()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v2, p2, v0, v7}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 284
    invoke-virtual {v2, v6}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 285
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 287
    :try_start_1
    invoke-virtual {p0, p1, v2, p3, p4}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 288
    invoke-static {p1}, Lcom/android/internal/oneos/OneOSHostIn;->note2(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_5

    const/4 p0, -0x2

    goto :goto_2

    :cond_5
    move p0, v4

    .line 291
    :goto_2
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 297
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    .line 291
    :try_start_3
    sget-object p2, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V

    .line 292
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    .line 294
    :try_start_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from One UI 9\'s cameraserver"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 297
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return v4

    :catchall_2
    move-exception p0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 298
    throw p0

    :cond_6
    :goto_3
    return p1
.end method

.method public static inSensorPrivacy(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 0

    const/4 p0, 0x2

    .line 219
    invoke-static {p0, p1}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method private static logged(Landroid/os/Binder;IILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 10

    .line 175
    const-string v0, "OneOSHostIn"

    .line 0
    const-string v1, " "

    const-string v2, "result "

    const-string v3, "exception "

    const-string v4, "IAppOpsService "

    const-string v5, "op "

    .line 175
    const-string v6, ""

    const/4 v7, 0x0

    .line 177
    :try_start_0
    invoke-virtual {p3, v7}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 178
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 179
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 180
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 181
    invoke-virtual {p3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    const/4 v8, 0x1

    if-eq p1, v8, :cond_1

    const/16 v8, 0xc

    if-eq p1, v8, :cond_1

    const/4 v8, 0x2

    if-eq p1, v8, :cond_1

    const/16 v8, 0x39

    if-ne p1, v8, :cond_0

    goto :goto_0

    :cond_0
    move-object v5, v6

    goto :goto_1

    .line 183
    :cond_1
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " uid "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 186
    :catchall_0
    const-string v5, "?"

    .line 188
    :goto_1
    invoke-virtual {p3, v7}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 189
    sget-object v8, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v9}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    const/4 v9, -0x1

    .line 191
    :try_start_1
    invoke-virtual {p0, p2, p3, p4, p5}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 192
    const-string p3, "no reply"

    if-eqz p4, :cond_7

    .line 194
    invoke-virtual {p4}, Landroid/os/Parcel;->dataPosition()I

    move-result p3

    .line 195
    invoke-virtual {p4, v7}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 196
    invoke-virtual {p4}, Landroid/os/Parcel;->dataAvail()I

    move-result p5

    const/4 v7, 0x4

    if-lt p5, v7, :cond_2

    invoke-virtual {p4}, Landroid/os/Parcel;->readInt()I

    move-result p5

    goto :goto_2

    :cond_2
    const p5, 0x1869f

    :goto_2
    if-nez p5, :cond_4

    .line 197
    invoke-virtual {p4}, Landroid/os/Parcel;->dataAvail()I

    move-result p5

    if-lt p5, v7, :cond_3

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Landroid/os/Parcel;->readInt()I

    move-result v1

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_3

    :cond_3
    const-string p5, "ok"

    goto :goto_3

    .line 198
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eq p5, v9, :cond_5

    const/4 v3, -0x3

    if-eq p5, v3, :cond_5

    const/4 v3, -0x8

    if-eq p5, v3, :cond_5

    const/16 v3, -0x9

    if-ne p5, v3, :cond_6

    :cond_5
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p4}, Lcom/android/internal/oneos/OneOSHostIn;->safeString(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_6
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 199
    :goto_3
    invoke-virtual {p4, p3}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object p3, p5

    .line 201
    :cond_7
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "->"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " ("

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") from One UI 9\'s cameraserver: "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_8

    goto :goto_4

    .line 202
    :cond_8
    const-string p3, "not handled"

    :goto_4
    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 201
    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_9

    const/4 v9, -0x2

    .line 208
    :cond_9
    invoke-virtual {v8}, Ljava/lang/ThreadLocal;->remove()V

    return v9

    :catchall_1
    move-exception p0

    .line 205
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from One UI 9\'s cameraserver"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 208
    sget-object p0, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    return v9

    :catchall_2
    move-exception p0

    sget-object p1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    .line 209
    throw p0
.end method

.method private static declared-synchronized map(I)Landroid/util/SparseIntArray;
    .locals 9

    const-class v0, Lcom/android/internal/oneos/OneOSHostIn;

    monitor-enter v0

    .line 54
    :try_start_0
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sMaps:[Landroid/util/SparseIntArray;

    aget-object v1, v1, p0

    if-nez v1, :cond_7

    if-eqz p0, :cond_5

    const/4 v1, 0x1

    if-eq p0, v1, :cond_4

    const/4 v1, 0x2

    if-eq p0, v1, :cond_3

    const/4 v1, 0x3

    if-eq p0, v1, :cond_2

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1

    const/4 v1, 0x5

    if-eq p0, v1, :cond_0

    .line 64
    const-string v1, "1:1,2:2,3:3,4:4,5:6,6:7,7:8"

    goto :goto_0

    .line 63
    :cond_0
    const-string v1, "@BATTERY_STATS@"

    goto :goto_0

    .line 62
    :cond_1
    const-string v1, "@CAMERA_PROXY@"

    goto :goto_0

    .line 61
    :cond_2
    const-string v1, "@PACKAGE_NATIVE@"

    goto :goto_0

    .line 60
    :cond_3
    const-string v1, "@SENSOR_PRIVACY@"

    goto :goto_0

    .line 59
    :cond_4
    const-string v1, "@APPOPS@"

    goto :goto_0

    .line 58
    :cond_5
    const-string v1, "@ACTIVITY@"

    .line 66
    :goto_0
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    .line 67
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 68
    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v3, :cond_6

    aget-object v6, v1, v5

    const/16 v7, 0x3a

    .line 69
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 70
    invoke-virtual {v6, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v2, v8, v6}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 73
    :cond_6
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sMaps:[Landroid/util/SparseIntArray;

    aput-object v2, v1, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v2

    .line 75
    :cond_7
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static note(III)V
    .locals 4

    shl-int/lit8 v0, p0, 0x10

    or-int/2addr v0, p1

    .line 83
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sSeen:Landroid/util/SparseIntArray;

    monitor-enter v1

    .line 84
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 85
    invoke-virtual {v1, v0, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 86
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v2, v3, :cond_1

    const/16 v0, 0x64

    if-eq v2, v0, :cond_1

    .line 87
    rem-int/lit16 v0, v2, 0x2710

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 88
    :cond_1
    :goto_0
    const-string v0, "OneOSHostIn"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/android/internal/oneos/OneOSHostIn;->NAMES:[Ljava/lang/String;

    aget-object p0, v3, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " code "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " from One UI 9\'s cameraserver "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez p2, :cond_2

    .line 89
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "-> guest code "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, "refused (no such method in the guest)"

    :goto_1
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 88
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    .line 86
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static note2(I)V
    .locals 4

    .line 305
    sget-object v0, Lcom/android/internal/oneos/OneOSHostIn;->sSeen:Landroid/util/SparseIntArray;

    monitor-enter v0

    .line 306
    :try_start_0
    sget v1, Lcom/android/internal/oneos/OneOSHostIn;->sPc:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/android/internal/oneos/OneOSHostIn;->sPc:I

    .line 307
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x3

    if-le v1, v0, :cond_1

    .line 308
    rem-int/lit16 v0, v1, 0x3e8

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const-string v0, "OneOSHostIn"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IPermissionChecker code "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " from One UI 9\'s cameraserver, attribution rewritten ("

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    .line 307
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static readHostAttribution(Landroid/os/Parcel;)Landroid/content/AttributionSourceState;
    .locals 12

    .line 227
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 228
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 229
    new-instance v2, Landroid/content/AttributionSourceState;

    invoke-direct {v2}, Landroid/content/AttributionSourceState;-><init>()V

    .line 230
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, v2, Landroid/content/AttributionSourceState;->pid:I

    .line 231
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, v2, Landroid/content/AttributionSourceState;->uid:I

    .line 232
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 233
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->packageName:Ljava/lang/String;

    .line 234
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->attributionTag:Ljava/lang/String;

    .line 235
    invoke-virtual {p0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->token:Landroid/os/IBinder;

    .line 236
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->renouncedPermissions:[Ljava/lang/String;

    .line 237
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    const/4 v5, 0x0

    .line 238
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v7, v6, [Landroid/content/AttributionSourceState;

    move v8, v5

    move v9, v8

    :goto_0
    if-ge v8, v4, :cond_1

    .line 241
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    if-eqz v10, :cond_0

    add-int/lit8 v10, v9, 0x1

    invoke-static {p0}, Lcom/android/internal/oneos/OneOSHostIn;->readHostAttribution(Landroid/os/Parcel;)Landroid/content/AttributionSourceState;

    move-result-object v11

    aput-object v11, v7, v9

    move v9, v10

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    if-eq v9, v6, :cond_2

    .line 244
    new-array v4, v9, [Landroid/content/AttributionSourceState;

    .line 245
    invoke-static {v7, v5, v4, v5, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v7, v4

    .line 248
    :cond_2
    iput-object v7, v2, Landroid/content/AttributionSourceState;->next:[Landroid/content/AttributionSourceState;

    add-int/2addr v0, v1

    .line 249
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    if-eqz v3, :cond_3

    .line 250
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "attribution for device "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v2, Landroid/content/AttributionSourceState;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "): device dropped"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "OneOSHostIn"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v2
.end method

.method private static safeString(Landroid/os/Parcel;)Ljava/lang/String;
    .locals 0

    .line 214
    :try_start_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 216
    :catchall_0
    const-string p0, ""

    return-object p0
.end method
