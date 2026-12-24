.class Lio/mgbaldn/gba/MainActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mgbaldn/gba/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mgbaldn/gba/MainActivity;


# direct methods
.method constructor <init>(Lio/mgbaldn/gba/MainActivity;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity$1;->this$0:Lio/mgbaldn/gba/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 83
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 84
    const-string v0, "io.mgbaldn.gba.USB_PERMISSION"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 85
    const-string p1, "device"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/hardware/usb/UsbDevice;

    .line 86
    const-string v0, "permission"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    .line 87
    iget-object p2, p0, Lio/mgbaldn/gba/MainActivity$1;->this$0:Lio/mgbaldn/gba/MainActivity;

    invoke-static {p2, p1}, Lio/mgbaldn/gba/MainActivity;->-$$Nest$mopenUsb(Lio/mgbaldn/gba/MainActivity;Landroid/hardware/usb/UsbDevice;)V

    goto :goto_0

    .line 89
    :cond_0
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity$1;->this$0:Lio/mgbaldn/gba/MainActivity;

    const-string p2, "USB 权限被拒绝；没有该权限无法使用 ESP32。"

    invoke-static {p1, p2}, Lio/mgbaldn/gba/MainActivity;->-$$Nest$mtoast(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 91
    :cond_1
    const-string p2, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 92
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity$1;->this$0:Lio/mgbaldn/gba/MainActivity;

    invoke-static {p1}, Lio/mgbaldn/gba/MainActivity;->-$$Nest$fgetusbLink(Lio/mgbaldn/gba/MainActivity;)Lio/mgbaldn/gba/UsbLink;

    move-result-object p1

    invoke-virtual {p1}, Lio/mgbaldn/gba/UsbLink;->close()V

    .line 93
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity$1;->this$0:Lio/mgbaldn/gba/MainActivity;

    invoke-static {p1}, Lio/mgbaldn/gba/MainActivity;->-$$Nest$mrefreshStatus(Lio/mgbaldn/gba/MainActivity;)V

    goto :goto_0

    .line 94
    :cond_2
    const-string p2, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 95
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity$1;->this$0:Lio/mgbaldn/gba/MainActivity;

    invoke-static {p1, v1}, Lio/mgbaldn/gba/MainActivity;->-$$Nest$mconnectUsb(Lio/mgbaldn/gba/MainActivity;Z)V

    :cond_3
    :goto_0
    return-void
.end method
