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

.field private static final SET_CAMERA_AUDIO_RESTRICTION:I = 0xa

.field private static final TAG:Ljava/lang/String; = "OneOSHostIn"

.field private static sDrop:[Ljava/lang/String;

.field private static final sMaps:[Landroid/util/SparseIntArray;

.field private static sPc:I

.field private static final sSeen:Landroid/util/SparseIntArray;

.field private static final sTypes:[Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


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

    .line 51
    invoke-static {}, Lcom/android/internal/oneos/OneOSHostIn;->newTypes()[Landroid/util/SparseArray;

    move-result-object v0

    sput-object v0, Lcom/android/internal/oneos/OneOSHostIn;->sTypes:[Landroid/util/SparseArray;

    .line 57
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

    .line 91
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/android/internal/oneos/OneOSHostIn;->sSeen:Landroid/util/SparseIntArray;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized dropEntry(I)[Ljava/lang/String;
    .locals 6

    const-class v0, Lcom/android/internal/oneos/OneOSHostIn;

    monitor-enter v0

    .line 109
    :try_start_0
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sDrop:[Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "@APPOPS_DROP@"

    const-string v2, "\\|"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sDrop:[Ljava/lang/String;

    .line 110
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 111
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

    .line 112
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

    .line 117
    aget-object v1, p2, v0

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    .line 118
    aget-object p2, p2, v2

    .line 119
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    .line 121
    :try_start_0
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 122
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 123
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 125
    invoke-virtual {p3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move v5, v4

    .line 127
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 128
    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v7, 0x4c

    .line 129
    const-string v8, "type "

    if-ne v6, v7, :cond_2

    const/16 v6, 0x3b

    .line 130
    :try_start_1
    invoke-virtual {p2, v6, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    add-int/2addr v6, v0

    .line 131
    invoke-virtual {p2, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 132
    const-string v7, "Ljava/lang/String;"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {p3}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    goto :goto_1

    .line 133
    :cond_0
    const-string v7, "Landroid/os/IBinder;"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {p3}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    :goto_1
    move v5, v6

    goto :goto_0

    .line 134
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

    .line 140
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

    .line 137
    :cond_4
    :goto_2
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 143
    :cond_5
    invoke-virtual {p3}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    .line 144
    invoke-virtual {p3}, Landroid/os/Parcel;->readInt()I

    .line 145
    invoke-virtual {p3}, Landroid/os/Parcel;->dataPosition()I

    move-result v5

    .line 146
    invoke-virtual {v2, p3, v4, p2}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 147
    invoke-virtual {p3}, Landroid/os/Parcel;->dataSize()I

    move-result p2

    sub-int/2addr p2, v5

    invoke-virtual {v2, p3, v5, p2}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 148
    invoke-virtual {v2, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 149
    sget-object p2, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 151
    :try_start_2
    invoke-virtual {p0, v1, v2, p4, p5}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 152
    invoke-static {v0, p1, v1}, Lcom/android/internal/oneos/OneOSHostIn;->note(III)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_6

    const/4 p0, -0x2

    goto :goto_3

    :cond_6
    move p0, v3

    .line 155
    :goto_3
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 161
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    .line 155
    :try_start_4
    sget-object p2, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V

    .line 156
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    .line 158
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

    .line 161
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return v3

    :catchall_2
    move-exception p0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 162
    throw p0
.end method

.method private static handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 8

    const/4 v0, 0x1

    if-lt p2, v0, :cond_a

    const v1, 0xffffff

    if-gt p2, v1, :cond_a

    .line 175
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const/16 v2, 0x417

    if-ne v1, v2, :cond_a

    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 176
    :cond_0
    invoke-static {p0, p2}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result v4

    if-gez v4, :cond_1

    goto :goto_1

    .line 178
    :cond_1
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sTypes:[Landroid/util/SparseArray;

    aget-object v1, v1, p0

    const/4 v2, 0x0

    if-nez v1, :cond_2

    move-object v1, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_0
    if-nez v1, :cond_3

    if-eq p0, v0, :cond_3

    :goto_1
    return v4

    :cond_3
    if-eqz v1, :cond_4

    .line 183
    :try_start_0
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v3, 0x0

    .line 184
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 185
    invoke-static {p3}, Lcom/android/internal/oneos/OneOSHostIn;->skipToken(Landroid/os/Parcel;)V

    .line 186
    invoke-static {p3, v1}, Lcom/android/internal/oneos/OneOSHostIn;->skip(Landroid/os/Parcel;Ljava/lang/String;)V

    .line 187
    invoke-virtual {p3}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    invoke-virtual {v2, p3, v3, v1}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 188
    invoke-virtual {v2, v3}, Landroid/os/Parcel;->setDataPosition(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    move v3, p2

    goto :goto_5

    :cond_4
    :goto_2
    move-object v1, v2

    if-ne p0, v0, :cond_6

    if-eqz v1, :cond_5

    move-object v5, v1

    goto :goto_3

    :cond_5
    move-object v5, p3

    :goto_3
    move-object v2, p1

    move v3, p2

    move-object v6, p4

    move v7, p5

    .line 190
    :try_start_1
    invoke-static/range {v2 .. v7}, Lcom/android/internal/oneos/OneOSHostIn;->logged(Landroid/os/Binder;IILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    goto :goto_4

    :cond_6
    move-object v2, p1

    move v3, p2

    move-object v6, p4

    move v7, p5

    invoke-static {v2, v4, v1, v6, v7}, Lcom/android/internal/oneos/OneOSHostIn;->nested(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_4
    if-eqz v1, :cond_7

    .line 195
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    :cond_7
    return p0

    :catchall_1
    move-exception v0

    move-object p1, v0

    move-object v2, v1

    .line 192
    :goto_5
    :try_start_2
    const-string p2, "OneOSHostIn"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p4, Lcom/android/internal/oneos/OneOSHostIn;->NAMES:[Ljava/lang/String;

    aget-object p0, p4, p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " code "

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " from One UI 9\'s cameraserver"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v2, :cond_8

    .line 195
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    :cond_8
    const/4 p0, -0x1

    return p0

    :catchall_2
    move-exception v0

    move-object p0, v0

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 196
    :cond_9
    throw p0

    :cond_a
    :goto_6
    move v3, p2

    return v3
.end method

.method private static in(II)I
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const v0, 0xffffff

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 167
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

    .line 168
    :cond_1
    invoke-static {p0}, Lcom/android/internal/oneos/OneOSHostIn;->map(I)Landroid/util/SparseIntArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 169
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
    .locals 6

    const/4 v0, 0x0

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 244
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0
.end method

.method public static inAppOps(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 8

    const/4 v0, 0x1

    if-lt p1, v0, :cond_1

    const v1, 0xffffff

    if-gt p1, v1, :cond_1

    .line 246
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const/16 v2, 0x417

    if-ne v1, v2, :cond_1

    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    .line 247
    invoke-static {p1}, Lcom/android/internal/oneos/OneOSHostIn;->dropEntry(I)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    move-object v2, p0

    move v3, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    .line 248
    invoke-static/range {v2 .. v7}, Lcom/android/internal/oneos/OneOSHostIn;->dropInt(Landroid/os/Binder;I[Ljava/lang/String;Landroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0

    :cond_0
    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    const/4 v0, 0x1

    .line 251
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0

    :cond_1
    move v2, p1

    .line 253
    invoke-static {v0, v2}, Lcom/android/internal/oneos/OneOSHostIn;->in(II)I

    move-result p0

    return p0
.end method

.method public static inBatteryStats(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 6

    const/4 v0, 0x5

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 314
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0
.end method

.method public static inCameraProxy(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 6

    const/4 v0, 0x4

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 313
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0
.end method

.method public static inCameraWorker(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 6

    const/4 v0, 0x6

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 315
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0
.end method

.method public static inPackageNative(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 6

    const/4 v0, 0x3

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 312
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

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

    .line 353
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

    .line 354
    const-string v3, "OneOSHostIn"

    const/4 v4, -0x1

    const-string v5, "IPermissionChecker code "

    if-le p1, v2, :cond_2

    .line 355
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " from One UI 9\'s cameraserver refused"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 358
    :cond_2
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v6, 0x0

    .line 360
    :try_start_0
    invoke-virtual {p2, v6}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 361
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 362
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 363
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 364
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    if-ne p1, v0, :cond_3

    .line 365
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    goto :goto_0

    :cond_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 366
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 367
    invoke-virtual {v2, p2, v6, v0}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 368
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_4

    .line 369
    invoke-static {p2}, Lcom/android/internal/oneos/OneOSHostIn;->readHostAttribution(Landroid/os/Parcel;)Landroid/content/AttributionSourceState;

    move-result-object v0

    .line 370
    invoke-virtual {v2, v0, v6}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto :goto_1

    .line 372
    :cond_4
    invoke-virtual {v2, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 374
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 375
    invoke-virtual {p2}, Landroid/os/Parcel;->dataSize()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v2, p2, v0, v7}, Landroid/os/Parcel;->appendFrom(Landroid/os/Parcel;II)V

    .line 376
    invoke-virtual {v2, v6}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 377
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 379
    :try_start_1
    invoke-virtual {p0, p1, v2, p3, p4}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    .line 380
    invoke-static {p1}, Lcom/android/internal/oneos/OneOSHostIn;->note2(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_5

    const/4 p0, -0x2

    goto :goto_2

    :cond_5
    move p0, v4

    .line 383
    :goto_2
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 389
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return p0

    :catchall_0
    move-exception p0

    .line 383
    :try_start_3
    sget-object p2, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V

    .line 384
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    .line 386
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

    .line 389
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return v4

    :catchall_2
    move-exception p0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 390
    throw p0

    :cond_6
    :goto_3
    return p1
.end method

.method public static inSensorPrivacy(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 6

    const/4 v0, 0x2

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .line 311
    invoke-static/range {v0 .. v5}, Lcom/android/internal/oneos/OneOSHostIn;->handle(ILandroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I

    move-result p0

    return p0
.end method

.method private static logged(Landroid/os/Binder;IILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 18

    move/from16 v1, p1

    move/from16 v0, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 264
    const-string v4, "OneOSHostIn"

    .line 0
    const-string v5, " "

    const-string v6, "result "

    const-string v7, "exception "

    const-string v8, "IAppOpsService "

    const-string v9, "op "

    .line 264
    const-string v10, ""

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 266
    :try_start_0
    invoke-virtual {v2, v12}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 267
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 268
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 269
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    .line 270
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    if-eq v1, v11, :cond_1

    const/16 v13, 0xc

    if-eq v1, v13, :cond_1

    const/4 v13, 0x2

    if-eq v1, v13, :cond_1

    const/16 v13, 0x39

    if-ne v1, v13, :cond_0

    goto :goto_0

    :cond_0
    move-object v9, v10

    goto :goto_1

    .line 272
    :cond_1
    :goto_0
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " uid "

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 275
    :catchall_0
    const-string v9, "?"

    .line 277
    :goto_1
    invoke-virtual {v2, v12}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 278
    sget-object v13, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v13, v14}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    const/16 v14, 0xa

    if-ne v1, v14, :cond_2

    if-ne v0, v14, :cond_2

    goto :goto_2

    :cond_2
    move v11, v12

    :goto_2
    if-eqz v11, :cond_3

    .line 280
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v14

    goto :goto_3

    :cond_3
    const-wide/16 v14, 0x0

    :goto_3
    move-object/from16 v12, p0

    move-object/from16 v17, v10

    move/from16 v10, p5

    .line 282
    :try_start_1
    invoke-virtual {v12, v0, v2, v3, v10}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 283
    const-string v10, "no reply"

    if-eqz v3, :cond_9

    .line 285
    invoke-virtual {v3}, Landroid/os/Parcel;->dataPosition()I

    move-result v10

    const/4 v12, 0x0

    .line 286
    invoke-virtual {v3, v12}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 287
    invoke-virtual {v3}, Landroid/os/Parcel;->dataAvail()I

    move-result v12

    move/from16 p0, v2

    const/4 v2, 0x4

    if-lt v12, v2, :cond_4

    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v12

    goto :goto_4

    :cond_4
    const v12, 0x1869f

    :goto_4
    if-nez v12, :cond_6

    .line 288
    invoke-virtual {v3}, Landroid/os/Parcel;->dataAvail()I

    move-result v5

    if-lt v5, v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/os/Parcel;->readInt()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    :cond_5
    const-string v2, "ok"

    goto :goto_7

    .line 289
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v6, -0x1

    if-eq v12, v6, :cond_8

    const/4 v6, -0x3

    if-eq v12, v6, :cond_8

    const/4 v6, -0x8

    if-eq v12, v6, :cond_8

    const/16 v6, -0x9

    if-ne v12, v6, :cond_7

    goto :goto_5

    :cond_7
    move-object/from16 v5, v17

    goto :goto_6

    :cond_8
    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/android/internal/oneos/OneOSHostIn;->safeString(Landroid/os/Parcel;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_6
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 290
    :goto_7
    invoke-virtual {v3, v10}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v10, v2

    goto :goto_8

    :cond_9
    move/from16 p0, v2

    .line 292
    :goto_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "->"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") from One UI 9\'s cameraserver: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_a

    goto :goto_9

    .line 293
    :cond_a
    const-string v10, "not handled"

    :goto_9
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 292
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_b

    const/4 v12, -0x2

    goto :goto_a

    :cond_b
    const/4 v12, -0x1

    :goto_a
    if-eqz v11, :cond_c

    .line 299
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 300
    :cond_c
    invoke-virtual {v13}, Ljava/lang/ThreadLocal;->remove()V

    return v12

    :catchall_1
    move-exception v0

    .line 296
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " from One UI 9\'s cameraserver"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v11, :cond_d

    .line 299
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 300
    :cond_d
    sget-object v0, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    const/16 v16, -0x1

    return v16

    :catchall_2
    move-exception v0

    if-eqz v11, :cond_e

    .line 299
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 300
    :cond_e
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 301
    throw v0
.end method

.method private static declared-synchronized map(I)Landroid/util/SparseIntArray;
    .locals 13

    const-class v0, Lcom/android/internal/oneos/OneOSHostIn;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sMaps:[Landroid/util/SparseIntArray;

    aget-object v1, v1, p0

    if-nez v1, :cond_8

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eqz p0, :cond_5

    if-eq p0, v3, :cond_4

    if-eq p0, v1, :cond_3

    if-eq p0, v2, :cond_2

    const/4 v4, 0x4

    if-eq p0, v4, :cond_1

    const/4 v4, 0x5

    if-eq p0, v4, :cond_0

    .line 73
    const-string v4, "1:1,2:2,3:3,4:4,5:6,6:7,7:8"

    goto :goto_0

    .line 72
    :cond_0
    const-string v4, "@BATTERY_STATS@"

    goto :goto_0

    .line 71
    :cond_1
    const-string v4, "@CAMERA_PROXY@"

    goto :goto_0

    .line 70
    :cond_2
    const-string v4, "@PACKAGE_NATIVE@"

    goto :goto_0

    .line 69
    :cond_3
    const-string v4, "@SENSOR_PRIVACY@"

    goto :goto_0

    .line 68
    :cond_4
    const-string v4, "@APPOPS@"

    goto :goto_0

    .line 67
    :cond_5
    const-string v4, "@ACTIVITY@"

    .line 75
    :goto_0
    new-instance v5, Landroid/util/SparseIntArray;

    invoke-direct {v5}, Landroid/util/SparseIntArray;-><init>()V

    .line 76
    new-instance v6, Landroid/util/SparseArray;

    invoke-direct {v6}, Landroid/util/SparseArray;-><init>()V

    .line 77
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_7

    .line 78
    const-string v7, ","

    invoke-virtual {v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v7, v4

    const/4 v8, 0x0

    move v9, v8

    :goto_1
    if-ge v9, v7, :cond_7

    aget-object v10, v4, v9

    .line 79
    const-string v11, ":"

    invoke-virtual {v10, v11, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v10

    .line 80
    aget-object v11, v10, v8

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 81
    aget-object v12, v10, v3

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v5, v11, v12}, Landroid/util/SparseIntArray;->put(II)V

    .line 82
    array-length v12, v10

    if-ne v12, v2, :cond_6

    aget-object v10, v10, v1

    invoke-virtual {v6, v11, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 85
    :cond_7
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sMaps:[Landroid/util/SparseIntArray;

    aput-object v5, v1, p0

    .line 86
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sTypes:[Landroid/util/SparseArray;

    aput-object v6, v1, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v5

    .line 88
    :cond_8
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

.method private static nested(Landroid/os/Binder;ILandroid/os/Parcel;Landroid/os/Parcel;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 200
    sget-object v0, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 202
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/os/Binder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_0

    const/4 p0, -0x2

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    .line 204
    :goto_0
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return p0

    :catchall_0
    move-exception p0

    sget-object p1, Lcom/android/internal/oneos/OneOSHostIn;->NESTED:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    .line 205
    throw p0
.end method

.method private static newTypes()[Landroid/util/SparseArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x7

    .line 55
    new-array v0, v0, [Landroid/util/SparseArray;

    return-object v0
.end method

.method private static note(III)V
    .locals 4

    shl-int/lit8 v0, p0, 0x10

    or-int/2addr v0, p1

    .line 96
    sget-object v1, Lcom/android/internal/oneos/OneOSHostIn;->sSeen:Landroid/util/SparseIntArray;

    monitor-enter v1

    .line 97
    :try_start_0
    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 98
    invoke-virtual {v1, v0, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 99
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v2, v3, :cond_1

    const/16 v0, 0x64

    if-eq v2, v0, :cond_1

    .line 100
    rem-int/lit16 v0, v2, 0x2710

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 101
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

    .line 102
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

    .line 101
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p0

    .line 99
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static note2(I)V
    .locals 4

    .line 397
    sget-object v0, Lcom/android/internal/oneos/OneOSHostIn;->sSeen:Landroid/util/SparseIntArray;

    monitor-enter v0

    .line 398
    :try_start_0
    sget v1, Lcom/android/internal/oneos/OneOSHostIn;->sPc:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/android/internal/oneos/OneOSHostIn;->sPc:I

    .line 399
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x3

    if-le v1, v0, :cond_1

    .line 400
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

    .line 399
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static readHostAttribution(Landroid/os/Parcel;)Landroid/content/AttributionSourceState;
    .locals 12

    .line 319
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 320
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 321
    new-instance v2, Landroid/content/AttributionSourceState;

    invoke-direct {v2}, Landroid/content/AttributionSourceState;-><init>()V

    .line 322
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, v2, Landroid/content/AttributionSourceState;->pid:I

    .line 323
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, v2, Landroid/content/AttributionSourceState;->uid:I

    .line 324
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 325
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->packageName:Ljava/lang/String;

    .line 326
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->attributionTag:Ljava/lang/String;

    .line 327
    invoke-virtual {p0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->token:Landroid/os/IBinder;

    .line 328
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Landroid/content/AttributionSourceState;->renouncedPermissions:[Ljava/lang/String;

    .line 329
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    const/4 v5, 0x0

    .line 330
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v7, v6, [Landroid/content/AttributionSourceState;

    move v8, v5

    move v9, v8

    :goto_0
    if-ge v8, v4, :cond_1

    .line 333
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

    .line 336
    new-array v4, v9, [Landroid/content/AttributionSourceState;

    .line 337
    invoke-static {v7, v5, v4, v5, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v7, v4

    .line 340
    :cond_2
    iput-object v7, v2, Landroid/content/AttributionSourceState;->next:[Landroid/content/AttributionSourceState;

    add-int/2addr v0, v1

    .line 341
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    if-eqz v3, :cond_3

    .line 342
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

    .line 306
    :try_start_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 308
    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method static skip(Landroid/os/Parcel;Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 218
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_10

    move v2, v1

    .line 220
    :goto_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5b

    if-ne v3, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 221
    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x4c

    const/4 v5, 0x1

    if-ne v3, v4, :cond_1

    const/16 v3, 0x3b

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    add-int/2addr v2, v5

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 222
    :goto_2
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 223
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    sparse-switch v3, :sswitch_data_0

    :goto_3
    move v5, v4

    goto/16 :goto_4

    :sswitch_0
    const-string v3, "[Ljava/lang/String;"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_3

    :cond_2
    const/16 v5, 0xc

    goto/16 :goto_4

    :sswitch_1
    const-string v3, "Ljava/lang/String;"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_3

    :cond_3
    const/16 v5, 0xb

    goto/16 :goto_4

    :sswitch_2
    const-string v3, "[J"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    const/16 v5, 0xa

    goto/16 :goto_4

    :sswitch_3
    const-string v3, "[I"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    const/16 v5, 0x9

    goto/16 :goto_4

    :sswitch_4
    const-string v3, "[B"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    const/16 v5, 0x8

    goto :goto_4

    :sswitch_5
    const-string v3, "Z"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    goto :goto_3

    :cond_7
    const/4 v5, 0x7

    goto :goto_4

    :sswitch_6
    const-string v3, "S"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_3

    :cond_8
    const/4 v5, 0x6

    goto :goto_4

    :sswitch_7
    const-string v3, "J"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_3

    :cond_9
    const/4 v5, 0x5

    goto :goto_4

    :sswitch_8
    const-string v3, "I"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_3

    :cond_a
    const/4 v5, 0x4

    goto :goto_4

    :sswitch_9
    const-string v3, "F"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    goto :goto_3

    :cond_b
    const/4 v5, 0x3

    goto :goto_4

    :sswitch_a
    const-string v3, "D"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto/16 :goto_3

    :cond_c
    const/4 v5, 0x2

    goto :goto_4

    :sswitch_b
    const-string v3, "C"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    goto/16 :goto_3

    :sswitch_c
    const-string v3, "B"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    goto/16 :goto_3

    :cond_d
    move v5, v0

    :cond_e
    :goto_4
    packed-switch v5, :pswitch_data_0

    .line 234
    const-string v3, "L"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 235
    invoke-virtual {p0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    goto :goto_5

    .line 237
    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "type "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 232
    :pswitch_0
    invoke-virtual {p0}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    goto :goto_5

    .line 228
    :pswitch_1
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    goto :goto_5

    .line 230
    :pswitch_2
    invoke-virtual {p0}, Landroid/os/Parcel;->createLongArray()[J

    goto :goto_5

    .line 229
    :pswitch_3
    invoke-virtual {p0}, Landroid/os/Parcel;->createIntArray()[I

    goto :goto_5

    .line 231
    :pswitch_4
    invoke-virtual {p0}, Landroid/os/Parcel;->createByteArray()[B

    goto :goto_5

    .line 225
    :pswitch_5
    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    goto :goto_5

    .line 226
    :pswitch_6
    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    goto :goto_5

    .line 227
    :pswitch_7
    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    goto :goto_5

    .line 224
    :pswitch_8
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    :goto_5
    move v1, v2

    goto/16 :goto_0

    :cond_10
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x42 -> :sswitch_c
        0x43 -> :sswitch_b
        0x44 -> :sswitch_a
        0x46 -> :sswitch_9
        0x49 -> :sswitch_8
        0x4a -> :sswitch_7
        0x53 -> :sswitch_6
        0x5a -> :sswitch_5
        0xb47 -> :sswitch_4
        0xb4e -> :sswitch_3
        0xb4f -> :sswitch_2
        0x523beb0a -> :sswitch_1
        0x6dccaaa5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_8
        :pswitch_5
        :pswitch_8
        :pswitch_8
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static skipToken(Landroid/os/Parcel;)V
    .locals 0

    .line 209
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 210
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 211
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    .line 212
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    return-void
.end method
