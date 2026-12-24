.class final Lio/mgbaldn/gba/UsbLink;
.super Ljava/lang/Object;
.source "UsbLink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mgbaldn/gba/UsbLink$Logger;
    }
.end annotation


# static fields
.field static final PID_USB_JTAG:I = 0x1001

.field static final VID_ESPRESSIF:I = 0x303a


# instance fields
.field private connection:Landroid/hardware/usb/UsbDeviceConnection;

.field private controlInterface:Landroid/hardware/usb/UsbInterface;

.field private dataInterface:Landroid/hardware/usb/UsbInterface;

.field private in:Landroid/hardware/usb/UsbEndpoint;

.field private final logger:Lio/mgbaldn/gba/UsbLink$Logger;

.field private volatile open:Z

.field private out:Landroid/hardware/usb/UsbEndpoint;

.field private pending:[B

.field private pendingOffset:I

.field private reader:Ljava/lang/Thread;

.field private final received:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$ep0QKhfll6Hxwe0HzrWO2qAguLs(Lio/mgbaldn/gba/UsbLink;Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/UsbLink;->lambda$open$0(Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)V

    return-void
.end method

.method constructor <init>(Lio/mgbaldn/gba/UsbLink$Logger;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    .line 39
    iput-object p1, p0, Lio/mgbaldn/gba/UsbLink;->logger:Lio/mgbaldn/gba/UsbLink$Logger;

    return-void
.end method

.method static find(Landroid/hardware/usb/UsbManager;)Landroid/hardware/usb/UsbDevice;
    .locals 3

    .line 43
    invoke-virtual {p0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbDevice;

    .line 44
    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v1

    const/16 v2, 0x303a

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v1

    const/16 v2, 0x1001

    if-ne v1, v2, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$open$0(Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)V
    .locals 5

    const/16 v0, 0x200

    .line 116
    new-array v1, v0, [B

    .line 117
    :cond_0
    :goto_0
    iget-boolean v2, p0, Lio/mgbaldn/gba/UsbLink;->open:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lio/mgbaldn/gba/UsbLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-ne v2, p1, :cond_1

    const/16 v2, 0x64

    .line 118
    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v2

    if-lez v2, :cond_0

    .line 120
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    .line 121
    iget-object v3, p0, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    monitor-enter v3

    .line 122
    :try_start_0
    iget-object v4, p0, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    invoke-virtual {v4, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 123
    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    return-void
.end method


# virtual methods
.method declared-synchronized close()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 133
    :try_start_0
    iput-boolean v0, p0, Lio/mgbaldn/gba/UsbLink;->open:Z

    .line 134
    iget-object v0, p0, Lio/mgbaldn/gba/UsbLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    const/4 v1, 0x0

    .line 135
    iput-object v1, p0, Lio/mgbaldn/gba/UsbLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v0, :cond_2

    .line 137
    iget-object v1, p0, Lio/mgbaldn/gba/UsbLink;->dataInterface:Landroid/hardware/usb/UsbInterface;

    if-eqz v1, :cond_0

    .line 138
    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z

    .line 140
    :cond_0
    iget-object v1, p0, Lio/mgbaldn/gba/UsbLink;->controlInterface:Landroid/hardware/usb/UsbInterface;

    if-eqz v1, :cond_1

    .line 141
    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z

    .line 143
    :cond_1
    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method isOpen()Z
    .locals 1

    .line 148
    iget-boolean v0, p0, Lio/mgbaldn/gba/UsbLink;->open:Z

    return v0
.end method

.method declared-synchronized open(Landroid/hardware/usb/UsbManager;Landroid/hardware/usb/UsbDevice;)Z
    .locals 18

    move-object/from16 v1, p0

    monitor-enter p0

    .line 53
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lio/mgbaldn/gba/UsbLink;->close()V

    const/4 v0, 0x0

    const/4 v2, 0x0

    move-object v4, v0

    move-object v5, v4

    move v3, v2

    .line 56
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v6

    const/4 v7, 0x2

    if-ge v3, v6, :cond_2

    move-object/from16 v6, p2

    .line 57
    invoke-virtual {v6, v3}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v8

    .line 58
    invoke-virtual {v8}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v9

    if-ne v9, v7, :cond_0

    if-nez v5, :cond_0

    move-object v5, v8

    goto :goto_1

    .line 60
    :cond_0
    invoke-virtual {v8}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v7

    const/16 v9, 0xa

    if-ne v7, v9, :cond_1

    if-nez v4, :cond_1

    move-object v4, v8

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    move-object/from16 v6, p2

    if-nez v4, :cond_3

    .line 65
    iget-object v0, v1, Lio/mgbaldn/gba/UsbLink;->logger:Lio/mgbaldn/gba/UsbLink$Logger;

    const-string v3, "ESP32：设备没有 CDC 数据接口"

    invoke-interface {v0, v3}, Lio/mgbaldn/gba/UsbLink$Logger;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 66
    monitor-exit p0

    return v2

    :cond_3
    move-object v8, v0

    move-object v9, v8

    move v3, v2

    .line 70
    :goto_2
    :try_start_1
    invoke-virtual {v4}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v10

    if-ge v3, v10, :cond_6

    .line 71
    invoke-virtual {v4, v3}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v10

    .line 72
    invoke-virtual {v10}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v11

    if-eq v11, v7, :cond_4

    goto :goto_3

    .line 75
    :cond_4
    invoke-virtual {v10}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v11

    const/16 v12, 0x80

    if-ne v11, v12, :cond_5

    move-object v8, v10

    goto :goto_3

    :cond_5
    move-object v9, v10

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    if-eqz v8, :cond_c

    if-nez v9, :cond_7

    goto/16 :goto_4

    .line 85
    :cond_7
    invoke-virtual/range {p1 .. p2}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v3

    if-nez v3, :cond_8

    .line 87
    iget-object v0, v1, Lio/mgbaldn/gba/UsbLink;->logger:Lio/mgbaldn/gba/UsbLink$Logger;

    const-string v3, "ESP32：无法打开 USB 设备（是否缺少权限？）"

    invoke-interface {v0, v3}, Lio/mgbaldn/gba/UsbLink$Logger;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 88
    monitor-exit p0

    return v2

    :cond_8
    const/4 v6, 0x1

    if-eqz v5, :cond_9

    .line 90
    :try_start_2
    invoke-virtual {v3, v5, v6}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v7

    if-nez v7, :cond_9

    .line 91
    iget-object v7, v1, Lio/mgbaldn/gba/UsbLink;->logger:Lio/mgbaldn/gba/UsbLink$Logger;

    const-string v10, "ESP32：警告，无法占用 CDC 控制接口"

    invoke-interface {v7, v10}, Lio/mgbaldn/gba/UsbLink$Logger;->log(Ljava/lang/String;)V

    .line 93
    :cond_9
    invoke-virtual {v3, v4, v6}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v7

    if-nez v7, :cond_a

    .line 94
    iget-object v0, v1, Lio/mgbaldn/gba/UsbLink;->logger:Lio/mgbaldn/gba/UsbLink$Logger;

    const-string v4, "ESP32：无法占用 CDC 数据接口"

    invoke-interface {v0, v4}, Lio/mgbaldn/gba/UsbLink$Logger;->log(Ljava/lang/String;)V

    .line 95
    invoke-virtual {v3}, Landroid/hardware/usb/UsbDeviceConnection;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 96
    monitor-exit p0

    return v2

    :cond_a
    if-eqz v5, :cond_b

    .line 98
    :try_start_3
    invoke-virtual {v5}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result v2

    :cond_b
    const/4 v7, 0x7

    .line 99
    new-array v15, v7, [B

    fill-array-data v15, :array_0

    const/16 v17, 0x1f4

    const/16 v16, 0x7

    const/16 v11, 0x21

    const/16 v12, 0x20

    const/4 v13, 0x0

    move-object v10, v3

    move v14, v2

    .line 100
    invoke-virtual/range {v10 .. v17}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    const/16 v16, 0x0

    const/16 v17, 0x1f4

    const/16 v11, 0x21

    const/16 v12, 0x22

    const/4 v13, 0x1

    const/4 v15, 0x0

    move-object v10, v3

    move v14, v2

    .line 101
    invoke-virtual/range {v10 .. v17}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    .line 103
    iput-object v3, v1, Lio/mgbaldn/gba/UsbLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 104
    iput-object v5, v1, Lio/mgbaldn/gba/UsbLink;->controlInterface:Landroid/hardware/usb/UsbInterface;

    .line 105
    iput-object v4, v1, Lio/mgbaldn/gba/UsbLink;->dataInterface:Landroid/hardware/usb/UsbInterface;

    .line 106
    iput-object v8, v1, Lio/mgbaldn/gba/UsbLink;->in:Landroid/hardware/usb/UsbEndpoint;

    .line 107
    iput-object v9, v1, Lio/mgbaldn/gba/UsbLink;->out:Landroid/hardware/usb/UsbEndpoint;

    .line 108
    iput-boolean v6, v1, Lio/mgbaldn/gba/UsbLink;->open:Z

    .line 109
    iget-object v2, v1, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    monitor-enter v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 110
    :try_start_4
    iget-object v4, v1, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->clear()V

    .line 111
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 112
    :try_start_5
    iput-object v0, v1, Lio/mgbaldn/gba/UsbLink;->pending:[B

    .line 115
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v3, v8}, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;-><init>(Lio/mgbaldn/gba/UsbLink;Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)V

    const-string v3, "usb-reader"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, v1, Lio/mgbaldn/gba/UsbLink;->reader:Ljava/lang/Thread;

    .line 127
    invoke-virtual {v0, v6}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 128
    iget-object v0, v1, Lio/mgbaldn/gba/UsbLink;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 129
    monitor-exit p0

    return v6

    :catchall_0
    move-exception v0

    .line 111
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw v0

    .line 82
    :cond_c
    :goto_4
    iget-object v0, v1, Lio/mgbaldn/gba/UsbLink;->logger:Lio/mgbaldn/gba/UsbLink$Logger;

    const-string v3, "ESP32：CDC 数据接口没有批量端点"

    invoke-interface {v0, v3}, Lio/mgbaldn/gba/UsbLink$Logger;->log(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 83
    monitor-exit p0

    return v2

    :catchall_1
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    throw v0

    nop

    :array_0
    .array-data 1
        0x0t
        0x10t
        0xet
        0x0t
        0x0t
        0x0t
        0x8t
    .end array-data
.end method

.method public present()Z
    .locals 1

    .line 197
    iget-boolean v0, p0, Lio/mgbaldn/gba/UsbLink;->open:Z

    return v0
.end method

.method public read([B)I
    .locals 5

    .line 155
    iget-boolean v0, p0, Lio/mgbaldn/gba/UsbLink;->open:Z

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    .line 159
    :cond_1
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    .line 160
    iget-object v2, p0, Lio/mgbaldn/gba/UsbLink;->pending:[B

    if-nez v2, :cond_2

    .line 161
    iget-object v2, p0, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    monitor-enter v2

    .line 162
    :try_start_0
    iget-object v3, p0, Lio/mgbaldn/gba/UsbLink;->received:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lio/mgbaldn/gba/UsbLink;->pending:[B

    .line 163
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 164
    iput v0, p0, Lio/mgbaldn/gba/UsbLink;->pendingOffset:I

    if-nez v3, :cond_2

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 163
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 169
    :cond_2
    array-length v2, p1

    sub-int/2addr v2, v1

    iget-object v3, p0, Lio/mgbaldn/gba/UsbLink;->pending:[B

    array-length v3, v3

    iget v4, p0, Lio/mgbaldn/gba/UsbLink;->pendingOffset:I

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 170
    iget-object v3, p0, Lio/mgbaldn/gba/UsbLink;->pending:[B

    iget v4, p0, Lio/mgbaldn/gba/UsbLink;->pendingOffset:I

    invoke-static {v3, v4, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v2

    .line 172
    iget v3, p0, Lio/mgbaldn/gba/UsbLink;->pendingOffset:I

    add-int/2addr v3, v2

    iput v3, p0, Lio/mgbaldn/gba/UsbLink;->pendingOffset:I

    .line 173
    iget-object v2, p0, Lio/mgbaldn/gba/UsbLink;->pending:[B

    array-length v2, v2

    if-lt v3, v2, :cond_1

    const/4 v2, 0x0

    .line 174
    iput-object v2, p0, Lio/mgbaldn/gba/UsbLink;->pending:[B

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method public write([BI)Z
    .locals 9

    .line 181
    iget-object v6, p0, Lio/mgbaldn/gba/UsbLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 182
    iget-boolean v0, p0, Lio/mgbaldn/gba/UsbLink;->open:Z

    const/4 v7, 0x0

    if-eqz v0, :cond_3

    if-nez v6, :cond_0

    goto :goto_1

    :cond_0
    move v8, v7

    :goto_0
    if-ge v8, p2, :cond_2

    .line 187
    iget-object v1, p0, Lio/mgbaldn/gba/UsbLink;->out:Landroid/hardware/usb/UsbEndpoint;

    sub-int v4, p2, v8

    const/16 v5, 0x7d0

    move-object v0, v6

    move-object v2, p1

    move v3, v8

    invoke-virtual/range {v0 .. v5}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BIII)I

    move-result v0

    if-gtz v0, :cond_1

    return v7

    :cond_1
    add-int/2addr v8, v0

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v7
.end method
