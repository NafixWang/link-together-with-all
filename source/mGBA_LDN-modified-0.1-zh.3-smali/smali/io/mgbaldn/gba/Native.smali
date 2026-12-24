.class final Lio/mgbaldn/gba/Native;
.super Ljava/lang/Object;
.source "Native.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const-string v0, "mgbaldn"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static native frameCounter()I
.end method

.method static native height()I
.end method

.method static native load(Ljava/lang/String;Ljava/lang/String;Ljava/nio/ByteBuffer;)Z
.end method

.method static native reset()V
.end method

.method static native runFrame([S)I
.end method

.method static native sampleRate()I
.end method

.method static native setAdapter(I)Z
.end method

.method static native setFrameBlending(Z)V
.end method

.method static native setKeys(I)V
.end method

.method static native setSaveDir(Ljava/lang/String;)V
.end method

.method static native setTrace(Ljava/lang/String;)V
.end method

.method static native setUsbLink(Lio/mgbaldn/gba/UsbLink;)V
.end method

.method static native traceNote(Ljava/lang/String;)V
.end method

.method static native unload()V
.end method

.method static native usbConnected()V
.end method

.method static native width()I
.end method
