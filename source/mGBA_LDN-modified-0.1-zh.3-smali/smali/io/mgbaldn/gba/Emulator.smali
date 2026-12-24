.class final Lio/mgbaldn/gba/Emulator;
.super Ljava/lang/Object;
.source "Emulator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mgbaldn/gba/Emulator$FrameListener;,
        Lio/mgbaldn/gba/Emulator$StatsListener;
    }
.end annotation


# static fields
.field static final VIDEO_H:I = 0xe0

.field static final VIDEO_W:I = 0x100


# instance fields
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final listener:Lio/mgbaldn/gba/Emulator$FrameListener;

.field private volatile loaded:Z

.field final lock:Ljava/lang/Object;

.field private volatile paused:Z

.field private volatile running:Z

.field private volatile stats:Lio/mgbaldn/gba/Emulator$StatsListener;

.field private thread:Ljava/lang/Thread;

.field private final video:Ljava/nio/ByteBuffer;


# direct methods
.method public static synthetic $r8$lambda$5lVm8ICTBVLOFbeEfbkqlINXyvo(Lio/mgbaldn/gba/Emulator;)V
    .locals 0

    invoke-direct {p0}, Lio/mgbaldn/gba/Emulator;->loop()V

    return-void
.end method

.method constructor <init>(Lio/mgbaldn/gba/Emulator$FrameListener;)V
    .locals 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    const v0, 0x38000

    .line 27
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lio/mgbaldn/gba/Emulator;->video:Ljava/nio/ByteBuffer;

    const/16 v0, 0xe0

    .line 28
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x100

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lio/mgbaldn/gba/Emulator;->bitmap:Landroid/graphics/Bitmap;

    .line 37
    iput-object p1, p0, Lio/mgbaldn/gba/Emulator;->listener:Lio/mgbaldn/gba/Emulator$FrameListener;

    const/4 p1, 0x0

    .line 38
    invoke-virtual {v0, p1}, Landroid/graphics/Bitmap;->setHasAlpha(Z)V

    return-void
.end method

