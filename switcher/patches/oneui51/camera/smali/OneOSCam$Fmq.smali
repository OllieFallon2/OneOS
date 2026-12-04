.class final Lcom/android/internal/oneos/OneOSCam$Fmq;
.super Ljava/lang/Object;
.source "OneOSCam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/oneos/OneOSCam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Fmq"
.end annotation


# static fields
.field private static sMmap:Ljava/lang/reflect/Method;

.field private static sPeekBytes:Ljava/lang/reflect/Method;

.field private static sPeekLong:Ljava/lang/reflect/Method;

.field private static sPokeLong:Ljava/lang/reflect/Method;


# instance fields
.field final capacity:J

.field final data:J

.field final readPtr:J

.field final writePtr:J


# direct methods
.method constructor <init>(JJJJ)V
    .locals 0

    .line 417
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 418
    iput-wide p1, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->readPtr:J

    .line 419
    iput-wide p3, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->writePtr:J

    .line 420
    iput-wide p5, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->data:J

    .line 421
    iput-wide p7, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->capacity:J

    return-void
.end method

.method static init()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 427
    sget-object v0, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekLong:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    return-void

    .line 428
    :cond_0
    const-string v0, "libcore.io.Memory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x2

    .line 429
    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "peekLong"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekLong:Ljava/lang/reflect/Method;

    const/4 v2, 0x3

    .line 430
    new-array v3, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v5

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v1

    const-string v6, "pokeLong"

    invoke-virtual {v0, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPokeLong:Ljava/lang/reflect/Method;

    const/4 v3, 0x4

    .line 431
    new-array v6, v3, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    const-class v7, [B

    aput-object v7, v6, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    const-string v7, "peekByteArray"

    invoke-virtual {v0, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekBytes:Ljava/lang/reflect/Method;

    .line 432
    const-string v0, "android.system.Os"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v6, 0x6

    new-array v6, v6, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v4, v6, v5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v6, v1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v6, v2

    const-class v1, Ljava/io/FileDescriptor;

    aput-object v1, v6, v3

    const/4 v1, 0x5

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v6, v1

    const-string v1, "mmap"

    invoke-virtual {v0, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/internal/oneos/OneOSCam$Fmq;->sMmap:Ljava/lang/reflect/Method;

    return-void
.end method

.method static map(Ljava/io/FileDescriptor;JJ)J
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-wide/16 v0, -0x1000

    and-long/2addr v0, p1

    sub-long/2addr p1, v0

    .line 440
    sget-object v2, Lcom/android/internal/oneos/OneOSCam$Fmq;->sMmap:Ljava/lang/reflect/Method;

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    add-long/2addr p3, p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    sget p3, Landroid/system/OsConstants;->PROT_READ:I

    sget p4, Landroid/system/OsConstants;->PROT_WRITE:I

    or-int/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget p3, Landroid/system/OsConstants;->MAP_SHARED:I

    .line 441
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    move-object v9, p0

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p3, 0x0

    .line 440
    invoke-virtual {v2, p3, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    add-long/2addr p3, p1

    return-wide p3
.end method

.method static parse(Landroid/os/Parcel;)Lcom/android/internal/oneos/OneOSCam$Fmq;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 463
    invoke-static {}, Lcom/android/internal/oneos/OneOSCam$Fmq;->init()V

    .line 464
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 465
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 466
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    const/4 v4, 0x0

    .line 467
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-array v5, v3, [I

    .line 468
    new-array v6, v3, [I

    .line 469
    new-array v7, v3, [J

    move v8, v4

    :goto_0
    if-ge v8, v3, :cond_1

    .line 471
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v9

    if-nez v9, :cond_0

    goto :goto_1

    .line 472
    :cond_0
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v9

    .line 473
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 474
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v11

    aput v11, v5, v8

    .line 475
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v11

    aput v11, v6, v8

    .line 476
    invoke-virtual {v0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v11

    aput-wide v11, v7, v8

    add-int/2addr v9, v10

    .line 477
    invoke-virtual {v0, v9}, Landroid/os/Parcel;->setDataPosition(I)V

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 479
    :cond_1
    new-array v8, v4, [Landroid/os/ParcelFileDescriptor;

    .line 480
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v9

    if-eqz v9, :cond_4

    .line 481
    invoke-virtual {v0}, Landroid/os/Parcel;->dataPosition()I

    move-result v8

    .line 482
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 483
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 484
    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    new-array v11, v10, [Landroid/os/ParcelFileDescriptor;

    move v12, v4

    :goto_2
    if-ge v12, v10, :cond_3

    .line 486
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v13

    if-eqz v13, :cond_2

    sget-object v13, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v13, v0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/os/ParcelFileDescriptor;

    aput-object v13, v11, v12

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 488
    :cond_3
    invoke-virtual {v0}, Landroid/os/Parcel;->createIntArray()[I

    add-int/2addr v8, v9

    .line 489
    invoke-virtual {v0, v8}, Landroid/os/Parcel;->setDataPosition(I)V

    move-object v8, v11

    .line 491
    :cond_4
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 492
    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v10

    add-int/2addr v1, v2

    .line 493
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    const/4 v0, 0x3

    if-lt v3, v0, :cond_5

    const/4 v0, 0x1

    if-ne v9, v0, :cond_5

    .line 497
    aget v1, v5, v4

    aget-object v1, v8, v1

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    aget v2, v6, v4

    int-to-long v2, v2

    aget-wide v11, v7, v4

    invoke-static {v1, v2, v3, v11, v12}, Lcom/android/internal/oneos/OneOSCam$Fmq;->map(Ljava/io/FileDescriptor;JJ)J

    move-result-wide v14

    .line 498
    aget v1, v5, v0

    aget-object v1, v8, v1

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    aget v2, v6, v0

    int-to-long v2, v2

    aget-wide v11, v7, v0

    invoke-static {v1, v2, v3, v11, v12}, Lcom/android/internal/oneos/OneOSCam$Fmq;->map(Ljava/io/FileDescriptor;JJ)J

    move-result-wide v16

    const/4 v0, 0x2

    .line 499
    aget v1, v5, v0

    aget-object v1, v8, v1

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    aget v2, v6, v0

    int-to-long v2, v2

    aget-wide v4, v7, v0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/internal/oneos/OneOSCam$Fmq;->map(Ljava/io/FileDescriptor;JJ)J

    move-result-wide v18

    .line 500
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "result FMQ mapped: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-wide v2, v7, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " bytes, flags "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v8

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " fd(s)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OneOSCam"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 501
    new-instance v13, Lcom/android/internal/oneos/OneOSCam$Fmq;

    aget-wide v20, v7, v0

    invoke-direct/range {v13 .. v21}, Lcom/android/internal/oneos/OneOSCam$Fmq;-><init>(JJJJ)V

    return-object v13

    .line 495
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MQDescriptor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " grantors, quantum "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method declared-synchronized read(J)[B
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "result FMQ: "

    monitor-enter p0

    .line 446
    :try_start_0
    sget-object v1, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekLong:Ljava/lang/reflect/Method;

    iget-wide v2, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->writePtr:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 447
    sget-object v5, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekLong:Ljava/lang/reflect/Method;

    iget-wide v6, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->readPtr:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long v7, v1, v5

    cmp-long v9, v7, p1

    if-ltz v9, :cond_2

    const-wide/16 v9, 0x0

    cmp-long v9, p1, v9

    if-lez v9, :cond_2

    .line 448
    iget-wide v9, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->capacity:J

    cmp-long v11, p1, v9

    if-lez v11, :cond_0

    goto :goto_0

    :cond_0
    long-to-int v0, p1

    .line 452
    new-array v1, v0, [B

    .line 453
    rem-long v7, v5, v9

    sub-long/2addr v9, v7

    .line 454
    invoke-static {p1, p2, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v2, v9

    .line 455
    sget-object v9, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekBytes:Ljava/lang/reflect/Method;

    iget-wide v10, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->data:J

    add-long/2addr v10, v7

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v7, v1, v8, v10}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v9, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    int-to-long v7, v2

    cmp-long v7, v7, p1

    if-gez v7, :cond_1

    .line 456
    sget-object v7, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPeekBytes:Ljava/lang/reflect/Method;

    iget-wide v8, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->data:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v8, v1, v9, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v7, v4, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    :cond_1
    sget-object v0, Lcom/android/internal/oneos/OneOSCam$Fmq;->sPokeLong:Ljava/lang/reflect/Method;

    iget-wide v7, p0, Lcom/android/internal/oneos/OneOSCam$Fmq;->readPtr:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    add-long/2addr v5, p1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {v2, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v4, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 458
    monitor-exit p0

    return-object v1

    .line 449
    :cond_2
    :goto_0
    :try_start_1
    const-string v3, "OneOSCam"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " bytes asked, "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " there (read "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", write "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 450
    monitor-exit p0

    return-object v4

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method
