.class public Lio/mgbaldn/gba/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lio/mgbaldn/gba/UsbLink$Logger;


# static fields
.field private static final ACTION_PERMISSION:Ljava/lang/String; = "io.mgbaldn.gba.USB_PERMISSION"

.field private static final ADAPTER_ESP32:I = 0x1

.field private static final ADAPTER_OFF:I = 0x0

.field private static final DEFAULT_COLORS:[I

.field private static final PANEL_NAMES:[Ljava/lang/String;

.field private static final PRESET_COLORS:[I

.field private static final PRESET_NAMES:[Ljava/lang/String;

.field private static final REQUEST_BACKGROUND:I = 0x4

.field private static final REQUEST_EXPORT:I = 0x3

.field private static final REQUEST_PANEL_LEFT:I = 0x5

.field private static final REQUEST_PANEL_RIGHT:I = 0x6

.field private static final REQUEST_ROM:I = 0x1

.field private static final REQUEST_SAVE:I = 0x2


# instance fields
.field private adapter:I

.field private baseDir:Ljava/io/File;

.field private colorMode:I

.field private colors:[I

.field private controlsOpacity:I

.field private controlsShown:Z

.field private volatile currentFps:I

.field private currentRom:Ljava/lang/String;

.field private emulator:Lio/mgbaldn/gba/Emulator;

.field private frameBlend:Z

.field private gameView:Lio/mgbaldn/gba/GameView;

.field private menuButton:Landroid/widget/TextView;

.field private pixelMode:I

.field private prefs:Landroid/content/SharedPreferences;

.field private romDir:Ljava/io/File;

.field private saturation:I

.field private saveDir:Ljava/io/File;

.field private scanlineStrength:I

.field private scanlines:Z

.field private sharedStorage:Z

.field private showEspStatus:Z

.field private showFps:Z

.field private showFrameCounter:Z

.field private status:Landroid/widget/TextView;

.field private traceFile:Ljava/io/File;

.field private usbLink:Lio/mgbaldn/gba/UsbLink;

.field private usbManager:Landroid/hardware/usb/UsbManager;

.field private final usbReceiver:Landroid/content/BroadcastReceiver;

.field private vScanlineStrength:I

.field private vScanlines:Z


# direct methods
.method public static synthetic $r8$lambda$-BWuN0euLvMXKjHTw6lit7-__u8(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$chooseEachPanel$8(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$-WW1GzW2Ux6IzrZyDcF2seY5CSE(Lio/mgbaldn/gba/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$22(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$-nUTtAcGAniJz-6usf1-kYgz1Do(Lio/mgbaldn/gba/MainActivity;Landroid/net/Uri;Ljava/lang/String;Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/mgbaldn/gba/MainActivity;->lambda$importPicture$41(Landroid/net/Uri;Ljava/lang/String;Ljava/util/function/Consumer;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0Qu2w91bmWYdSXakMYEGwKSp8Sc(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$17(Landroid/widget/Button;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2-zGz8vwVVv-C0UoGlrEKQ5CceE(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$chooseColors$35(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2vCseihzkiJ7XCpFBChBuSXzLz4(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$chooseVerticalPanelColor$6(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2ynH0lHSJQwnRnJ4OqGNTBtM8QQ(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$14(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$42QgySPulJc1ReAbwN4yiyfCWpg(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$20(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$6ApLIMEiAp-1eqZ8yBfTmKbIKqQ(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$choosePanelColors$7(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$73imjXXeFKqIp-VQhx6K3H52TAY(Lio/mgbaldn/gba/MainActivity;Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/mgbaldn/gba/MainActivity;->lambda$editColor$37(Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$7nAmFszY5TDlOO_cdJZZEyjq560(Lio/mgbaldn/gba/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->lambda$applyFrameCounter$13()V

    return-void
.end method

.method public static synthetic $r8$lambda$8Elz5mNCf4Ay-6I-iMTK8uJvIME(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$28(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$AvCiIOxKPqk15XF2U29GmvLefLE(Lio/mgbaldn/gba/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->lambda$shareLog$50()V

    return-void
.end method

.method public static synthetic $r8$lambda$Czq_pJeQxLSzd2SyBUEaDSf5UKA(Lio/mgbaldn/gba/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$34(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$DXPnU3F727sxxsIAAICEKwauZ7U(Lio/mgbaldn/gba/MainActivity;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$importFiles$47(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GfKp_Ss5RZjKaY_X0WAHpVtlsLc(Lio/mgbaldn/gba/MainActivity;Ljava/io/File;Ljava/util/function/Consumer;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$loadPicture$44(Ljava/io/File;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HHGubOUqY95siXgSwhOViNFYHMw(Lio/mgbaldn/gba/MainActivity;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/mgbaldn/gba/MainActivity;->lambda$chooseVerticalPanelColor$5(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$IWBgM8riSWlzgBNGi3GfwEb-8RY(Lio/mgbaldn/gba/MainActivity;ILandroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$importPanel$39(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IjQUfAmM01oHuLaxUnxa3q_iXWw(Lio/mgbaldn/gba/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$24(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ik7bvPRBC1sMR28L6qsibyvpGgI(Lio/mgbaldn/gba/MainActivity;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$fillPanelPictures$11(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IssyCL0tzoIik0xharjCT9tYPSQ(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$29(Landroid/widget/Button;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$J4ziXl7_finf4ivE-NTy7NqB0wE(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$chooseAdapter$45(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$KQiSP2Yn6oTsza53E6DQNUi7Svg(Lio/mgbaldn/gba/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$25(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KnZ_psY8Io7qbnEo0VemUABnW_o(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$askForFolderAccess$2(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$LX71UvJQiezwJDDgSQEdmuV6fsc(Lio/mgbaldn/gba/MainActivity;Ljava/util/List;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$importFiles$48(Ljava/util/List;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$Lb4G8towvEc4RPTrEEoykoJ7sJo(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$showMenu$4(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$LvvaMqVxBHa9-ERa1MGdcvsbhY0(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$15(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$MEB91CR7-xWCARPUpuzw6mKgmaA(Lio/mgbaldn/gba/MainActivity;ILjava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/mgbaldn/gba/MainActivity;->lambda$fillPanelPictures$12(ILjava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NVV9NyIMAZzGwmPDp-0SKXQQW0g(Lio/mgbaldn/gba/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$21(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ozr1gkQ-p6rQPHN-LsdiL2pfRRM(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$about$46(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ptr5xs_-Mb02A9nd-R8AEH-Nu-U(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$editPanelColor$10(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$UNp17cSy9IeSd1ENq-NlovLX4Yg(Lio/mgbaldn/gba/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$32(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YybWIKcvKSu7a8dbdSA-0VypaYA(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$toast$51(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c8-ApA1_CyXuNOg6fNn1OEX0HNw(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$18(Landroid/widget/Button;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fz0CD4_1JVI0w8B2wap3Mv5ArQY(Lio/mgbaldn/gba/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$27(Landroid/widget/LinearLayout;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$gRK7P5pUpdjLMT1ODM2ULizLXGI(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$chooseButtonColor$36(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$gfuugmZeyXZPoqhFP7KyvIuyUSc(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$shareLog$49(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iaEBh6Cba-fjKqE-P2cq2ONoLOI(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$30(Landroid/widget/Button;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kn8wQoXw_Z1zGHIf--zN0HX3iuU(Lio/mgbaldn/gba/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$23(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$neysVUnC_EDiDQxdp5euoyeapyI(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$16(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$oYSnVP9e02sO9bakE7c9i0JFh00(Lio/mgbaldn/gba/MainActivity;ILandroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$loadBackground$42(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p7JGiUe98c1_IeJ8FDZgEIJsmfI(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$26(Landroid/widget/Button;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pziJrmB3ZJalTKxduwfX4cjtNDc(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$refreshStatus$3(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qEdePqvCxA5lew3bdcSi_m1AUvg(Lio/mgbaldn/gba/MainActivity;Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lio/mgbaldn/gba/MainActivity;->lambda$editPanelColor$9(Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$sPGZ6MESnQVPY-_j1DQY6T9dL4k(Lio/mgbaldn/gba/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$onCreate$0(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$stXUQnj62bpnG6xunfBW2cox_CA(Lio/mgbaldn/gba/MainActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$editColor$38(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$thodBs-je3i5ZVRAN7R8E28-zYE(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$33(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$uy5EfHp9J9EVDIj9Whh1OpRn-2c(Lio/mgbaldn/gba/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$onCreate$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wY3EMghkF-f-zq6TKfw3CTMfZLU(Lio/mgbaldn/gba/MainActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$31(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$y6WSjnnak37IriynjaVKt0wfQvo(Lio/mgbaldn/gba/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->lambda$displaySettings$19(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetusbLink(Lio/mgbaldn/gba/MainActivity;)Lio/mgbaldn/gba/UsbLink;
    .locals 0

    iget-object p0, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mconnectUsb(Lio/mgbaldn/gba/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->connectUsb(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenUsb(Lio/mgbaldn/gba/MainActivity;Landroid/hardware/usb/UsbDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->openUsb(Landroid/hardware/usb/UsbDevice;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshStatus(Lio/mgbaldn/gba/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoast(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x7

    .line 46
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lio/mgbaldn/gba/MainActivity;->DEFAULT_COLORS:[I

    const/16 v1, 0x9

    .line 451
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "白色（默认）"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "黑色"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "GBA 靛蓝"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const/4 v3, 0x3

    const-string v7, "GBC 青绿"

    aput-object v7, v2, v3

    const/4 v3, 0x4

    const-string v7, "GBC 莓果"

    aput-object v7, v2, v3

    const/4 v3, 0x5

    const-string v7, "GBC 蒲公英"

    aput-object v7, v2, v3

    const/4 v3, 0x6

    const-string v7, "GBC 奇异果"

    aput-object v7, v2, v3

    const-string v3, "GBC 葡萄"

    aput-object v3, v2, v0

    const/16 v0, 0x8

    const-string v3, "初音绿"

    aput-object v3, v2, v0

    sput-object v2, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    .line 453
    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lio/mgbaldn/gba/MainActivity;->PRESET_COLORS:[I

    .line 563
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "左侧面板"

    aput-object v1, v0, v4

    const-string v1, "右侧面板"

    aput-object v1, v0, v5

    sput-object v0, Lio/mgbaldn/gba/MainActivity;->PANEL_NAMES:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_1
    .array-data 4
        -0x1
        -0x1000000
        -0x95b037
        -0xd44a50
        -0x3dbe83
        -0xd3dd0
        -0x642cb5
        -0x75b04d
        -0xff4d57
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    const/4 v1, 0x1

    .line 59
    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showFps:Z

    .line 60
    iput-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->showFrameCounter:Z

    .line 61
    iput v0, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    const/16 v2, 0x64

    .line 62
    iput v2, p0, Lio/mgbaldn/gba/MainActivity;->saturation:I

    .line 64
    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showEspStatus:Z

    .line 70
    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->controlsShown:Z

    const/16 v1, 0x23

    .line 71
    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->controlsOpacity:I

    .line 73
    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->scanlineStrength:I

    .line 75
    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->vScanlineStrength:I

    .line 76
    iput v0, p0, Lio/mgbaldn/gba/MainActivity;->pixelMode:I

    .line 78
    sget-object v0, Lio/mgbaldn/gba/MainActivity;->DEFAULT_COLORS:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    .line 80
    new-instance v0, Lio/mgbaldn/gba/MainActivity$1;

    invoke-direct {v0, p0}, Lio/mgbaldn/gba/MainActivity$1;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    iput-object v0, p0, Lio/mgbaldn/gba/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private about()V
    .locals 4

    .line 938
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 939
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n\n游戏："

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n存档："

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lio/mgbaldn/gba/MainActivity;->activeSaveFor(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 938
    :cond_0
    const-string v0, ""

    .line 941
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "mGBA LDN（Android）"

    .line 942
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "支持无线适配器的 mGBA，可通过运行 GB-Link Switch LDN 固件的 ESP32，与 Nintendo Switch 交换第三世代游戏。\n\n无线适配器（火红／叶绿、绿宝石）：在开发板固件 2.1 或更高版本下，任一方都可在无线俱乐部 > Direct Corner 当组长；旧版固件需要 Switch 当组长。\n红宝石／蓝宝石（自动选用有线转接）：必须由 Switch 当组长。\n\nGame Boy（红、蓝、黄、金、银、水晶）：ESP32 与 3DS 的虚拟主机交换。开发板上必须运行 Azahar 的 esp32-uds-bridge 固件 1.4 或更高版本，并已在其上保存 3DS 密钥（可通过桌面版或 uds-esp32-probe --store-key）。\n\n请勿使用快进。本应用与 mGBA 官方无关，也未获其认可。\n\nROM 和存档保存在：\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->baseDir:Ljava/io/File;

    .line 951
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n（ROMs 与 Saves 文件夹）"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 943
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "确定"

    const/4 v2, 0x0

    .line 952
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 953
    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->sharedStorage:Z

    if-nez v1, :cond_1

    .line 954
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda18;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "存储访问权限"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 956
    :cond_1
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private activeSaveFor(Ljava/io/File;)Ljava/io/File;
    .locals 3

    .line 368
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "save:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 369
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->saveDir:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 370
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->saveDir:Ljava/io/File;

    invoke-direct {p1, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 372
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->saveDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/mgbaldn/gba/MainActivity;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".sav"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/util/function/IntConsumer;)V
    .locals 7

    .line 494
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "："

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    const/16 v1, 0x18

    .line 496
    invoke-virtual {v2, v0, v1, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 497
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 498
    new-instance v6, Landroid/widget/SeekBar;

    invoke-direct {v6, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sub-int/2addr p4, p3

    .line 499
    invoke-virtual {v6, p4}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int/2addr p5, p3

    .line 500
    invoke-virtual {v6, p5}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 501
    new-instance p4, Lio/mgbaldn/gba/MainActivity$2;

    move-object v0, p4

    move-object v1, p0

    move-object v3, p2

    move v4, p3

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lio/mgbaldn/gba/MainActivity$2;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/TextView;Ljava/lang/String;ILjava/util/function/IntConsumer;)V

    invoke-virtual {v6, p4}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 516
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private applyAdapter()V
    .locals 2

    .line 376
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {v0}, Lio/mgbaldn/gba/Emulator;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 379
    :cond_0
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    iget-object v0, v0, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 380
    :try_start_0
    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    invoke-static {v1}, Lio/mgbaldn/gba/Native;->setAdapter(I)Z

    .line 381
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private applyFrameCounter()V
    .locals 3

    .line 659
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showFrameCounter:Z

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->menuButton:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x6

    invoke-virtual {v0, v1, v2}, Lio/mgbaldn/gba/GameView;->setFrameCounter(ZI)V

    .line 660
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->menuButton:Landroid/widget/TextView;

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda45;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private applyPostProcess()V
    .locals 1

    .line 655
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->frameBlend:Z

    invoke-static {v0}, Lio/mgbaldn/gba/Native;->setFrameBlending(Z)V

    return-void
.end method

.method private askForFolderAccess()V
    .locals 3

    .line 331
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->sharedStorage:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "askedFolderAccess"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 335
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "存储访问权限"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "为了把 ROM 和存档保存在你能查看、拷贝的文件夹（内部存储 > mGBA）里，mGBA 需要“所有文件访问权限”。\n\n你可以跳过；应用之后会使用自身的私有文件夹。"

    .line 336
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda17;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 338
    const-string v2, "授予权限"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "跳过"

    const/4 v2, 0x0

    .line 339
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private static baseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 1017
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 1018
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;
    .locals 1

    .line 485
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 486
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 487
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 488
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method private chooseAdapter()V
    .locals 4

    const/4 v0, 0x2

    .line 922
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "关闭"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "ESP32"

    aput-object v2, v0, v1

    .line 923
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "无线适配器"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget v2, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    new-instance v3, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda22;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 924
    invoke-virtual {v1, v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 933
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private chooseButtonColor()V
    .locals 5

    .line 819
    sget-object v0, Lio/mgbaldn/gba/GameView;->COLOR_NAMES:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 821
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lio/mgbaldn/gba/GameView;->COLOR_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "   "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    aget v4, v4, v2

    invoke-static {v4}, Lio/mgbaldn/gba/MainActivity;->hex(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 823
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "选择按键"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda28;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 824
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "返回"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private chooseColors()V
    .locals 4

    .line 804
    sget-object v0, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 805
    array-length v3, v0

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 806
    array-length v0, v0

    const-string v2, "单独设置每个按键"

    aput-object v2, v1, v0

    .line 807
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "按键颜色"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda33;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 808
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 815
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private chooseEachPanel()V
    .locals 5

    const/4 v0, 0x2

    .line 593
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 595
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lio/mgbaldn/gba/MainActivity;->PANEL_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "   "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0, v2}, Lio/mgbaldn/gba/MainActivity;->panelColorOf(I)I

    move-result v4

    invoke-static {v4}, Lio/mgbaldn/gba/MainActivity;->hex(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 597
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "选择面板"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda35;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 598
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "返回"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private choosePanelColors(Landroid/widget/Button;)V
    .locals 4

    .line 576
    sget-object p1, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    array-length v0, p1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 577
    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 578
    const-string v2, "白色"

    aput-object v2, v0, v3

    .line 579
    const-string v2, "黑色（默认）"

    aput-object v2, v0, v1

    .line 580
    array-length p1, p1

    const-string v1, "分别设置左右面板颜色"

    aput-object v1, v0, p1

    .line 581
    new-instance p1, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {p1, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "横向面板"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda46;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 582
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 589
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private chooseVerticalPanelColor()V
    .locals 5

    .line 522
    sget-object v0, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/String;

    .line 523
    array-length v3, v0

    const/4 v4, 0x0

    invoke-static {v0, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 524
    const-string v3, "白色"

    aput-object v3, v1, v4

    .line 525
    const-string v3, "黑色（默认）"

    aput-object v3, v1, v2

    .line 526
    array-length v0, v0

    const-string v2, "自定义（十六进制）"

    aput-object v2, v1, v0

    .line 527
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v0, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "竖向面板"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda44;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 528
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 553
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private connectUsb(Z)V
    .locals 4

    .line 1178
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    invoke-static {v0}, Lio/mgbaldn/gba/UsbLink;->find(Landroid/hardware/usb/UsbManager;)Landroid/hardware/usb/UsbDevice;

    move-result-object v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 1181
    const-string p1, "未找到 ESP32。请将开发板的原生 USB 端口连接到掌机。"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    .line 1183
    :cond_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void

    .line 1186
    :cond_1
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    invoke-virtual {p1}, Lio/mgbaldn/gba/UsbLink;->isOpen()Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    .line 1189
    :cond_2
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    invoke-virtual {p1, v0}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1190
    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->openUsb(Landroid/hardware/usb/UsbDevice;)V

    return-void

    .line 1193
    :cond_3
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt p1, v1, :cond_4

    const/high16 p1, 0x2000000

    goto :goto_0

    :cond_4
    move p1, v2

    .line 1194
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v3, "io.mgbaldn.gba.USB_PERMISSION"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 1195
    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    invoke-static {p0, v2, v1, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v3, v0, p1}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    return-void
.end method

.method private currentSaveFile()Ljava/io/File;
    .locals 2

    .line 1142
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->activeSaveFor(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 997
    :try_start_0
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    .line 998
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 999
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    .line 1001
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 1004
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_1

    .line 997
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v0

    :cond_2
    if-eqz p1, :cond_3

    .line 1004
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1007
    :catch_0
    :cond_3
    const-string p1, "game.gba"

    return-object p1
.end method

.method private displaySettings()V
    .locals 10

    .line 664
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 665
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x30

    const/16 v1, 0x10

    const/4 v9, 0x0

    .line 666
    invoke-virtual {v7, v0, v1, v0, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 668
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->showFps:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda48;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "FPS 计数器"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 673
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->showEspStatus:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda6;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "ESP32 状态"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 678
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->showFrameCounter:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda7;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "帧计数器"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 683
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 684
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "色彩模式："

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lio/mgbaldn/gba/GameView;->MODE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 685
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda8;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 694
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 695
    iget v5, p0, Lio/mgbaldn/gba/MainActivity;->saturation:I

    new-instance v6, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda9;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "色彩饱和度（0 = 黑白）"

    const/4 v3, 0x0

    const/16 v4, 0x64

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lio/mgbaldn/gba/MainActivity;->addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/util/function/IntConsumer;)V

    .line 700
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->controlsShown:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda10;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "屏幕虚拟按键"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 705
    iget v5, p0, Lio/mgbaldn/gba/MainActivity;->controlsOpacity:I

    new-instance v6, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda12;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "按键不透明度"

    const/4 v3, 0x5

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lio/mgbaldn/gba/MainActivity;->addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/util/function/IntConsumer;)V

    .line 710
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 711
    const-string v1, "按键颜色"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 712
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda13;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 713
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 714
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 715
    const-string v1, "竖向面板"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 716
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda14;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 717
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 718
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 719
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 720
    const-string v2, "竖向背景图"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 721
    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda15;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 727
    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 728
    const-string v3, "移除"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 729
    new-instance v3, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v3, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda49;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 734
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40000000    # 2.0f

    const/4 v5, -0x2

    invoke-direct {v3, v9, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 737
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 738
    const-string v1, "横向外壳"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 739
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x18

    .line 740
    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 741
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 742
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 743
    const-string v1, "横向面板"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 744
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda50;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 745
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 746
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 747
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 748
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "panelMirror"

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 749
    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {v2, p0, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda51;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/LinearLayout;)V

    const-string v3, "镜像默认面板图片"

    invoke-direct {p0, v3, v1, v2}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 754
    invoke-direct {p0, v0, v1}, Lio/mgbaldn/gba/MainActivity;->fillPanelPictures(Landroid/widget/LinearLayout;Z)V

    .line 755
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 756
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->frameBlend:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda52;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "帧混合"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 761
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 762
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "像素效果："

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lio/mgbaldn/gba/GameView;->PIXEL_NAMES:[Ljava/lang/String;

    iget v3, p0, Lio/mgbaldn/gba/MainActivity;->pixelMode:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 763
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda1;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 771
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 772
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->scanlines:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda2;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "横向扫描线"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 777
    iget v5, p0, Lio/mgbaldn/gba/MainActivity;->scanlineStrength:I

    new-instance v6, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda3;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "横向扫描线强度"

    const/4 v3, 0x5

    const/16 v4, 0x64

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lio/mgbaldn/gba/MainActivity;->addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/util/function/IntConsumer;)V

    .line 782
    iget-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->vScanlines:Z

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda4;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "纵向扫描线"

    invoke-direct {p0, v2, v0, v1}, Lio/mgbaldn/gba/MainActivity;->checkBox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    iget v5, p0, Lio/mgbaldn/gba/MainActivity;->vScanlineStrength:I

    new-instance v6, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda5;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "纵向扫描线强度"

    move-object v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v6}, Lio/mgbaldn/gba/MainActivity;->addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/util/function/IntConsumer;)V

    .line 793
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 794
    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 795
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "显示设置"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 796
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "完成"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private editColor(I)V
    .locals 4

    .line 828
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 829
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    aget v1, v1, p1

    invoke-static {v1}, Lio/mgbaldn/gba/MainActivity;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 830
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 831
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 832
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lio/mgbaldn/gba/GameView;->COLOR_NAMES:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 颜色（十六进制，例如 #FF8800）"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 833
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, v0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda39;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/EditText;I)V

    .line 834
    const-string p1, "确定"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda40;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 849
    const-string v1, "取消"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private editPanelColor(I)V
    .locals 4

    .line 602
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->panelColorOf(I)I

    move-result v1

    invoke-static {v1}, Lio/mgbaldn/gba/MainActivity;->hex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 604
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 605
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 606
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lio/mgbaldn/gba/MainActivity;->PANEL_NAMES:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 颜色（十六进制，例如 #FF8800）"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 607
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0, v0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda37;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/EditText;I)V

    .line 608
    const-string p1, "确定"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda38;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    .line 622
    const-string v1, "取消"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private exportSave()V
    .locals 3

    .line 1146
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->currentSaveFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1147
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1151
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1152
    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1153
    const-string v2, "application/octet-stream"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1154
    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x3

    .line 1155
    invoke-virtual {p0, v1, v0}, Lio/mgbaldn/gba/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 1148
    :cond_1
    :goto_0
    const-string v0, "此游戏还没有存档文件。"

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private fillPanelPictures(Landroid/widget/LinearLayout;Z)V
    .locals 9

    .line 627
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    const/4 v1, 0x0

    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_2

    if-eqz p2, :cond_1

    .line 631
    const-string v3, "默认面板图片"

    goto :goto_2

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lio/mgbaldn/gba/MainActivity;->PANEL_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "图片"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 632
    :goto_2
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 633
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 634
    invoke-virtual {v5, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 635
    new-instance v6, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v6, p0, v2}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda29;-><init>(Lio/mgbaldn/gba/MainActivity;I)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 641
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 642
    const-string v7, "移除"

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 643
    new-instance v7, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v7, p0, v2, v3}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda30;-><init>(Lio/mgbaldn/gba/MainActivity;ILjava/lang/String;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 648
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v8, -0x2

    invoke-direct {v3, v1, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private grantFolderAccess()V
    .locals 3

    .line 343
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 344
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 345
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 347
    :try_start_0
    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 349
    :catch_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 352
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lio/mgbaldn/gba/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method private static hex(I)Ljava/lang/String;
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    .line 800
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%06X"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private importBackground(Landroid/net/Uri;)V
    .locals 3

    .line 855
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;-><init>(Lio/mgbaldn/gba/GameView;)V

    const-string v0, "background.png"

    const-string v2, "背景已设置"

    invoke-direct {p0, p1, v0, v2, v1}, Lio/mgbaldn/gba/MainActivity;->importPicture(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method

.method private importFiles(Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;Z)V"
        }
    .end annotation

    .line 1084
    const-string v0, "正在导入"

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    .line 1085
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1, p2}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda21;-><init>(Lio/mgbaldn/gba/MainActivity;Ljava/util/List;Z)V

    const-string p1, "import"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1138
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private importPanel(ILandroid/net/Uri;)V
    .locals 3

    .line 859
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->panelFile(I)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_0

    const-string v1, "左侧"

    goto :goto_0

    :cond_0
    const-string v1, "右侧"

    :goto_0
    const-string v2, "面板图片已设置"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;-><init>(Lio/mgbaldn/gba/MainActivity;I)V

    invoke-direct {p0, p2, v0, v1, v2}, Lio/mgbaldn/gba/MainActivity;->importPicture(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method

.method private importPicture(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 868
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda16;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p4

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda16;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/net/Uri;Ljava/lang/String;Ljava/util/function/Consumer;Ljava/lang/String;)V

    const-string p1, "picture-import"

    invoke-direct {v0, v7, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 898
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static isSaveName(Ljava/lang/String;)Z
    .locals 1

    .line 1011
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1012
    const-string v0, ".sav"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".srm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".sa1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".fla"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".eep"

    .line 1013
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private keyBit(I)I
    .locals 1

    const/16 v0, 0x21

    if-eq p1, v0, :cond_5

    const/16 v0, 0x2d

    if-eq p1, v0, :cond_4

    const/16 v0, 0x34

    if-eq p1, v0, :cond_3

    const/16 v0, 0x36

    if-eq p1, v0, :cond_2

    const/16 v0, 0x42

    if-eq p1, v0, :cond_1

    const/16 v0, 0x43

    if-eq p1, v0, :cond_0

    const/16 v0, 0x60

    if-eq p1, v0, :cond_3

    const/16 v0, 0x61

    if-eq p1, v0, :cond_2

    const/16 v0, 0x66

    if-eq p1, v0, :cond_4

    const/16 v0, 0x67

    if-eq p1, v0, :cond_5

    const/16 v0, 0x6c

    if-eq p1, v0, :cond_1

    const/16 v0, 0x6d

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    :pswitch_0
    const/16 p1, 0x10

    return p1

    :pswitch_1
    const/16 p1, 0x20

    return p1

    :pswitch_2
    const/16 p1, 0x80

    return p1

    :pswitch_3
    const/16 p1, 0x40

    return p1

    :cond_0
    const/4 p1, 0x4

    return p1

    :cond_1
    const/16 p1, 0x8

    return p1

    :cond_2
    const/4 p1, 0x2

    return p1

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    const/16 p1, 0x200

    return p1

    :cond_5
    const/16 p1, 0x100

    return p1

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private synthetic lambda$about$46(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 954
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->grantFolderAccess()V

    return-void
.end method

.method private synthetic lambda$applyFrameCounter$13()V
    .locals 3

    .line 660
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showFrameCounter:Z

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->menuButton:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x6

    invoke-virtual {v0, v1, v2}, Lio/mgbaldn/gba/GameView;->setFrameCounter(ZI)V

    return-void
.end method

.method private synthetic lambda$askForFolderAccess$2(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 338
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->grantFolderAccess()V

    return-void
.end method

.method private synthetic lambda$chooseAdapter$45(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 925
    iput p2, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    .line 926
    iget-object p2, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "adapter"

    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 927
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyAdapter()V

    .line 928
    iget p2, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    .line 929
    invoke-direct {p0, p2}, Lio/mgbaldn/gba/MainActivity;->connectUsb(Z)V

    .line 931
    :cond_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    .line 932
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic lambda$chooseButtonColor$36(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 824
    invoke-direct {p0, p2}, Lio/mgbaldn/gba/MainActivity;->editColor(I)V

    return-void
.end method

.method private synthetic lambda$chooseColors$35(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 809
    sget-object p1, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    array-length p1, p1

    if-ge p2, p1, :cond_0

    .line 810
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    sget-object v0, Lio/mgbaldn/gba/MainActivity;->PRESET_COLORS:[I

    aget p2, v0, p2

    invoke-static {p1, p2}, Ljava/util/Arrays;->fill([II)V

    .line 811
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->saveColors()V

    goto :goto_0

    .line 813
    :cond_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseButtonColor()V

    :goto_0
    return-void
.end method

.method private synthetic lambda$chooseEachPanel$8(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 598
    invoke-direct {p0, p2}, Lio/mgbaldn/gba/MainActivity;->editPanelColor(I)V

    return-void
.end method

.method private synthetic lambda$choosePanelColors$7(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 583
    sget-object p1, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    array-length p1, p1

    if-ge p2, p1, :cond_0

    .line 584
    sget-object p1, Lio/mgbaldn/gba/MainActivity;->PRESET_COLORS:[I

    aget v0, p1, p2

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lio/mgbaldn/gba/MainActivity;->setPanelColor(II)V

    const/4 v0, 0x1

    .line 585
    aget p1, p1, p2

    invoke-direct {p0, v0, p1}, Lio/mgbaldn/gba/MainActivity;->setPanelColor(II)V

    goto :goto_0

    .line 587
    :cond_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseEachPanel()V

    :goto_0
    return-void
.end method

.method private synthetic lambda$chooseVerticalPanelColor$5(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 540
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 541
    const-string p2, "#"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    .line 542
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 545
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, 0x6

    if-ne p2, p3, :cond_1

    const/16 p2, 0x10

    .line 548
    invoke-static {p1, p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->setVerticalPanelColor(I)V

    goto :goto_0

    .line 546
    :cond_1
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1}, Ljava/lang/NumberFormatException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 550
    :catch_0
    const-string p1, "请输入六位十六进制颜色值，例如 FF8800"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private synthetic lambda$chooseVerticalPanelColor$6(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 529
    sget-object p1, Lio/mgbaldn/gba/MainActivity;->PRESET_NAMES:[Ljava/lang/String;

    array-length p1, p1

    if-ge p2, p1, :cond_0

    .line 530
    sget-object p1, Lio/mgbaldn/gba/MainActivity;->PRESET_COLORS:[I

    aget p1, p1, p2

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->setVerticalPanelColor(I)V

    return-void

    .line 533
    :cond_0
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 534
    iget-object p2, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "verticalColor"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Lio/mgbaldn/gba/MainActivity;->hex(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 535
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 536
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 537
    new-instance p2, Landroid/app/AlertDialog$Builder;

    const v0, 0x10302d1

    invoke-direct {p2, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v0, "竖向面板颜色（十六进制，例如 #FF8800）"

    .line 538
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda27;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/EditText;)V

    .line 539
    const-string p1, "确定"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "取消"

    const/4 v0, 0x0

    .line 552
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$displaySettings$14(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 669
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->showFps:Z

    .line 670
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "showFps"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 671
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void
.end method

.method private synthetic lambda$displaySettings$15(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 674
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->showEspStatus:Z

    .line 675
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "showEspStatus"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 676
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void
.end method

.method private synthetic lambda$displaySettings$16(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 679
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->showFrameCounter:Z

    .line 680
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "showFrameCounter"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 681
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyFrameCounter()V

    return-void
.end method

.method private synthetic lambda$displaySettings$17(Landroid/widget/Button;Landroid/content/DialogInterface;I)V
    .locals 3

    .line 687
    iput p3, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    .line 688
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "colorMode"

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 689
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    iget v2, p0, Lio/mgbaldn/gba/MainActivity;->saturation:I

    invoke-virtual {v0, v1, v2}, Lio/mgbaldn/gba/GameView;->setColorMode(II)V

    .line 690
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyPostProcess()V

    .line 691
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "色彩模式："

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lio/mgbaldn/gba/GameView;->MODE_NAMES:[Ljava/lang/String;

    aget-object p3, v1, p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 692
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic lambda$displaySettings$18(Landroid/widget/Button;Landroid/view/View;)V
    .locals 3

    .line 685
    new-instance p2, Landroid/app/AlertDialog$Builder;

    const v0, 0x10302d1

    invoke-direct {p2, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v0, "色彩模式"

    .line 686
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    sget-object v0, Lio/mgbaldn/gba/GameView;->MODE_NAMES:[Ljava/lang/String;

    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v2, p0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda47;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {p2, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 693
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$displaySettings$19(I)V
    .locals 2

    .line 696
    iput p1, p0, Lio/mgbaldn/gba/MainActivity;->saturation:I

    .line 697
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    invoke-virtual {v0, v1, p1}, Lio/mgbaldn/gba/GameView;->setColorMode(II)V

    .line 698
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "saturation"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$displaySettings$20(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 701
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->controlsShown:Z

    .line 702
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {p1, p2}, Lio/mgbaldn/gba/GameView;->setControlsVisible(Z)V

    .line 703
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "controls"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$displaySettings$21(I)V
    .locals 2

    .line 706
    iput p1, p0, Lio/mgbaldn/gba/MainActivity;->controlsOpacity:I

    .line 707
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {v0, p1}, Lio/mgbaldn/gba/GameView;->setControlsOpacity(I)V

    .line 708
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "opacity"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$displaySettings$22(Landroid/view/View;)V
    .locals 0

    .line 712
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseColors()V

    return-void
.end method

.method private synthetic lambda$displaySettings$23(Landroid/view/View;)V
    .locals 0

    .line 716
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseVerticalPanelColor()V

    return-void
.end method

.method private synthetic lambda$displaySettings$24(Landroid/view/View;)V
    .locals 1

    .line 722
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 723
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 724
    const-string v0, "image/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x4

    .line 725
    invoke-virtual {p0, p1, v0}, Lio/mgbaldn/gba/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private synthetic lambda$displaySettings$25(Landroid/view/View;)V
    .locals 2

    .line 730
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "background.png"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 731
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lio/mgbaldn/gba/GameView;->setBackgroundImage(Landroid/graphics/Bitmap;)V

    .line 732
    const-string p1, "背景已移除"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$displaySettings$26(Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 744
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->choosePanelColors(Landroid/widget/Button;)V

    return-void
.end method

.method private synthetic lambda$displaySettings$27(Landroid/widget/LinearLayout;Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 750
    iget-object p2, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "panelMirror"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 751
    iget-object p2, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {p2, p3}, Lio/mgbaldn/gba/GameView;->setPanelMirror(Z)V

    .line 752
    invoke-direct {p0, p1, p3}, Lio/mgbaldn/gba/MainActivity;->fillPanelPictures(Landroid/widget/LinearLayout;Z)V

    return-void
.end method

.method private synthetic lambda$displaySettings$28(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 757
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->frameBlend:Z

    .line 758
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "frameBlend"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 759
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyPostProcess()V

    return-void
.end method

.method private synthetic lambda$displaySettings$29(Landroid/widget/Button;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 765
    iput p3, p0, Lio/mgbaldn/gba/MainActivity;->pixelMode:I

    .line 766
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pixelMode"

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 767
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {v0, p3}, Lio/mgbaldn/gba/GameView;->setPixelMode(I)V

    .line 768
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "像素效果："

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lio/mgbaldn/gba/GameView;->PIXEL_NAMES:[Ljava/lang/String;

    aget-object p3, v1, p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 769
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private synthetic lambda$displaySettings$30(Landroid/widget/Button;Landroid/view/View;)V
    .locals 3

    .line 763
    new-instance p2, Landroid/app/AlertDialog$Builder;

    const v0, 0x10302d1

    invoke-direct {p2, p0, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v0, "像素效果"

    .line 764
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    sget-object v0, Lio/mgbaldn/gba/GameView;->PIXEL_NAMES:[Ljava/lang/String;

    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->pixelMode:I

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda43;-><init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/Button;)V

    invoke-virtual {p2, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 770
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$displaySettings$31(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 773
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->scanlines:Z

    .line 774
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v0, p0, Lio/mgbaldn/gba/MainActivity;->scanlineStrength:I

    invoke-virtual {p1, p2, v0}, Lio/mgbaldn/gba/GameView;->setScanlines(ZI)V

    .line 775
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "scanlines"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$displaySettings$32(I)V
    .locals 2

    .line 778
    iput p1, p0, Lio/mgbaldn/gba/MainActivity;->scanlineStrength:I

    .line 779
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->scanlines:Z

    invoke-virtual {v0, v1, p1}, Lio/mgbaldn/gba/GameView;->setScanlines(ZI)V

    .line 780
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "scanlineStrength"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$displaySettings$33(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 783
    iput-boolean p2, p0, Lio/mgbaldn/gba/MainActivity;->vScanlines:Z

    .line 784
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v0, p0, Lio/mgbaldn/gba/MainActivity;->vScanlineStrength:I

    invoke-virtual {p1, p2, v0}, Lio/mgbaldn/gba/GameView;->setVerticalScanlines(ZI)V

    .line 785
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "vScanlines"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$displaySettings$34(I)V
    .locals 2

    .line 788
    iput p1, p0, Lio/mgbaldn/gba/MainActivity;->vScanlineStrength:I

    .line 789
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->vScanlines:Z

    invoke-virtual {v0, v1, p1}, Lio/mgbaldn/gba/GameView;->setVerticalScanlines(ZI)V

    .line 790
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vScanlineStrength"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private synthetic lambda$editColor$37(Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 835
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 836
    const-string p3, "#"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    .line 837
    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 840
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/4 p4, 0x6

    if-ne p3, p4, :cond_1

    .line 843
    iget-object p3, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    const/16 p4, 0x10

    invoke-static {p1, p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    const/high16 p4, -0x1000000

    or-int/2addr p1, p4

    aput p1, p3, p2

    .line 844
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->saveColors()V

    goto :goto_0

    .line 841
    :cond_1
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1}, Ljava/lang/NumberFormatException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 846
    :catch_0
    const-string p1, "请输入六位十六进制颜色值，例如 FF8800"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    .line 848
    :goto_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseButtonColor()V

    return-void
.end method

.method private synthetic lambda$editColor$38(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 849
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseButtonColor()V

    return-void
.end method

.method private synthetic lambda$editPanelColor$10(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 622
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseEachPanel()V

    return-void
.end method

.method private synthetic lambda$editPanelColor$9(Landroid/widget/EditText;ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 609
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 610
    const-string p3, "#"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p3, 0x1

    .line 611
    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 614
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    const/4 p4, 0x6

    if-ne p3, p4, :cond_1

    const/16 p3, 0x10

    .line 617
    invoke-static {p1, p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p2, p1}, Lio/mgbaldn/gba/MainActivity;->setPanelColor(II)V

    goto :goto_0

    .line 615
    :cond_1
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1}, Ljava/lang/NumberFormatException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 619
    :catch_0
    const-string p1, "请输入六位十六进制颜色值，例如 FF8800"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    .line 621
    :goto_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseEachPanel()V

    return-void
.end method

.method private synthetic lambda$fillPanelPictures$11(ILandroid/view/View;)V
    .locals 1

    .line 636
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 637
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 638
    const-string v0, "image/*"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    if-nez p1, :cond_0

    const/4 p1, 0x5

    goto :goto_0

    :cond_0
    const/4 p1, 0x6

    .line 639
    :goto_0
    invoke-virtual {p0, p2, p1}, Lio/mgbaldn/gba/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private synthetic lambda$fillPanelPictures$12(ILjava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 644
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->panelFile(I)Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    .line 645
    iget-object p3, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    const/4 v0, 0x0

    invoke-virtual {p3, p1, v0}, Lio/mgbaldn/gba/GameView;->setPanelImage(ILandroid/graphics/Bitmap;)V

    .line 646
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "已移除"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$importFiles$47(Ljava/io/File;)V
    .locals 0

    .line 1133
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->startGame(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$importFiles$48(Ljava/util/List;Z)V
    .locals 10

    .line 1087
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1088
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1089
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1090
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 1091
    invoke-direct {p0, v3}, Lio/mgbaldn/gba/MainActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/mgbaldn/gba/MainActivity;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1092
    invoke-static {v4}, Lio/mgbaldn/gba/MainActivity;->isSaveName(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1093
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-nez p2, :cond_0

    .line 1095
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lio/mgbaldn/gba/MainActivity;->romDir:Ljava/io/File;

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1096
    invoke-direct {p0, v3}, Lio/mgbaldn/gba/MainActivity;->stage(Landroid/net/Uri;)Ljava/io/File;

    move-result-object v3

    invoke-static {v3, v5}, Lio/mgbaldn/gba/MainActivity;->place(Ljava/io/File;Ljava/io/File;)V

    .line 1097
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1100
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    if-eqz p1, :cond_3

    new-instance p1, Ljava/io/File;

    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    invoke-direct {p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    goto :goto_1

    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, p2

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 1101
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    if-nez p1, :cond_5

    .line 1103
    const-string p1, "请同时选择 ROM 及其存档，或先打开一个游戏。"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 1106
    :cond_5
    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {v3}, Lio/mgbaldn/gba/Emulator;->stop()V

    .line 1107
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 1108
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lio/mgbaldn/gba/MainActivity;->saveDir:Ljava/io/File;

    invoke-direct {p0, v3}, Lio/mgbaldn/gba/MainActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lio/mgbaldn/gba/MainActivity;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1109
    invoke-direct {p0, v3}, Lio/mgbaldn/gba/MainActivity;->stage(Landroid/net/Uri;)Ljava/io/File;

    move-result-object v3

    .line 1110
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-static {v3, v4}, Lio/mgbaldn/gba/MainActivity;->sameContent(Ljava/io/File;Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 1113
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lio/mgbaldn/gba/MainActivity;->saveDir:Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".bak"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1114
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    new-array v7, p2, [Ljava/nio/file/CopyOption;

    sget-object v8, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-static {v6, v5, v7}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 1117
    :cond_6
    invoke-static {v3, v4}, Lio/mgbaldn/gba/MainActivity;->place(Ljava/io/File;Ljava/io/File;)V

    .line 1118
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1120
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 1122
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, p1

    :cond_8
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 1123
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lio/mgbaldn/gba/MainActivity;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lio/mgbaldn/gba/MainActivity;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    move-object v5, v6

    goto :goto_4

    .line 1127
    :cond_9
    iget-object v4, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "save:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    .line 1129
    :cond_a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, p2, :cond_b

    const-string p2, "存档已导入"

    goto :goto_5

    :cond_b
    const-string p2, "存档已导入"

    :goto_5
    invoke-direct {p0, p2}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    :cond_c
    if-eqz p1, :cond_d

    .line 1133
    new-instance p2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda19;-><init>(Lio/mgbaldn/gba/MainActivity;Ljava/io/File;)V

    invoke-virtual {p0, p2}, Lio/mgbaldn/gba/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 1136
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "导入失败："

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    :cond_d
    :goto_6
    return-void
.end method

.method private synthetic lambda$importPanel$39(ILandroid/graphics/Bitmap;)V
    .locals 1

    .line 860
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {v0, p1, p2}, Lio/mgbaldn/gba/GameView;->setPanelImage(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$importPicture$40(Ljava/util/function/Consumer;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 893
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$importPicture$41(Landroid/net/Uri;Ljava/lang/String;Ljava/util/function/Consumer;Ljava/lang/String;)V
    .locals 5

    .line 870
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 871
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 872
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    .line 873
    :try_start_1
    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v2, :cond_0

    .line 874
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 876
    :cond_0
    :goto_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v2, v1

    const/16 v4, 0x898

    if-gt v2, v4, :cond_5

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v2, v1

    if-le v2, v4, :cond_1

    goto :goto_3

    .line 879
    :cond_1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 880
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 882
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 883
    :try_start_3
    invoke-static {p1, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_2

    .line 884
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_2
    if-nez v0, :cond_3

    .line 886
    const-string p1, "无法读取该图片"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 889
    :cond_3
    new-instance p1, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 890
    :try_start_5
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {v0, p2, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 891
    :try_start_6
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 893
    new-instance p1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {p1, p3, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda31;-><init>(Ljava/util/function/Consumer;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, p1}, Lio/mgbaldn/gba/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 894
    invoke-direct {p0, p4}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_5

    :catchall_0
    move-exception p2

    .line 889
    :try_start_7
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_8
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_4

    .line 882
    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_a
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p2
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    :cond_5
    :goto_3
    mul-int/lit8 v1, v1, 0x2

    goto :goto_0

    :catchall_4
    move-exception p1

    if-eqz v2, :cond_6

    .line 872
    :try_start_b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p2

    :try_start_c
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    :catch_0
    move-exception p1

    .line 896
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "无法使用该图片："

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    :goto_5
    return-void
.end method

.method private synthetic lambda$loadBackground$42(ILandroid/graphics/Bitmap;)V
    .locals 1

    .line 905
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {v0, p1, p2}, Lio/mgbaldn/gba/GameView;->setPanelImage(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$loadPicture$43(Ljava/util/function/Consumer;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 916
    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$loadPicture$44(Ljava/io/File;Ljava/util/function/Consumer;)V
    .locals 1

    .line 914
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 916
    new-instance v0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p2, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda32;-><init>(Ljava/util/function/Consumer;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$onCreate$0(I)V
    .locals 0

    .line 118
    iput p1, p0, Lio/mgbaldn/gba/MainActivity;->currentFps:I

    .line 119
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void
.end method

.method private synthetic lambda$onCreate$1(Landroid/view/View;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->showMenu()V

    return-void
.end method

.method private synthetic lambda$refreshStatus$3(Ljava/lang/String;)V
    .locals 1

    .line 403
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private synthetic lambda$shareLog$49(Ljava/lang/String;)V
    .locals 3

    .line 1254
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1255
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1256
    const-string v1, "android.intent.extra.SUBJECT"

    const-string v2, "mGBA LDN 适配器追踪（日志末尾）"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1257
    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1258
    const-string p1, "分享日志末尾"

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/mgbaldn/gba/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1260
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "无法打开分享面板："

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private synthetic lambda$shareLog$50()V
    .locals 7

    .line 1226
    const-string v0, ""

    .line 1227
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    const-string v3, "r"

    invoke-direct {v1, v2, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1228
    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x9c40

    .line 1229
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v6, v4

    .line 1230
    new-array v6, v6, [B

    sub-long/2addr v2, v4

    .line 1231
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1232
    invoke-virtual {v1, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1233
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v6, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1234
    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-object v0, v2

    goto :goto_1

    :catchall_0
    move-exception v2

    .line 1227
    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    :goto_1
    move-object v2, v0

    .line 1239
    :goto_2
    :try_start_5
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    const-string v1, "mgba-ldn-trace-"

    invoke-direct {p0, v0, v1}, Lio/mgbaldn/gba/MainActivity;->saveToDownloads(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1240
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".backend"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1241
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 1242
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " 以及 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "mgba-ldn-trace-backend-"

    invoke-direct {p0, v1, v3}, Lio/mgbaldn/gba/MainActivity;->saveToDownloads(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 1246
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "无法将日志写入“下载”目录："

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    :goto_3
    if-eqz v0, :cond_1

    .line 1249
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "完整日志已保存："

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    .line 1252
    :cond_1
    new-instance v0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, v2}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda34;-><init>(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$showMenu$4(Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    .line 444
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->about()V

    goto :goto_0

    .line 441
    :pswitch_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->shareLog()V

    goto :goto_0

    .line 438
    :pswitch_1
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->displaySettings()V

    goto :goto_0

    .line 435
    :pswitch_2
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->connectUsb(Z)V

    goto :goto_0

    .line 432
    :pswitch_3
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->chooseAdapter()V

    goto :goto_0

    .line 429
    :pswitch_4
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {p1}, Lio/mgbaldn/gba/Emulator;->reset()V

    goto :goto_0

    .line 426
    :pswitch_5
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->exportSave()V

    goto :goto_0

    .line 419
    :pswitch_6
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 420
    const-string p1, "请先打开游戏。"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    const/4 p2, 0x0

    .line 422
    invoke-direct {p0, p1, p2}, Lio/mgbaldn/gba/MainActivity;->openFilePicker(IZ)V

    goto :goto_0

    .line 416
    :pswitch_7
    invoke-direct {p0, p1, p1}, Lio/mgbaldn/gba/MainActivity;->openFilePicker(IZ)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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

.method private synthetic lambda$toast$51(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1299
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private loadBackground()V
    .locals 3

    .line 902
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "background.png"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;-><init>(Lio/mgbaldn/gba/GameView;)V

    invoke-direct {p0, v0, v2}, Lio/mgbaldn/gba/MainActivity;->loadPicture(Ljava/io/File;Ljava/util/function/Consumer;)V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 905
    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->panelFile(I)Ljava/io/File;

    move-result-object v1

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda11;-><init>(Lio/mgbaldn/gba/MainActivity;I)V

    invoke-direct {p0, v1, v2}, Lio/mgbaldn/gba/MainActivity;->loadPicture(Ljava/io/File;Ljava/util/function/Consumer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private loadColors()[I
    .locals 5

    .line 457
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "colors"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 458
    sget-object v1, Lio/mgbaldn/gba/MainActivity;->DEFAULT_COLORS:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    if-eqz v0, :cond_0

    .line 460
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 461
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    array-length v3, v0

    if-ge v2, v3, :cond_0

    .line 463
    :try_start_0
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    long-to-int v3, v3

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    aput v3, v1, v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private loadPicture(Ljava/io/File;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/function/Consumer<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 910
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 913
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1, p2}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda23;-><init>(Lio/mgbaldn/gba/MainActivity;Ljava/io/File;Ljava/util/function/Consumer;)V

    const-string p1, "picture-load"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 918
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private moveFiles(Ljava/io/File;Ljava/io/File;)V
    .locals 9

    .line 305
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 306
    invoke-virtual {p1, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_5

    .line 309
    :cond_0
    array-length p1, v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_4

    aget-object v3, v0, v2

    .line 310
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_4

    .line 313
    :cond_1
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 314
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_4

    .line 317
    :cond_2
    :try_start_0
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v7, 0x10000

    .line 318
    :try_start_2
    new-array v7, v7, [B

    .line 320
    :goto_1
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_3

    .line 321
    invoke-virtual {v6, v7, v1, v8}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 323
    :cond_3
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 324
    :try_start_3
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v3

    .line 317
    :try_start_5
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v6

    :try_start_6
    invoke-virtual {v3, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v3

    :try_start_7
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v5

    :try_start_8
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v3
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 325
    :catch_0
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_5
    return-void
.end method

.method private openFilePicker(IZ)V
    .locals 2

    .line 962
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 963
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 964
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_0

    .line 966
    const-string p2, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 968
    :cond_0
    invoke-virtual {p0, v0, p1}, Lio/mgbaldn/gba/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private openUsb(Landroid/hardware/usb/UsbDevice;)V
    .locals 2

    .line 1199
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    invoke-virtual {v0, v1, p1}, Lio/mgbaldn/gba/UsbLink;->open(Landroid/hardware/usb/UsbManager;Landroid/hardware/usb/UsbDevice;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1200
    const-string p1, "ESP32 已连接"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    .line 1201
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {p1}, Lio/mgbaldn/gba/Emulator;->isLoaded()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1202
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    iget-object p1, p1, Lio/mgbaldn/gba/Emulator;->lock:Ljava/lang/Object;

    monitor-enter p1

    .line 1203
    :try_start_0
    invoke-static {}, Lio/mgbaldn/gba/Native;->usbConnected()V

    .line 1204
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1207
    :cond_0
    :goto_0
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void
.end method

.method private panelColorOf(I)I
    .locals 3

    .line 566
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "panelColor"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    return p1
.end method

.method private panelFile(I)Ljava/io/File;
    .locals 2

    .line 864
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-nez p1, :cond_0

    const-string p1, "panel-left.png"

    goto :goto_0

    :cond_0
    const-string p1, "panel-right.png"

    :goto_0
    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static place(Ljava/io/File;Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1074
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/nio/file/CopyOption;

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, p1, v1}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1076
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1077
    throw p1
.end method

.method private refreshStatus()V
    .locals 3

    .line 386
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {v0}, Lio/mgbaldn/gba/Emulator;->isLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    .line 387
    const-string v0, "尚未加载游戏。请用菜单打开 ROM。"

    goto :goto_1

    .line 389
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 390
    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showFps:Z

    if-eqz v1, :cond_1

    .line 391
    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->currentFps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " FPS"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    :cond_1
    iget-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showEspStatus:Z

    if-eqz v1, :cond_4

    iget v1, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    if-eqz v1, :cond_4

    .line 394
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 395
    const-string v1, "  |  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    :cond_2
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    invoke-virtual {v1}, Lio/mgbaldn/gba/UsbLink;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "ESP32 已连接"

    goto :goto_0

    :cond_3
    const-string v1, "ESP32 未连接（请插入 USB 端口）"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 402
    :goto_1
    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, v0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda20;-><init>(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lio/mgbaldn/gba/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private resolveBase()Ljava/io/File;
    .locals 3

    .line 247
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 248
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    goto :goto_0

    .line 250
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 253
    :goto_0
    iput-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->sharedStorage:Z

    .line 254
    const-string v1, "mGBA"

    if-eqz v0, :cond_2

    .line 255
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    :cond_2
    const/4 v0, 0x0

    .line 257
    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 258
    new-instance v2, Ljava/io/File;

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    :goto_1
    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v2
.end method

.method private static sameContent(Ljava/io/File;Ljava/io/File;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1045
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 1048
    :cond_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p1, 0x10000

    .line 1049
    :try_start_1
    new-array v2, p1, [B

    .line 1050
    new-array p1, p1, [B

    .line 1052
    :cond_1
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_5

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_3

    sub-int v5, v3, v4

    .line 1055
    invoke-virtual {p0, p1, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gtz v5, :cond_2

    .line 1067
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return v1

    :cond_2
    add-int/2addr v4, v5

    goto :goto_0

    :cond_3
    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_1

    .line 1062
    :try_start_3
    aget-byte v5, v2, v4

    aget-byte v6, p1, v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eq v5, v6, :cond_4

    .line 1067
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return v1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    .line 1048
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_7
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_8
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
.end method

.method private static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 364
    const-string v0, "[^A-Za-z0-9._ ()-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private saveColors()V
    .locals 4

    .line 473
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 474
    :goto_0
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    const/16 v2, 0x2c

    .line 476
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 478
    :cond_0
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    aget v2, v2, v1

    const v3, 0xffffff

    and-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 480
    :cond_1
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "colors"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 481
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    invoke-virtual {v0, v1}, Lio/mgbaldn/gba/GameView;->setColors([I)V

    return-void
.end method

.method private saveToDownloads(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd-HHmmss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 1268
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ".txt"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1269
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    const/high16 v3, 0x10000

    if-lt v0, v1, :cond_4

    .line 1270
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1271
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1272
    const-string v1, "mime_type"

    const-string v4, "text/plain"

    invoke-virtual {v0, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1273
    const-string v1, "relative_path"

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v0, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1274
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v4, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v4, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1278
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1279
    :try_start_1
    new-array v0, v3, [B

    .line 1281
    :goto_0
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 1282
    invoke-virtual {p1, v0, v2, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 1284
    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1285
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Downloads/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_2

    .line 1278
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    .line 1276
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "系统拒绝创建该文件"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1287
    :cond_4
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1288
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_6
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 1289
    :try_start_7
    new-array v1, v3, [B

    .line 1291
    :goto_3
    invoke-virtual {p2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_5

    .line 1292
    invoke-virtual {p1, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_3

    .line 1294
    :cond_5
    :try_start_8
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 1295
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_4
    move-exception v0

    .line 1288
    :try_start_9
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p1

    :try_start_a
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :catchall_6
    move-exception p1

    :try_start_b
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_5

    :catchall_7
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
.end method

.method private setPanelColor(II)V
    .locals 3

    .line 570
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "panelColor"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0xffffff

    and-int/2addr v2, p2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 571
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {v0, p1, p2}, Lio/mgbaldn/gba/GameView;->setPanelColor(II)V

    return-void
.end method

.method private setVerticalPanelColor(I)V
    .locals 3

    .line 557
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const v1, 0xffffff

    and-int/2addr v1, p1

    const-string v2, "verticalColor"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 558
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {v0, p1}, Lio/mgbaldn/gba/GameView;->setVerticalColor(I)V

    return-void
.end method

.method private setupFolders()V
    .locals 13

    .line 262
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->resolveBase()Ljava/io/File;

    move-result-object v0

    .line 263
    new-instance v1, Ljava/io/File;

    const-string v2, "ROMs"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 264
    new-instance v3, Ljava/io/File;

    const-string v4, "Saves"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 266
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 267
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_2

    :cond_0
    const/4 v0, 0x0

    .line 269
    iput-boolean v0, p0, Lio/mgbaldn/gba/MainActivity;->sharedStorage:Z

    .line 270
    invoke-virtual {p0, v6}, Lio/mgbaldn/gba/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 271
    new-instance v1, Ljava/io/File;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    :goto_0
    const-string v3, "mGBA"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 272
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 273
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 274
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 275
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-object v12, v1

    move-object v1, v0

    move-object v0, v12

    .line 277
    :cond_2
    iput-object v0, p0, Lio/mgbaldn/gba/MainActivity;->baseDir:Ljava/io/File;

    .line 278
    iget-object v5, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "folderBase"

    invoke-interface {v5, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 279
    iput-object v1, p0, Lio/mgbaldn/gba/MainActivity;->romDir:Ljava/io/File;

    .line 280
    iput-object v3, p0, Lio/mgbaldn/gba/MainActivity;->saveDir:Ljava/io/File;

    .line 281
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 283
    invoke-virtual {p0, v6}, Lio/mgbaldn/gba/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    .line 284
    new-instance v9, Ljava/io/File;

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v10

    const-string v11, "roms"

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v9, v1}, Lio/mgbaldn/gba/MainActivity;->moveFiles(Ljava/io/File;Ljava/io/File;)V

    .line 285
    new-instance v9, Ljava/io/File;

    if-eqz v8, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v8

    :goto_1
    const-string v10, "saves"

    invoke-direct {v9, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v9, v3}, Lio/mgbaldn/gba/MainActivity;->moveFiles(Ljava/io/File;Ljava/io/File;)V

    if-eqz v5, :cond_4

    .line 287
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v8, v1}, Lio/mgbaldn/gba/MainActivity;->moveFiles(Ljava/io/File;Ljava/io/File;)V

    .line 288
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3}, Lio/mgbaldn/gba/MainActivity;->moveFiles(Ljava/io/File;Ljava/io/File;)V

    .line 290
    :cond_4
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "rom"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 291
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_5

    .line 292
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 293
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 294
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 295
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    if-eqz v1, :cond_5

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 296
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    .line 300
    :cond_5
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_6
    return-void
.end method

.method private shareLog()V
    .locals 4

    .line 1221
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    .line 1225
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda41;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    const-string v2, "log-export"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1263
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 1222
    :cond_1
    :goto_0
    const-string v0, "还没有适配器追踪日志。请先开启无线适配器并游玩一会儿。"

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private showMenu()V
    .locals 3

    const/16 v0, 0x9

    .line 411
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "打开 ROM"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "导入存档"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "导出存档"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "重置"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "无线适配器"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "连接 ESP32"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "显示设置"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "保存诊断日志"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "关于"

    aput-object v2, v0, v1

    .line 413
    new-instance v1, Landroid/app/AlertDialog$Builder;

    const v2, 0x10302d1

    invoke-direct {v1, p0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda36;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 446
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private stage(Landroid/net/Uri;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1026
    const-string v0, ".tmp"

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "import"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 1027
    :try_start_0
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v2, 0x10000

    .line 1028
    :try_start_2
    new-array v2, v2, [B

    .line 1030
    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 1031
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 1033
    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p1, :cond_1

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 1037
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_2

    return-object v0

    .line 1038
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1039
    new-instance p1, Ljava/io/IOException;

    const-string v0, "所选文件为空"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception v2

    .line 1027
    :try_start_5
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz p1, :cond_3

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 1034
    :goto_3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1035
    throw p1
.end method

.method private startGame(Ljava/lang/String;)V
    .locals 2

    .line 228
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->activeSaveFor(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 229
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lio/mgbaldn/gba/Emulator;->load(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 230
    const-string p1, "无法加载该 ROM。"

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 233
    :cond_0
    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity;->currentRom:Ljava/lang/String;

    .line 234
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "rom"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 235
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyAdapter()V

    .line 236
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 1299
    new-instance v0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v0, p0, p1}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda42;-><init>(Lio/mgbaldn/gba/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private writeSaveTo(Landroid/net/Uri;)V
    .locals 4

    .line 1159
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->currentSaveFile()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1163
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v0, 0x10000

    .line 1164
    :try_start_2
    new-array v0, v0, [B

    .line 1166
    :goto_0
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    .line 1167
    invoke-virtual {p1, v0, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 1169
    :cond_1
    const-string v0, "存档已导出"

    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_2

    .line 1170
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_2
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_3

    .line 1163
    :try_start_5
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception p1

    .line 1171
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "导出失败："

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    :goto_3
    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;)V
    .locals 1

    .line 1212
    const-string v0, "mgba-ldn"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1213
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .line 973
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_a

    if-nez p3, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 p2, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_6

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    .line 987
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 988
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->writeSaveTo(Landroid/net/Uri;)V

    goto :goto_3

    :cond_2
    const/4 p2, 0x4

    if-ne p1, p2, :cond_3

    .line 989
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 990
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->importBackground(Landroid/net/Uri;)V

    goto :goto_3

    :cond_3
    const/4 p2, 0x5

    if-eq p1, p2, :cond_4

    const/4 v2, 0x6

    if-ne p1, v2, :cond_a

    .line 991
    :cond_4
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_a

    if-ne p1, p2, :cond_5

    goto :goto_0

    :cond_5
    move v0, v1

    .line 992
    :goto_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lio/mgbaldn/gba/MainActivity;->importPanel(ILandroid/net/Uri;)V

    goto :goto_3

    .line 978
    :cond_6
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 979
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v3

    if-eqz v3, :cond_7

    move v3, v0

    .line 980
    :goto_2
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-ge v3, v4, :cond_8

    .line 981
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 983
    :cond_7
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 984
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-interface {v2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    if-ne p1, p2, :cond_9

    move v0, v1

    .line 986
    :cond_9
    invoke-direct {p0, v2, v0}, Lio/mgbaldn/gba/MainActivity;->importFiles(Ljava/util/List;Z)V

    :cond_a
    :goto_3
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 102
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    # 0.1-zh.3: require AYAHome on entry; otherwise request uninstall and stop.
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->hasAyaHome()Z

    move-result v0

    if-nez v0, :aya_guard_ok

    const-string v1, "未检测到 AYAHome。本版本仅限已安装 AYAHome 的 AYANEO 设备使用，将退出并请求卸载。"

    invoke-direct {p0, v1}, Lio/mgbaldn/gba/MainActivity;->toast(Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.DELETE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "package:io.mgbaldn.gba"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Lio/mgbaldn/gba/MainActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finishAndRemoveTask()V

    return-void

    :aya_guard_ok


    .line 103
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 104
    const-string p1, "mgba-ldn"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lio/mgbaldn/gba/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->seedDefaults()V

    .line 105
    const-string p1, "usb"

    invoke-virtual {p0, p1}, Lio/mgbaldn/gba/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/usb/UsbManager;

    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    const/4 p1, 0x0

    .line 106
    invoke-virtual {p0, p1}, Lio/mgbaldn/gba/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 107
    new-instance v2, Ljava/io/File;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    :goto_0
    const-string v3, "rfu-trace.log"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    .line 109
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->setupFolders()V

    .line 111
    new-instance v1, Lio/mgbaldn/gba/UsbLink;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/UsbLink;-><init>(Lio/mgbaldn/gba/UsbLink$Logger;)V

    iput-object v1, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    .line 112
    invoke-static {v1}, Lio/mgbaldn/gba/Native;->setUsbLink(Lio/mgbaldn/gba/UsbLink;)V

    .line 113
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->traceFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/mgbaldn/gba/Native;->setTrace(Ljava/lang/String;)V

    .line 115
    new-instance v1, Lio/mgbaldn/gba/GameView;

    invoke-direct {v1, p0}, Lio/mgbaldn/gba/GameView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    .line 116
    new-instance v1, Lio/mgbaldn/gba/Emulator;

    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-direct {v1, v2}, Lio/mgbaldn/gba/Emulator;-><init>(Lio/mgbaldn/gba/Emulator$FrameListener;)V

    iput-object v1, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    .line 117
    new-instance v2, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda25;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v1, v2}, Lio/mgbaldn/gba/Emulator;->setStatsListener(Lio/mgbaldn/gba/Emulator$StatsListener;)V

    .line 122
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 123
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 125
    const-string v3, "\u2630"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41d00000    # 26.0f

    .line 126
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 127
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x66000000

    .line 128
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 v5, 0x1c

    const/16 v6, 0x8

    .line 129
    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    new-instance v5, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v5, p0}, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda26;-><init>(Lio/mgbaldn/gba/MainActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800035

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/4 v6, 0x6

    .line 132
    invoke-virtual {v5, v0, v6, v6, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 133
    invoke-virtual {v1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    iput-object v2, p0, Lio/mgbaldn/gba/MainActivity;->menuButton:Landroid/widget/TextView;

    .line 135
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    .line 136
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 138
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 139
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    const/16 v3, 0xc

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 140
    iget-object v2, p0, Lio/mgbaldn/gba/MainActivity;->status:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v5, 0x800033

    invoke-direct {v3, v7, v7, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-virtual {p0, v1}, Lio/mgbaldn/gba/MainActivity;->setContentView(Landroid/view/View;)V

    .line 143
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "io.mgbaldn.gba.USB_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 144
    const-string v2, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 145
    const-string v2, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 146
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    if-lt v3, v5, :cond_1

    .line 147
    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v1, v4}, Lio/mgbaldn/gba/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    .line 149
    :cond_1
    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v1}, Lio/mgbaldn/gba/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 152
    :goto_1
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "adapter"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    .line 153
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "showFps"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showFps:Z

    .line 154
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "showFrameCounter"

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showFrameCounter:Z

    .line 155
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "colorMode"

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sget-object v4, Lio/mgbaldn/gba/GameView;->MODE_NAMES:[Ljava/lang/String;

    array-length v4, v4

    sub-int/2addr v4, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    .line 156
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "saturation"

    const/16 v5, 0x64

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->saturation:I

    .line 157
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "showEspStatus"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->showEspStatus:Z

    .line 158
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "controls"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->controlsShown:Z

    .line 159
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "opacity"

    const/16 v4, 0x23

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->controlsOpacity:I

    .line 160
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "scanlines"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->scanlines:Z

    .line 161
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "scanlineStrength"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->scanlineStrength:I

    .line 162
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "vScanlines"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->vScanlines:Z

    .line 163
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "vScanlineStrength"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->vScanlineStrength:I

    .line 164
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "pixelMode"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lio/mgbaldn/gba/MainActivity;->pixelMode:I

    .line 165
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "frameBlend"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lio/mgbaldn/gba/MainActivity;->frameBlend:Z

    .line 166
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->loadColors()[I

    move-result-object v1

    iput-object v1, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    .line 167
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v3, p0, Lio/mgbaldn/gba/MainActivity;->controlsShown:Z

    invoke-virtual {v1, v3}, Lio/mgbaldn/gba/GameView;->setControlsVisible(Z)V

    .line 168
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v3, p0, Lio/mgbaldn/gba/MainActivity;->controlsOpacity:I

    invoke-virtual {v1, v3}, Lio/mgbaldn/gba/GameView;->setControlsOpacity(I)V

    .line 169
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v3, p0, Lio/mgbaldn/gba/MainActivity;->scanlines:Z

    iget v4, p0, Lio/mgbaldn/gba/MainActivity;->scanlineStrength:I

    invoke-virtual {v1, v3, v4}, Lio/mgbaldn/gba/GameView;->setScanlines(ZI)V

    .line 170
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v3, p0, Lio/mgbaldn/gba/MainActivity;->colorMode:I

    iget v4, p0, Lio/mgbaldn/gba/MainActivity;->saturation:I

    invoke-virtual {v1, v3, v4}, Lio/mgbaldn/gba/GameView;->setColorMode(II)V

    .line 171
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-boolean v3, p0, Lio/mgbaldn/gba/MainActivity;->vScanlines:Z

    iget v4, p0, Lio/mgbaldn/gba/MainActivity;->vScanlineStrength:I

    invoke-virtual {v1, v3, v4}, Lio/mgbaldn/gba/GameView;->setVerticalScanlines(ZI)V

    .line 172
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget v3, p0, Lio/mgbaldn/gba/MainActivity;->pixelMode:I

    invoke-virtual {v1, v3}, Lio/mgbaldn/gba/GameView;->setPixelMode(I)V

    .line 173
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyPostProcess()V

    .line 174
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->applyFrameCounter()V

    .line 175
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->colors:[I

    invoke-virtual {v1, v3}, Lio/mgbaldn/gba/GameView;->setColors([I)V

    move v1, v0

    :goto_2
    const/4 v3, 0x2

    if-ge v1, v3, :cond_2

    .line 177
    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-object v4, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "panelColor"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v1, v4}, Lio/mgbaldn/gba/GameView;->setPanelColor(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 179
    :cond_2
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "panelMirror"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3}, Lio/mgbaldn/gba/GameView;->setPanelMirror(Z)V

    .line 180
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    iget-object v3, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "verticalColor"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v3}, Lio/mgbaldn/gba/GameView;->setVerticalColor(I)V

    .line 181
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->loadBackground()V

    .line 182
    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "rom"

    invoke-interface {v1, v3, p1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 183
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 184
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->startGame(Ljava/lang/String;)V

    .line 186
    :cond_3
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->refreshStatus()V

    .line 187
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->askForFolderAccess()V

    .line 188
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 189
    invoke-direct {p0, v0}, Lio/mgbaldn/gba/MainActivity;->connectUsb(Z)V

    :cond_4
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 219
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lio/mgbaldn/gba/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 220
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    invoke-virtual {v0}, Lio/mgbaldn/gba/Emulator;->stop()V

    .line 221
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    invoke-virtual {v0}, Lio/mgbaldn/gba/UsbLink;->close()V

    .line 222
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1328
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->keyBit(I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 1330
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {p1}, Lio/mgbaldn/gba/GameView;->otherKeys()I

    move-result p2

    or-int/2addr p2, v0

    invoke-virtual {p1, p2}, Lio/mgbaldn/gba/GameView;->setOtherKeys(I)V

    const/4 p1, 0x1

    return p1

    .line 1333
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1338
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->keyBit(I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 1340
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity;->gameView:Lio/mgbaldn/gba/GameView;

    invoke-virtual {p1}, Lio/mgbaldn/gba/GameView;->otherKeys()I

    move-result p2

    not-int v0, v0

    and-int/2addr p2, v0

    invoke-virtual {p1, p2}, Lio/mgbaldn/gba/GameView;->setOtherKeys(I)V

    const/4 p1, 0x1

    return p1

    .line 1343
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 195
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 196
    const-string v0, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 197
    invoke-direct {p0, p1}, Lio/mgbaldn/gba/MainActivity;->connectUsb(Z)V

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 213
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/mgbaldn/gba/Emulator;->setPaused(Z)V

    .line 214
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 359
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 360
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->setupFolders()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 203
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 204
    invoke-direct {p0}, Lio/mgbaldn/gba/MainActivity;->setupFolders()V

    .line 205
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->emulator:Lio/mgbaldn/gba/Emulator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/mgbaldn/gba/Emulator;->setPaused(Z)V

    .line 206
    iget v0, p0, Lio/mgbaldn/gba/MainActivity;->adapter:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->usbLink:Lio/mgbaldn/gba/UsbLink;

    invoke-virtual {v0}, Lio/mgbaldn/gba/UsbLink;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    invoke-direct {p0, v1}, Lio/mgbaldn/gba/MainActivity;->connectUsb(Z)V

    :cond_0
    return-void
.end method
.method private seedDefaults()V
    .locals 4

    # 0.1-zh.3: bake the captured visible settings as initial defaults. Only set missing keys.
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "adapter"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_adapter_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "adapter"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_adapter_done

    const-string v1, "showFps"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_showFps_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "showFps"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_showFps_done

    const-string v1, "showEspStatus"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_showEspStatus_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "showEspStatus"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_showEspStatus_done

    const-string v1, "controls"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_controls_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "controls"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_controls_done

    const-string v1, "scanlines"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_scanlines_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "scanlines"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_scanlines_done

    const-string v1, "scanlineStrength"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_scanlineStrength_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "scanlineStrength"

    const/16 v3, 0x14

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_scanlineStrength_done

    const-string v1, "vScanlines"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_vScanlines_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "vScanlines"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_vScanlines_done

    const-string v1, "vScanlineStrength"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :defaults_vScanlineStrength_done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "vScanlineStrength"

    const/16 v3, 0x14

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :defaults_vScanlineStrength_done

    return-void
.end method

.method private hasAyaHome()Z
    .locals 3

    :try_start_guard
    invoke-virtual {p0}, Lio/mgbaldn/gba/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.ayaneo.home"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    const/4 v0, 0x1

    return v0

    :try_end_guard
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_guard .. :try_end_guard} :catch_no_aya

    :catch_no_aya
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method