.method private loop()V
    .locals 15

    .line 117
    iget-object v0, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_0
    invoke-static {}, Lio/mgbaldn/gba/Native;->sampleRate()I

    move-result v1

    .line 119
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 120
    invoke-direct {p0, v1}, Lio/mgbaldn/gba/Emulator;->newTrack(I)Landroid/media/AudioTrack;

    move-result-object v0

    const/16 v1, 0x2000

    .line 121
    new-array v1, v1, [S

    .line 123
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    .line 125
    :goto_0
    iget-boolean v7, p0, Lio/mgbaldn/gba/Emulator;->running:Z

    if-eqz v7, :cond_8

    .line 126
    iget-boolean v7, p0, Lio/mgbaldn/gba/Emulator;->paused:Z

    if-eqz v7, :cond_1

    if-nez v5, :cond_0

    .line 128
    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 129
    invoke-virtual {v0}, Landroid/media/AudioTrack;->flush()V

    const/4 v5, 0x1

    :cond_0
    const-wide/16 v7, 0x28

    .line 132
    invoke-static {v7, v8}, Lio/mgbaldn/gba/Emulator;->sleep(J)V

    goto :goto_0

    :cond_1
    if-eqz v5, :cond_2

    .line 136
    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    move v5, v4

    .line 143
    :cond_2
    iget-object v7, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v7

    .line 144
    :try_start_1
    iget-boolean v8, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    if-nez v8, :cond_3

    .line 145
    monitor-exit v7

    goto/16 :goto_2

    .line 147
    :cond_3
    invoke-static {v1}, Lio/mgbaldn/gba/Native;->runFrame([S)I

    move-result v8

    .line 148
    invoke-static {}, Lio/mgbaldn/gba/Native;->width()I

    move-result v9

    .line 149
    invoke-static {}, Lio/mgbaldn/gba/Native;->height()I

    move-result v10

    .line 150
    invoke-static {}, Lio/mgbaldn/gba/Native;->frameCounter()I

    move-result v11

    .line 151
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 152
    iget-object v7, p0, Lio/mgbaldn/gba/Emulator;->video:Ljava/nio/ByteBuffer;

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 153
    iget-object v7, p0, Lio/mgbaldn/gba/Emulator;->bitmap:Landroid/graphics/Bitmap;

    iget-object v12, p0, Lio/mgbaldn/gba/Emulator;->video:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v12}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 154
    iget-object v7, p0, Lio/mgbaldn/gba/Emulator;->listener:Lio/mgbaldn/gba/Emulator$FrameListener;

    iget-object v12, p0, Lio/mgbaldn/gba/Emulator;->bitmap:Landroid/graphics/Bitmap;

    invoke-interface {v7, v12, v9, v10, v11}, Lio/mgbaldn/gba/Emulator$FrameListener;->onFrame(Landroid/graphics/Bitmap;III)V

    add-int/lit8 v6, v6, 0x1

    .line 156
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    sub-long v11, v9, v2

    const-wide/32 v13, 0x3b9aca00

    cmp-long v7, v11, v13

    if-ltz v7, :cond_6

    int-to-double v2, v6

    const-wide v6, 0x41cdcd6500000000L    # 1.0E9

    mul-double/2addr v2, v6

    long-to-double v6, v11

    div-double/2addr v2, v6

    .line 158
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v2, v2

    .line 161
    iget-object v3, p0, Lio/mgbaldn/gba/Emulator;->stats:Lio/mgbaldn/gba/Emulator$StatsListener;

    if-eqz v3, :cond_4

    .line 163
    invoke-interface {v3, v2}, Lio/mgbaldn/gba/Emulator$StatsListener;->onStats(I)V

    .line 165
    :cond_4
    iget-object v7, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v7

    .line 166
    :try_start_2
    iget-boolean v3, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    if-eqz v3, :cond_5

    .line 167
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "wall="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-wide/32 v13, 0xf4240

    rem-long/2addr v11, v13

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "ms fps="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lio/mgbaldn/gba/Native;->traceNote(Ljava/lang/String;)V

    .line 169
    :cond_5
    monitor-exit v7

    move v6, v4

    move-wide v2, v9

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :cond_6
    :goto_1
    if-lez v8, :cond_7

    mul-int/lit8 v8, v8, 0x2

    .line 172
    invoke-virtual {v0, v1, v4, v8}, Landroid/media/AudioTrack;->write([SII)I

    goto/16 :goto_0

    :cond_7
    const-wide/16 v7, 0x10

    .line 174
    invoke-static {v7, v8}, Lio/mgbaldn/gba/Emulator;->sleep(J)V

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    .line 151
    :try_start_3
    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 177
    :cond_8
    :goto_2
    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 178
    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    return-void

    :catchall_2
    move-exception v1

    .line 119
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v1
.end method

.method private newTrack(I)Landroid/media/AudioTrack;
    .locals 6

    const/16 v0, 0xc

    const/4 v1, 0x2

    .line 101
    invoke-static {p1, v0, v1}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v2

    .line 102
    new-instance v3, Landroid/media/AudioTrack$Builder;

    invoke-direct {v3}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v4, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v4}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v5, 0xe

    .line 103
    invoke-virtual {v4, v5}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    .line 104
    invoke-virtual {v4, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v4

    .line 103
    invoke-virtual {v3, v4}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v3

    new-instance v4, Landroid/media/AudioFormat$Builder;

    invoke-direct {v4}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 105
    invoke-virtual {v4, p1}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v1

    .line 106
    invoke-virtual {v1, v0}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    .line 105
    invoke-virtual {v3, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    div-int/lit8 p1, p1, 0x3c

    mul-int/lit8 p1, p1, 0x10

    .line 107
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 108
    invoke-virtual {p1, v0}, Landroid/media/AudioTrack$Builder;->setPerformanceMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object p1

    .line 109
    invoke-virtual {p1, v0}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object p1

    .line 110
    invoke-virtual {p1}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object p1

    .line 111
    invoke-virtual {p1}, Landroid/media/AudioTrack;->play()V

    return-object p1
.end method

.method private static sleep(J)V
    .locals 0

    .line 183
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 185
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :goto_0
    return-void
.end method

.method private start()V
    .locals 3

    const/4 v0, 0x1

    .line 75
    iput-boolean v0, p0, Lio/mgbaldn/gba/Emulator;->running:Z

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lio/mgbaldn/gba/Emulator;->paused:Z

    .line 77
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/mgbaldn/gba/Emulator$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/Emulator$$ExternalSyntheticLambda0;-><init>(Lio/mgbaldn/gba/Emulator;)V

    const-string v2, "emulator"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lio/mgbaldn/gba/Emulator;->thread:Ljava/lang/Thread;

    .line 78
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method isLoaded()Z
    .locals 1

    .line 46
    iget-boolean v0, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    return v0
.end method

.method load(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 50
    invoke-virtual {p0}, Lio/mgbaldn/gba/Emulator;->stop()V

    .line 52
    iget-object v0, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 53
    :try_start_0
    iget-object v1, p0, Lio/mgbaldn/gba/Emulator;->video:Ljava/nio/ByteBuffer;

    invoke-static {p1, p2, v1}, Lio/mgbaldn/gba/Native;->load(Ljava/lang/String;Ljava/lang/String;Ljava/nio/ByteBuffer;)Z

    move-result p1

    .line 54
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    iput-boolean p1, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    if-eqz p1, :cond_0

    .line 57
    invoke-direct {p0}, Lio/mgbaldn/gba/Emulator;->start()V

    :cond_0
    return p1

    :catchall_0
    move-exception p1

    .line 54
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method reset()V
    .locals 2

    .line 63
    iget-object v0, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_0
    iget-boolean v1, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    if-eqz v1, :cond_0

    .line 65
    invoke-static {}, Lio/mgbaldn/gba/Native;->reset()V

    .line 67
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method setPaused(Z)V
    .locals 0

    .line 71
    iput-boolean p1, p0, Lio/mgbaldn/gba/Emulator;->paused:Z

    return-void
.end method

.method setStatsListener(Lio/mgbaldn/gba/Emulator$StatsListener;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lio/mgbaldn/gba/Emulator;->stats:Lio/mgbaldn/gba/Emulator$StatsListener;

    return-void
.end method

.method stop()V
    .locals 4

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Lio/mgbaldn/gba/Emulator;->running:Z

    .line 83
    iget-object v1, p0, Lio/mgbaldn/gba/Emulator;->thread:Ljava/lang/Thread;

    const/4 v2, 0x0

    .line 84
    iput-object v2, p0, Lio/mgbaldn/gba/Emulator;->thread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    const-wide/16 v2, 0xbb8

    .line 87
    :try_start_0
    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 89
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 92
    :cond_0
    :goto_0
    iget-object v1, p0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 93
    :try_start_1
    iget-boolean v2, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    if-eqz v2, :cond_1

    .line 94
    invoke-static {}, Lio/mgbaldn/gba/Native;->unload()V

    .line 95
    iput-boolean v0, p0, Lio/mgbaldn/gba/Emulator;->loaded:Z

    .line 97
    :cond_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
