.class public final synthetic Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lio/mgbaldn/gba/UsbLink;

.field public final synthetic f$1:Landroid/hardware/usb/UsbDeviceConnection;

.field public final synthetic f$2:Landroid/hardware/usb/UsbEndpoint;


# direct methods
.method public synthetic constructor <init>(Lio/mgbaldn/gba/UsbLink;Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;->f$0:Lio/mgbaldn/gba/UsbLink;

    iput-object p2, p0, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/usb/UsbDeviceConnection;

    iput-object p3, p0, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;->f$2:Landroid/hardware/usb/UsbEndpoint;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;->f$0:Lio/mgbaldn/gba/UsbLink;

    iget-object v1, p0, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lio/mgbaldn/gba/UsbLink$$ExternalSyntheticLambda0;->f$2:Landroid/hardware/usb/UsbEndpoint;

    invoke-static {v0, v1, v2}, Lio/mgbaldn/gba/UsbLink;->$r8$lambda$ep0QKhfll6Hxwe0HzrWO2qAguLs(Lio/mgbaldn/gba/UsbLink;Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)V

    return-void
.end method
