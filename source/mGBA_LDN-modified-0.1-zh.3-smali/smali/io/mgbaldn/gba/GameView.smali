.class final Lio/mgbaldn/gba/GameView;
.super Landroid/view/SurfaceView;
.source "GameView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;
.implements Lio/mgbaldn/gba/Emulator$FrameListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mgbaldn/gba/GameView$Button;
    }
.end annotation


# static fields
.field static final COLOR_A:I = 0x1

.field static final COLOR_B:I = 0x2

.field static final COLOR_DPAD:I = 0x0

.field static final COLOR_L:I = 0x3

.field static final COLOR_NAMES:[Ljava/lang/String;

.field static final COLOR_R:I = 0x4

.field static final COLOR_SELECT:I = 0x6

.field static final COLOR_START:I = 0x5

.field static final KEY_A:I = 0x1

.field static final KEY_B:I = 0x2

.field static final KEY_DOWN:I = 0x80

.field static final KEY_L:I = 0x200

.field static final KEY_LEFT:I = 0x20

.field static final KEY_R:I = 0x100

.field static final KEY_RIGHT:I = 0x10

.field static final KEY_SELECT:I = 0x4

.field static final KEY_START:I = 0x8

.field static final KEY_UP:I = 0x40

.field static final MODE_BLACK_WHITE:I = 0x3

.field static final MODE_DMG:I = 0x4

.field static final MODE_MUTED:I = 0x1

.field static final MODE_NAMES:[Ljava/lang/String;

.field static final MODE_ORIGINAL:I = 0x0

.field static final MODE_VIVID:I = 0x2

.field static final PANEL_LEFT:I = 0x0

.field static final PANEL_RIGHT:I = 0x1

.field static final PIXEL_GRID:I = 0x1

.field static final PIXEL_NAMES:[Ljava/lang/String;

.field static final PIXEL_OFF:I = 0x0

.field static final PIXEL_RGB:I = 0x3

.field static final PIXEL_ROUND:I = 0x2


# instance fields
.field private final a:Lio/mgbaldn/gba/GameView$Button;

.field private final b:Lio/mgbaldn/gba/GameView$Button;

.field private volatile backgroundScaled:Landroid/graphics/Bitmap;

.field private backgroundSource:Landroid/graphics/Bitmap;

.field private final buttons:[Lio/mgbaldn/gba/GameView$Button;

.field private volatile colors:[I

.field private volatile controlsOpacity:I

.field private volatile controlsVisible:Z

.field private final counterBox:Landroid/graphics/Paint;

.field private final counterText:Landroid/graphics/Paint;

.field private final decorLock:Ljava/lang/Object;

.field private final dpad:Landroid/graphics/RectF;

.field private final fill:Landroid/graphics/Paint;

.field private volatile frameCounterInset:I

.field private volatile hardwareCanvas:Z

.field private final l:Lio/mgbaldn/gba/GameView$Button;

.field private volatile otherKeys:I

.field private overlayKey:I

.field private final overlayPaint:Landroid/graphics/Paint;

.field private final panelColor:[I

.field private volatile panelMirror:Z

.field private final panelPaint:Landroid/graphics/Paint;

.field private final panelScaled:[Landroid/graphics/Bitmap;

.field private final panelScaledKey:[I

.field private final panelSource:[Landroid/graphics/Bitmap;

.field private final picture:Landroid/graphics/Paint;

.field private volatile pixelMode:I

.field private final r:Lio/mgbaldn/gba/GameView$Button;

.field private scanlineOverlay:Landroid/graphics/Bitmap;

.field private volatile scanlineStrength:I

.field private volatile scanlines:Z

.field private final select:Lio/mgbaldn/gba/GameView$Button;

.field private volatile showFrameCounter:Z

.field private final source:Landroid/graphics/Rect;

.field private final start:Lio/mgbaldn/gba/GameView$Button;

.field private surfaceReady:Z

.field private final target:Landroid/graphics/RectF;

.field private final text:Landroid/graphics/Paint;

.field private volatile touchKeys:I

.field private volatile vScanlineStrength:I

.field private volatile vScanlines:Z

.field private volatile verticalColor:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x7

    .line 24
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "十字键"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "A"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "B"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "L"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "R"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const-string v1, "开始"

    const/4 v7, 0x5

    aput-object v1, v0, v7

    const/4 v1, 0x6

    const-string v8, "选择"

    aput-object v8, v0, v1

    sput-object v0, Lio/mgbaldn/gba/GameView;->COLOR_NAMES:[Ljava/lang/String;

    .line 101
    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "原色"

    aput-object v1, v0, v2

    const-string v1, "柔和"

    aput-object v1, v0, v3

    const-string v1, "鲜艳"

    aput-object v1, v0, v4

    const-string v1, "黑白"

    aput-object v1, v0, v5

    const-string v1, "DMG"

    aput-object v1, v0, v6

    sput-object v0, Lio/mgbaldn/gba/GameView;->MODE_NAMES:[Ljava/lang/String;

    .line 415
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "关闭"

    aput-object v1, v0, v2

    const-string v1, "像素网格"

    aput-object v1, v0, v3

    const-string v1, "圆角像素"

    aput-object v1, v0, v4

    const-string v1, "RGB 子像素"

    aput-object v1, v0, v5

    sput-object v0, Lio/mgbaldn/gba/GameView;->PIXEL_NAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 12

    .line 79
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance p1, Lio/mgbaldn/gba/GameView$Button;

    const-string v0, "A"

    const/4 v1, 0x1

    invoke-direct {p1, v1, v1, v0}, Lio/mgbaldn/gba/GameView$Button;-><init>(IILjava/lang/String;)V

    iput-object p1, p0, Lio/mgbaldn/gba/GameView;->a:Lio/mgbaldn/gba/GameView$Button;

    .line 40
    new-instance v0, Lio/mgbaldn/gba/GameView$Button;

    const-string v2, "B"

    const/4 v3, 0x2

    invoke-direct {v0, v3, v3, v2}, Lio/mgbaldn/gba/GameView$Button;-><init>(IILjava/lang/String;)V

    iput-object v0, p0, Lio/mgbaldn/gba/GameView;->b:Lio/mgbaldn/gba/GameView$Button;

    .line 41
    new-instance v2, Lio/mgbaldn/gba/GameView$Button;

    const-string v4, "L"

    const/16 v5, 0x200

    const/4 v6, 0x3

    invoke-direct {v2, v5, v6, v4}, Lio/mgbaldn/gba/GameView$Button;-><init>(IILjava/lang/String;)V

    iput-object v2, p0, Lio/mgbaldn/gba/GameView;->l:Lio/mgbaldn/gba/GameView$Button;

    .line 42
    new-instance v4, Lio/mgbaldn/gba/GameView$Button;

    const-string v5, "R"

    const/16 v7, 0x100

    const/4 v8, 0x4

    invoke-direct {v4, v7, v8, v5}, Lio/mgbaldn/gba/GameView$Button;-><init>(IILjava/lang/String;)V

    iput-object v4, p0, Lio/mgbaldn/gba/GameView;->r:Lio/mgbaldn/gba/GameView$Button;

    .line 43
    new-instance v5, Lio/mgbaldn/gba/GameView$Button;

    const-string v7, "开始"

    const/16 v9, 0x8

    const/4 v10, 0x5

    invoke-direct {v5, v9, v10, v7}, Lio/mgbaldn/gba/GameView$Button;-><init>(IILjava/lang/String;)V

    iput-object v5, p0, Lio/mgbaldn/gba/GameView;->start:Lio/mgbaldn/gba/GameView$Button;

    .line 44
    new-instance v7, Lio/mgbaldn/gba/GameView$Button;

    const-string v9, "选择"

    const/4 v11, 0x6

    invoke-direct {v7, v8, v11, v9}, Lio/mgbaldn/gba/GameView$Button;-><init>(IILjava/lang/String;)V

    iput-object v7, p0, Lio/mgbaldn/gba/GameView;->select:Lio/mgbaldn/gba/GameView$Button;

    .line 45
    new-array v9, v11, [Lio/mgbaldn/gba/GameView$Button;

    const/4 v11, 0x0

    aput-object p1, v9, v11

    aput-object v0, v9, v1

    aput-object v2, v9, v3

    aput-object v4, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    iput-object v9, p0, Lio/mgbaldn/gba/GameView;->buttons:[Lio/mgbaldn/gba/GameView$Button;

    .line 46
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    .line 49
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/mgbaldn/gba/GameView;->text:Landroid/graphics/Paint;

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lio/mgbaldn/gba/GameView;->picture:Landroid/graphics/Paint;

    .line 51
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lio/mgbaldn/gba/GameView;->overlayPaint:Landroid/graphics/Paint;

    .line 52
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lio/mgbaldn/gba/GameView;->source:Landroid/graphics/Rect;

    .line 53
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    .line 57
    iput-boolean v1, p0, Lio/mgbaldn/gba/GameView;->hardwareCanvas:Z

    .line 60
    iput-boolean v1, p0, Lio/mgbaldn/gba/GameView;->controlsVisible:Z

    const/16 v2, 0x23

    .line 61
    iput v2, p0, Lio/mgbaldn/gba/GameView;->controlsOpacity:I

    .line 63
    iput v2, p0, Lio/mgbaldn/gba/GameView;->scanlineStrength:I

    .line 65
    iput v2, p0, Lio/mgbaldn/gba/GameView;->vScanlineStrength:I

    .line 66
    iput v11, p0, Lio/mgbaldn/gba/GameView;->pixelMode:I

    const/4 v2, 0x7

    .line 67
    new-array v2, v2, [I

    fill-array-data v2, :array_0

    iput-object v2, p0, Lio/mgbaldn/gba/GameView;->colors:[I

    .line 70
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lio/mgbaldn/gba/GameView;->counterText:Landroid/graphics/Paint;

    .line 71
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, p0, Lio/mgbaldn/gba/GameView;->counterBox:Landroid/graphics/Paint;

    .line 72
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v5, p0, Lio/mgbaldn/gba/GameView;->decorLock:Ljava/lang/Object;

    const/high16 v5, -0x1000000

    .line 230
    filled-new-array {v5, v5}, [I

    move-result-object v6

    iput-object v6, p0, Lio/mgbaldn/gba/GameView;->panelColor:[I

    .line 231
    new-array v6, v3, [Landroid/graphics/Bitmap;

    iput-object v6, p0, Lio/mgbaldn/gba/GameView;->panelSource:[Landroid/graphics/Bitmap;

    .line 232
    new-array v6, v3, [Landroid/graphics/Bitmap;

    iput-object v6, p0, Lio/mgbaldn/gba/GameView;->panelScaled:[Landroid/graphics/Bitmap;

    .line 233
    new-array v3, v3, [I

    iput-object v3, p0, Lio/mgbaldn/gba/GameView;->panelScaledKey:[I

    .line 234
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lio/mgbaldn/gba/GameView;->panelPaint:Landroid/graphics/Paint;

    .line 241
    iput v5, p0, Lio/mgbaldn/gba/GameView;->verticalColor:I

    .line 80
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v3

    invoke-interface {v3, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 81
    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 82
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 p1, -0x1

    .line 83
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 85
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr p1, v0

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 p1, 0x66000000

    .line 86
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    invoke-virtual {p0, v1}, Lio/mgbaldn/gba/GameView;->setFocusable(Z)V

    return-void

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
.end method

.method private computeTarget(II)V
    .locals 4

    .line 345
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 346
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    int-to-float p1, p1

    div-float v2, v0, p1

    int-to-float p2, p2

    div-float v3, v1, p2

    .line 347
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr p1, v2

    mul-float/2addr p2, v2

    sub-float v2, v0, p1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sub-float/2addr v1, p2

    div-float v0, v1, v3

    .line 353
    :goto_0
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    .line 354
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    .line 355
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p1, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p2, v0

    invoke-virtual {v2, v1, v0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private drawControls(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 533
    iget v10, v0, Lio/mgbaldn/gba/GameView;->touchKeys:I

    .line 534
    iget-object v1, v0, Lio/mgbaldn/gba/GameView;->colors:[I

    .line 535
    iget v2, v0, Lio/mgbaldn/gba/GameView;->controlsOpacity:I

    int-to-float v2, v2

    const v3, 0x40233333    # 2.55f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/lit8 v3, v2, 0x5a

    const/16 v4, 0xff

    .line 536
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 537
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->buttons:[Lio/mgbaldn/gba/GameView$Button;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const v7, 0xffffff

    const/high16 v8, 0x40000000    # 2.0f

    if-ge v6, v4, :cond_5

    aget-object v12, v3, v6

    .line 538
    iget v13, v12, Lio/mgbaldn/gba/GameView$Button;->key:I

    and-int/2addr v13, v10

    if-eqz v13, :cond_0

    const/4 v13, 0x1

    goto :goto_1

    :cond_0
    move v13, v5

    .line 539
    :goto_1
    iget v14, v12, Lio/mgbaldn/gba/GameView$Button;->colorIndex:I

    aget v14, v1, v14

    .line 540
    iget-object v15, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    and-int/2addr v7, v14

    if-eqz v13, :cond_1

    move v13, v11

    goto :goto_2

    :cond_1
    move v13, v2

    :goto_2
    shl-int/lit8 v13, v13, 0x18

    or-int/2addr v7, v13

    invoke-virtual {v15, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 541
    iget-object v7, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v7, v8

    .line 542
    iget-object v13, v0, Lio/mgbaldn/gba/GameView;->a:Lio/mgbaldn/gba/GameView$Button;

    if-eq v12, v13, :cond_3

    iget-object v13, v0, Lio/mgbaldn/gba/GameView;->b:Lio/mgbaldn/gba/GameView$Button;

    if-ne v12, v13, :cond_2

    goto :goto_3

    .line 545
    :cond_2
    iget-object v8, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    iget-object v13, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v8, v7, v7, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 543
    :cond_3
    :goto_3
    iget-object v7, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    iget-object v13, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    iget-object v15, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->width()F

    move-result v15

    div-float/2addr v15, v8

    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v13, v15, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 547
    :goto_4
    iget-object v7, v0, Lio/mgbaldn/gba/GameView;->text:Landroid/graphics/Paint;

    invoke-static {v14}, Lio/mgbaldn/gba/GameView;->isLight(I)Z

    move-result v8

    if-eqz v8, :cond_4

    const/high16 v8, -0x34000000    # -3.3554432E7f

    goto :goto_5

    :cond_4
    const/4 v8, -0x1

    :goto_5
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 548
    iget-object v7, v12, Lio/mgbaldn/gba/GameView$Button;->label:Ljava/lang/String;

    iget-object v8, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    iget-object v12, v12, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    iget-object v13, v0, Lio/mgbaldn/gba/GameView;->text:Landroid/graphics/Paint;

    invoke-virtual {v13}, Landroid/graphics/Paint;->getTextSize()F

    move-result v13

    const v14, 0x3eb33333    # 0.35f

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    iget-object v13, v0, Lio/mgbaldn/gba/GameView;->text:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v8, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 550
    :cond_5
    aget v1, v1, v5

    .line 551
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v12

    .line 552
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    .line 553
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const v4, 0x3e2e147b    # 0.17f

    mul-float v14, v3, v4

    .line 554
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float v15, v3, v8

    .line 555
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    and-int v16, v1, v7

    shl-int/lit8 v1, v2, 0x18

    or-int v1, v16, v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v17, v12, v14

    sub-float v18, v13, v15

    add-float v19, v12, v14

    add-float v20, v13, v15

    div-float v21, v14, v8

    .line 556
    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v5, v20

    move/from16 v6, v21

    move/from16 v7, v21

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    sub-float v22, v12, v15

    sub-float v23, v13, v14

    add-float/2addr v15, v12

    add-float v24, v13, v14

    .line 557
    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    move/from16 v2, v22

    move/from16 v3, v23

    move v4, v15

    move/from16 v5, v24

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 558
    iget-object v1, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    shl-int/lit8 v2, v11, 0x18

    or-int v2, v16, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    and-int/lit8 v1, v10, 0x40

    const v11, 0x3e4ccccd    # 0.2f

    if-eqz v1, :cond_6

    mul-float v1, v14, v11

    sub-float v5, v13, v1

    .line 559
    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    move/from16 v6, v21

    move/from16 v7, v21

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_6
    and-int/lit16 v1, v10, 0x80

    if-eqz v1, :cond_7

    mul-float v1, v14, v11

    add-float v3, v13, v1

    .line 560
    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v17

    move/from16 v4, v19

    move/from16 v5, v20

    move/from16 v6, v21

    move/from16 v7, v21

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_7
    and-int/lit8 v1, v10, 0x20

    if-eqz v1, :cond_8

    mul-float v1, v14, v11

    sub-float v4, v12, v1

    .line 561
    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v5, v24

    move/from16 v6, v21

    move/from16 v7, v21

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_8
    and-int/lit8 v1, v10, 0x10

    if-eqz v1, :cond_9

    mul-float/2addr v14, v11

    add-float v2, v12, v14

    .line 562
    iget-object v8, v0, Lio/mgbaldn/gba/GameView;->fill:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v3, v23

    move v4, v15

    move/from16 v5, v24

    move/from16 v6, v21

    move/from16 v7, v21

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_9
    return-void
.end method

.method private drawFrameCounter(Landroid/graphics/Canvas;I)V
    .locals 9

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "帧 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 162
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->counterText:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    .line 163
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v1

    iget v2, p0, Lio/mgbaldn/gba/GameView;->frameCounterInset:I

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0xc

    int-to-float v1, v1

    .line 164
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->counterText:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 166
    iget-object v3, p0, Lio/mgbaldn/gba/GameView;->counterText:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getTextSize()F

    move-result v3

    const/high16 v8, 0x40c00000    # 6.0f

    add-float/2addr v3, v8

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v0

    add-float v6, v3, v4

    sub-float v2, v1, v2

    sub-float v3, v2, v4

    .line 167
    iget-object v7, p0, Lio/mgbaldn/gba/GameView;->counterBox:Landroid/graphics/Paint;

    move-object v2, p1

    move v4, v8

    move v5, v1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    sub-float/2addr v1, v0

    add-float/2addr v0, v8

    .line 168
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->counterText:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    const v3, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->counterText:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawOverlay(Landroid/graphics/Canvas;II)V
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    .line 459
    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 460
    iget-object v5, v0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 461
    iget-boolean v6, v0, Lio/mgbaldn/gba/GameView;->scanlines:Z

    .line 462
    iget-boolean v7, v0, Lio/mgbaldn/gba/GameView;->vScanlines:Z

    .line 463
    iget v8, v0, Lio/mgbaldn/gba/GameView;->scanlineStrength:I

    .line 464
    iget v9, v0, Lio/mgbaldn/gba/GameView;->vScanlineStrength:I

    .line 465
    iget v10, v0, Lio/mgbaldn/gba/GameView;->pixelMode:I

    mul-int/lit8 v11, v3, 0x1f

    add-int/2addr v11, v5

    mul-int/lit8 v11, v11, 0x1f

    add-int/2addr v11, v1

    mul-int/lit8 v11, v11, 0x1f

    add-int/2addr v11, v2

    mul-int/lit8 v11, v11, 0x1f

    if-eqz v6, :cond_0

    move v13, v8

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    :goto_0
    add-int/2addr v11, v13

    mul-int/lit8 v11, v11, 0x1f

    if-eqz v7, :cond_1

    move v13, v9

    goto :goto_1

    :cond_1
    const/4 v13, 0x0

    :goto_1
    add-int/2addr v11, v13

    mul-int/lit8 v11, v11, 0x1f

    add-int/2addr v11, v10

    .line 468
    iget-object v13, v0, Lio/mgbaldn/gba/GameView;->scanlineOverlay:Landroid/graphics/Bitmap;

    if-eqz v13, :cond_2

    iget v14, v0, Lio/mgbaldn/gba/GameView;->overlayKey:I

    if-eq v11, v14, :cond_e

    :cond_2
    if-eqz v13, :cond_3

    .line 470
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 472
    :cond_3
    sget-object v13, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v5, v13}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v13

    iput-object v13, v0, Lio/mgbaldn/gba/GameView;->scanlineOverlay:Landroid/graphics/Bitmap;

    .line 473
    new-instance v13, Landroid/graphics/Canvas;

    iget-object v14, v0, Lio/mgbaldn/gba/GameView;->scanlineOverlay:Landroid/graphics/Bitmap;

    invoke-direct {v13, v14}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    add-int/lit8 v14, v1, 0x1

    .line 478
    new-array v15, v14, [I

    add-int/lit8 v14, v2, 0x1

    .line 479
    new-array v14, v14, [I

    const/4 v12, 0x0

    :goto_2
    if-gt v12, v1, :cond_4

    int-to-float v4, v12

    move/from16 v20, v11

    int-to-float v11, v3

    mul-float/2addr v4, v11

    int-to-float v11, v1

    div-float/2addr v4, v11

    .line 481
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    aput v4, v15, v12

    add-int/lit8 v12, v12, 0x1

    move/from16 v11, v20

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    move/from16 v20, v11

    const/4 v4, 0x0

    :goto_3
    if-gt v4, v2, :cond_5

    int-to-float v11, v4

    int-to-float v12, v5

    mul-float/2addr v11, v12

    int-to-float v12, v2

    div-float/2addr v11, v12

    .line 484
    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    aput v11, v14, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_5
    const/4 v4, 0x1

    if-ne v10, v4, :cond_7

    int-to-float v10, v3

    int-to-float v11, v1

    div-float v11, v10, v11

    int-to-float v12, v5

    int-to-float v4, v2

    div-float v4, v12, v4

    .line 488
    invoke-static {v11, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v11, 0x3e3851ec    # 0.18f

    mul-float/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v11, 0x1

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 489
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    move-object/from16 v16, v14

    const/high16 v14, -0x80000000

    .line 490
    invoke-virtual {v11, v14}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v14, 0x1

    :goto_4
    if-gt v14, v1, :cond_6

    move/from16 v21, v5

    .line 492
    aget v5, v15, v14

    move/from16 v17, v14

    sub-int v14, v5, v4

    int-to-float v14, v14

    const/16 v18, 0x0

    int-to-float v5, v5

    move-object/from16 v22, v16

    move/from16 v23, v17

    move/from16 v16, v14

    move-object v14, v13

    move-object/from16 v24, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move/from16 v17, v5

    move/from16 v18, v12

    move-object/from16 v19, v11

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v23, 0x1

    move/from16 v5, v21

    move-object/from16 v16, v22

    move-object/from16 v15, v24

    goto :goto_4

    :cond_6
    move/from16 v21, v5

    move-object/from16 v24, v15

    move-object/from16 v22, v16

    const/4 v5, 0x1

    :goto_5
    if-gt v5, v2, :cond_b

    .line 495
    aget v12, v22, v5

    sub-int v14, v12, v4

    int-to-float v15, v14

    int-to-float v12, v12

    const/16 v16, 0x0

    move-object v14, v13

    move/from16 v17, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v10

    move/from16 v18, v12

    move-object/from16 v19, v11

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_7
    move/from16 v21, v5

    move-object/from16 v22, v14

    move-object/from16 v24, v15

    if-eqz v10, :cond_b

    .line 498
    invoke-direct {v0, v10}, Lio/mgbaldn/gba/GameView;->pixelTile(I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 499
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v11, 0x2

    if-ne v10, v11, :cond_8

    const/4 v10, 0x1

    goto :goto_6

    :cond_8
    const/4 v10, 0x0

    .line 500
    :goto_6
    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 501
    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10}, Landroid/graphics/Rect;-><init>()V

    const/4 v11, 0x0

    :goto_7
    if-ge v11, v2, :cond_a

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v1, :cond_9

    .line 504
    aget v14, v24, v12

    aget v15, v22, v11

    add-int/lit8 v12, v12, 0x1

    aget v0, v24, v12

    add-int/lit8 v16, v11, 0x1

    move/from16 v17, v12

    aget v12, v22, v16

    invoke-virtual {v10, v14, v15, v0, v12}, Landroid/graphics/Rect;->set(IIII)V

    const/4 v0, 0x0

    .line 505
    invoke-virtual {v13, v4, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    move-object/from16 v0, p0

    move/from16 v12, v17

    goto :goto_8

    :cond_9
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    goto :goto_7

    .line 508
    :cond_a
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 510
    :cond_b
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v4, 0x3f0ccccd    # 0.55f

    const v5, 0x40233333    # 2.55f

    if-eqz v6, :cond_c

    int-to-float v6, v8

    mul-float/2addr v6, v5

    .line 512
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v8, 0x0

    invoke-static {v6, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v8, 0x0

    :goto_9
    if-ge v8, v2, :cond_c

    .line 514
    aget v6, v22, v8

    add-int/lit8 v8, v8, 0x1

    aget v10, v22, v8

    sub-int/2addr v10, v6

    int-to-float v10, v10

    mul-float/2addr v10, v4

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    add-int/2addr v6, v10

    int-to-float v6, v6

    int-to-float v10, v3

    aget v11, v22, v8

    int-to-float v11, v11

    const/4 v15, 0x0

    move-object v14, v13

    move/from16 v16, v6

    move/from16 v17, v10

    move/from16 v18, v11

    move-object/from16 v19, v0

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_9

    :cond_c
    if-eqz v7, :cond_d

    int-to-float v2, v9

    mul-float/2addr v2, v5

    .line 518
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    move v12, v3

    :goto_a
    if-ge v12, v1, :cond_d

    .line 520
    aget v2, v24, v12

    add-int/lit8 v12, v12, 0x1

    aget v3, v24, v12

    sub-int/2addr v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v15, v2

    aget v2, v24, v12

    int-to-float v2, v2

    move/from16 v3, v21

    int-to-float v5, v3

    const/16 v16, 0x0

    move-object v14, v13

    move/from16 v17, v2

    move/from16 v18, v5

    move-object/from16 v19, v0

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_a

    :cond_d
    move-object/from16 v0, p0

    move/from16 v11, v20

    .line 523
    iput v11, v0, Lio/mgbaldn/gba/GameView;->overlayKey:I

    .line 525
    :cond_e
    iget-object v1, v0, Lio/mgbaldn/gba/GameView;->scanlineOverlay:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lio/mgbaldn/gba/GameView;->overlayPaint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawPanel(Landroid/graphics/Canvas;III)V
    .locals 17

    move-object/from16 v1, p0

    move/from16 v0, p2

    move/from16 v2, p3

    move/from16 v3, p4

    sub-int v4, v3, v2

    .line 266
    invoke-virtual/range {p0 .. p0}, Lio/mgbaldn/gba/GameView;->getHeight()I

    move-result v5

    if-lez v4, :cond_7

    if-gtz v5, :cond_0

    goto/16 :goto_6

    .line 270
    :cond_0
    iget-object v6, v1, Lio/mgbaldn/gba/GameView;->panelPaint:Landroid/graphics/Paint;

    iget-object v7, v1, Lio/mgbaldn/gba/GameView;->panelColor:[I

    aget v7, v7, v0

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v2, v2

    int-to-float v11, v3

    int-to-float v3, v5

    .line 271
    iget-object v13, v1, Lio/mgbaldn/gba/GameView;->panelPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    move-object/from16 v8, p1

    move v9, v2

    move v12, v3

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 273
    iget-object v6, v1, Lio/mgbaldn/gba/GameView;->decorLock:Ljava/lang/Object;

    monitor-enter v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_1

    .line 274
    :try_start_0
    iget-boolean v9, v1, Lio/mgbaldn/gba/GameView;->panelMirror:Z

    if-eqz v9, :cond_1

    move v9, v8

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_5

    :cond_1
    move v9, v7

    :goto_0
    if-eqz v9, :cond_2

    .line 275
    iget-object v10, v1, Lio/mgbaldn/gba/GameView;->panelSource:[Landroid/graphics/Bitmap;

    aget-object v7, v10, v7

    goto :goto_1

    :cond_2
    iget-object v7, v1, Lio/mgbaldn/gba/GameView;->panelSource:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v0

    :goto_1
    move-object v10, v7

    if-nez v10, :cond_3

    .line 277
    monitor-exit v6

    return-void

    :cond_3
    mul-int/lit8 v7, v4, 0x1f

    add-int/2addr v7, v5

    .line 280
    iget-object v11, v1, Lio/mgbaldn/gba/GameView;->panelScaled:[Landroid/graphics/Bitmap;

    aget-object v11, v11, v0

    const/4 v15, 0x0

    if-eqz v11, :cond_5

    iget-object v11, v1, Lio/mgbaldn/gba/GameView;->panelScaledKey:[I

    aget v11, v11, v0

    if-eq v11, v7, :cond_4

    goto :goto_2

    :cond_4
    move-object v9, v15

    goto :goto_4

    :cond_5
    :goto_2
    int-to-float v11, v4

    .line 281
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    div-float v12, v11, v12

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    div-float v13, v3, v13

    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 282
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    div-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v13, v11}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 283
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    div-float/2addr v3, v12

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-eqz v9, :cond_6

    .line 286
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    .line 287
    invoke-virtual {v3, v9, v11}, Landroid/graphics/Matrix;->postScale(FF)Z

    goto :goto_3

    :cond_6
    move-object v3, v15

    .line 289
    :goto_3
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    sub-int/2addr v9, v13

    div-int/lit8 v11, v9, 0x2

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    sub-int/2addr v9, v14

    div-int/lit8 v12, v9, 0x2

    const/16 v16, 0x0

    move-object v9, v15

    move-object v15, v3

    invoke-static/range {v10 .. v16}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 291
    iget-object v10, v1, Lio/mgbaldn/gba/GameView;->panelScaled:[Landroid/graphics/Bitmap;

    invoke-static {v3, v4, v5, v8}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v10, v0

    .line 292
    iget-object v3, v1, Lio/mgbaldn/gba/GameView;->panelScaledKey:[I

    aput v7, v3, v0

    .line 294
    :goto_4
    iget-object v3, v1, Lio/mgbaldn/gba/GameView;->panelScaled:[Landroid/graphics/Bitmap;

    aget-object v0, v3, v0

    .line 295
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    move-object/from16 v4, p1

    .line 296
    invoke-virtual {v4, v0, v2, v3, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void

    .line 295
    :goto_5
    :try_start_1
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_7
    :goto_6
    return-void
.end method

.method private static isLight(I)Z
    .locals 2

    .line 529
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x12b

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    mul-int/lit16 v1, v1, 0x24b

    add-int/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x72

    add-int/2addr v0, p0

    div-int/lit16 v0, v0, 0x3e8

    const/16 p0, 0x96

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private keysAt(FF)I
    .locals 8

    .line 586
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->buttons:[Lio/mgbaldn/gba/GameView$Button;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 587
    iget-object v5, v4, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    .line 588
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v6, v7

    .line 589
    iget v7, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v7, v6

    cmpl-float v7, p1, v7

    if-ltz v7, :cond_0

    iget v7, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v7, v6

    cmpg-float v7, p1, v7

    if-gtz v7, :cond_0

    iget v7, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v7, v6

    cmpl-float v7, p2, v7

    if-ltz v7, :cond_0

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v6

    cmpg-float v5, p2, v5

    if-gtz v5, :cond_0

    .line 590
    iget v4, v4, Lio/mgbaldn/gba/GameView$Button;->key:I

    or-int/2addr v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 593
    :cond_1
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sub-float/2addr p1, v0

    .line 594
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    sub-float/2addr p2, v0

    .line 595
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v0, v1

    .line 596
    iget-object v1, p0, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    .line 597
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v0

    if-gez v2, :cond_5

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v0, v2, v0

    if-gez v0, :cond_5

    cmpl-float v0, p1, v1

    if-lez v0, :cond_2

    or-int/lit8 v3, v3, 0x10

    :cond_2
    neg-float v0, v1

    cmpg-float p1, p1, v0

    if-gez p1, :cond_3

    or-int/lit8 v3, v3, 0x20

    :cond_3
    cmpl-float p1, p2, v1

    if-lez p1, :cond_4

    or-int/lit16 p1, v3, 0x80

    move v3, p1

    :cond_4
    cmpg-float p1, p2, v0

    if-gez p1, :cond_5

    or-int/lit8 v3, v3, 0x40

    :cond_5
    return v3
.end method

.method private pixelTile(I)Landroid/graphics/Bitmap;
    .locals 16

    move/from16 v0, p1

    const/16 v1, 0x10

    .line 428
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 429
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 430
    new-instance v9, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x66007878

    .line 444
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x40aa8f5c    # 5.33f

    const/high16 v6, 0x41800000    # 16.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, v8

    move-object v7, v9

    .line 445
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v0, 0x66780078

    .line 446
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v5, 0x412ab852    # 10.67f

    const v3, 0x40aa8f5c    # 5.33f

    .line 447
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const v0, 0x66787800

    .line 448
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x41800000    # 16.0f

    const v3, 0x412ab852    # 10.67f

    .line 449
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 434
    :cond_1
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 435
    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    const/high16 v14, 0x41800000    # 16.0f

    .line 436
    sget-object v15, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v13, 0x41800000    # 16.0f

    move-object v10, v0

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 437
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x41700000    # 15.0f

    invoke-direct {v2, v3, v3, v4, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    const/high16 v2, -0x74000000

    .line 438
    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 439
    invoke-virtual {v8, v0, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :goto_0
    return-object v1
.end method

.method private rebuildBackground()V
    .locals 7

    .line 203
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v0

    .line 204
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHeight()I

    move-result v1

    .line 205
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->backgroundSource:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    if-lez v0, :cond_2

    if-gt v1, v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v2, v0

    const/high16 v4, 0x43200000    # 160.0f

    mul-float/2addr v4, v2

    const/high16 v5, 0x43700000    # 240.0f

    div-float/2addr v4, v5

    .line 209
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    sub-int/2addr v1, v4

    if-gtz v1, :cond_1

    .line 212
    iput-object v3, p0, Lio/mgbaldn/gba/GameView;->backgroundScaled:Landroid/graphics/Bitmap;

    return-void

    .line 216
    :cond_1
    iget-object v3, p0, Lio/mgbaldn/gba/GameView;->backgroundSource:Landroid/graphics/Bitmap;

    .line 217
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v2, v4

    int-to-float v5, v1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v5, v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 218
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 219
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 220
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    sub-int/2addr v5, v2

    div-int/lit8 v5, v5, 0x2

    .line 221
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v6, v4

    div-int/lit8 v6, v6, 0x2

    .line 222
    invoke-static {v3, v5, v6, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x1

    .line 223
    invoke-static {v2, v0, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lio/mgbaldn/gba/GameView;->backgroundScaled:Landroid/graphics/Bitmap;

    return-void

    .line 206
    :cond_2
    :goto_0
    iput-object v3, p0, Lio/mgbaldn/gba/GameView;->backgroundScaled:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method getColors()[I
    .locals 1

    .line 191
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->colors:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public onFrame(Landroid/graphics/Bitmap;III)V
    .locals 7

    .line 362
    iget-boolean v0, p0, Lio/mgbaldn/gba/GameView;->surfaceReady:Z

    if-nez v0, :cond_0

    return-void

    .line 365
    :cond_0
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    .line 369
    iget-boolean v1, p0, Lio/mgbaldn/gba/GameView;->hardwareCanvas:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 371
    :try_start_0
    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockHardwareCanvas()Landroid/graphics/Canvas;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 373
    :catch_0
    iput-boolean v3, p0, Lio/mgbaldn/gba/GameView;->hardwareCanvas:Z

    :cond_1
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_2

    .line 377
    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v1

    :cond_2
    if-nez v1, :cond_3

    return-void

    .line 383
    :cond_3
    :try_start_1
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHeight()I

    move-result v4

    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v5

    if-le v4, v5, :cond_4

    iget v4, p0, Lio/mgbaldn/gba/GameView;->verticalColor:I

    goto :goto_1

    :cond_4
    const/high16 v4, -0x1000000

    :goto_1
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 384
    invoke-direct {p0, p2, p3}, Lio/mgbaldn/gba/GameView;->computeTarget(II)V

    .line 385
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHeight()I

    move-result v5

    if-le v4, v5, :cond_5

    .line 386
    iget-object v4, p0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {p0, v1, v3, v3, v4}, Lio/mgbaldn/gba/GameView;->drawPanel(Landroid/graphics/Canvas;III)V

    .line 387
    iget-object v4, p0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v5

    const/4 v6, 0x1

    invoke-direct {p0, v1, v6, v4, v5}, Lio/mgbaldn/gba/GameView;->drawPanel(Landroid/graphics/Canvas;III)V

    .line 389
    :cond_5
    iget-object v4, p0, Lio/mgbaldn/gba/GameView;->backgroundScaled:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_6

    .line 390
    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getHeight()I

    move-result v5

    invoke-virtual {p0}, Lio/mgbaldn/gba/GameView;->getWidth()I

    move-result v6

    if-le v5, v6, :cond_6

    .line 391
    iget-object v5, p0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 393
    :cond_6
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->source:Landroid/graphics/Rect;

    invoke-virtual {v2, v3, v3, p2, p3}, Landroid/graphics/Rect;->set(IIII)V

    .line 394
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->source:Landroid/graphics/Rect;

    iget-object v3, p0, Lio/mgbaldn/gba/GameView;->target:Landroid/graphics/RectF;

    iget-object v4, p0, Lio/mgbaldn/gba/GameView;->picture:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 395
    iget-boolean p1, p0, Lio/mgbaldn/gba/GameView;->scanlines:Z

    if-nez p1, :cond_7

    iget-boolean p1, p0, Lio/mgbaldn/gba/GameView;->vScanlines:Z

    if-nez p1, :cond_7

    iget p1, p0, Lio/mgbaldn/gba/GameView;->pixelMode:I

    if-eqz p1, :cond_8

    .line 396
    :cond_7
    invoke-direct {p0, v1, p2, p3}, Lio/mgbaldn/gba/GameView;->drawOverlay(Landroid/graphics/Canvas;II)V

    .line 398
    :cond_8
    iget-boolean p1, p0, Lio/mgbaldn/gba/GameView;->controlsVisible:Z

    if-eqz p1, :cond_9

    .line 399
    invoke-direct {p0, v1}, Lio/mgbaldn/gba/GameView;->drawControls(Landroid/graphics/Canvas;)V

    .line 401
    :cond_9
    iget-boolean p1, p0, Lio/mgbaldn/gba/GameView;->showFrameCounter:Z

    if-eqz p1, :cond_a

    .line 402
    invoke-direct {p0, v1, p4}, Lio/mgbaldn/gba/GameView;->drawFrameCounter(Landroid/graphics/Canvas;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 405
    :cond_a
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    return-void

    :catchall_0
    move-exception p1

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    .line 406
    throw p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 19

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v2, p2

    .line 312
    invoke-super/range {p0 .. p4}, Landroid/view/SurfaceView;->onSizeChanged(IIII)V

    .line 313
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    if-lt v2, v0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x0

    if-eqz v4, :cond_1

    int-to-float v6, v0

    const/high16 v7, 0x43200000    # 160.0f

    mul-float/2addr v6, v7

    const/high16 v7, 0x43700000    # 240.0f

    div-float/2addr v6, v7

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    int-to-float v7, v2

    if-eqz v4, :cond_2

    sub-float/2addr v7, v6

    :cond_2
    if-eqz v4, :cond_3

    move v5, v6

    :cond_3
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v8, v3, v6

    const v9, 0x3f0ccccd    # 0.55f

    mul-float/2addr v9, v7

    .line 318
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    if-eqz v4, :cond_4

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v9, v7

    add-float/2addr v9, v5

    goto :goto_2

    :cond_4
    int-to-float v9, v2

    const v10, 0x3f1eb852    # 0.62f

    mul-float/2addr v9, v10

    :goto_2
    const v10, 0x3e75c28f    # 0.24f

    int-to-float v11, v0

    if-eqz v4, :cond_5

    mul-float/2addr v11, v10

    goto :goto_3

    :cond_5
    const v12, 0x3e0f5c29    # 0.14f

    mul-float/2addr v11, v12

    .line 321
    :goto_3
    iget-object v12, v1, Lio/mgbaldn/gba/GameView;->dpad:Landroid/graphics/RectF;

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v8, v13

    sub-float v14, v11, v8

    sub-float v15, v9, v8

    add-float/2addr v11, v8

    add-float/2addr v8, v9

    invoke-virtual {v12, v14, v15, v11, v8}, Landroid/graphics/RectF;->set(FFFF)V

    const v8, 0x3e4ccccd    # 0.2f

    mul-float v11, v3, v8

    mul-float v12, v7, v10

    .line 323
    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const v12, 0x3f666666    # 0.9f

    int-to-float v14, v0

    if-eqz v4, :cond_6

    const v15, 0x3f5c28f6    # 0.86f

    mul-float/2addr v14, v15

    goto :goto_4

    :cond_6
    mul-float/2addr v14, v12

    :goto_4
    int-to-float v15, v0

    if-eqz v4, :cond_7

    const v16, 0x3f28f5c3    # 0.66f

    goto :goto_5

    :cond_7
    const v16, 0x3f47ae14    # 0.78f

    :goto_5
    mul-float v15, v15, v16

    .line 326
    iget-object v6, v1, Lio/mgbaldn/gba/GameView;->a:Lio/mgbaldn/gba/GameView$Button;

    iget-object v6, v6, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    div-float v13, v11, v13

    sub-float v10, v14, v13

    mul-float/2addr v12, v11

    sub-float v12, v9, v12

    sub-float v16, v12, v13

    const v17, 0x3e99999a    # 0.3f

    mul-float v18, v11, v17

    add-float v8, v16, v18

    add-float/2addr v14, v13

    add-float/2addr v12, v13

    add-float v12, v12, v18

    invoke-virtual {v6, v10, v8, v14, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 327
    iget-object v6, v1, Lio/mgbaldn/gba/GameView;->b:Lio/mgbaldn/gba/GameView$Button;

    iget-object v6, v6, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    sub-float v8, v15, v13

    const v10, 0x3d4ccccd    # 0.05f

    mul-float/2addr v10, v11

    add-float/2addr v10, v9

    add-float/2addr v15, v13

    const v12, 0x3f866666    # 1.05f

    mul-float/2addr v11, v12

    add-float/2addr v9, v11

    invoke-virtual {v6, v8, v10, v15, v9}, Landroid/graphics/RectF;->set(FFFF)V

    int-to-float v0, v0

    mul-float v6, v0, v17

    const v8, 0x3eae147b    # 0.34f

    mul-float/2addr v8, v3

    .line 328
    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const v8, 0x3eb851ec    # 0.36f

    mul-float/2addr v8, v6

    const v9, 0x3d23d70a    # 0.04f

    if-eqz v4, :cond_8

    mul-float/2addr v7, v9

    add-float/2addr v5, v7

    goto :goto_6

    :cond_8
    int-to-float v4, v2

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v4

    .line 331
    :goto_6
    iget-object v4, v1, Lio/mgbaldn/gba/GameView;->l:Lio/mgbaldn/gba/GameView$Button;

    iget-object v4, v4, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    mul-float/2addr v9, v0

    add-float v7, v9, v6

    add-float/2addr v8, v5

    invoke-virtual {v4, v9, v5, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 332
    iget-object v4, v1, Lio/mgbaldn/gba/GameView;->r:Lio/mgbaldn/gba/GameView$Button;

    iget-object v4, v4, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    const v7, 0x3f75c28f    # 0.96f

    mul-float/2addr v7, v0

    sub-float v6, v7, v6

    invoke-virtual {v4, v6, v5, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v8, v0, v4

    const v4, 0x3e75c28f    # 0.24f

    mul-float v10, v3, v4

    .line 333
    invoke-static {v8, v10}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3ea3d70a    # 0.32f

    mul-float/2addr v5, v4

    int-to-float v2, v2

    const v6, 0x3fe66666    # 1.8f

    mul-float/2addr v6, v5

    sub-float/2addr v2, v6

    .line 336
    iget-object v6, v1, Lio/mgbaldn/gba/GameView;->select:Lio/mgbaldn/gba/GameView$Button;

    iget-object v6, v6, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v0, v7

    const v7, 0x3f8ccccd    # 1.1f

    mul-float/2addr v7, v4

    sub-float v8, v0, v7

    const v9, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v9

    sub-float v9, v0, v4

    add-float/2addr v5, v2

    invoke-virtual {v6, v8, v2, v9, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 337
    iget-object v6, v1, Lio/mgbaldn/gba/GameView;->start:Lio/mgbaldn/gba/GameView$Button;

    iget-object v6, v6, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    add-float/2addr v4, v0

    add-float/2addr v0, v7

    invoke-virtual {v6, v4, v2, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 338
    iget-object v0, v1, Lio/mgbaldn/gba/GameView;->text:Landroid/graphics/Paint;

    const v2, 0x3d3851ec    # 0.045f

    mul-float/2addr v3, v2

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 339
    iget-object v2, v1, Lio/mgbaldn/gba/GameView;->decorLock:Ljava/lang/Object;

    monitor-enter v2

    .line 340
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lio/mgbaldn/gba/GameView;->rebuildBackground()V

    .line 341
    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 570
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    move v3, v1

    .line 572
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v4

    if-ge v1, v4, :cond_1

    const/4 v4, 0x6

    if-ne v0, v4, :cond_0

    .line 573
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v4

    if-ne v1, v4, :cond_0

    goto :goto_1

    .line 576
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-direct {p0, v4, v5}, Lio/mgbaldn/gba/GameView;->keysAt(FF)I

    move-result v4

    or-int/2addr v3, v4

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    .line 579
    :cond_2
    iput v1, p0, Lio/mgbaldn/gba/GameView;->touchKeys:I

    .line 580
    iget p1, p0, Lio/mgbaldn/gba/GameView;->touchKeys:I

    iget v0, p0, Lio/mgbaldn/gba/GameView;->otherKeys:I

    or-int/2addr p1, v0

    invoke-static {p1}, Lio/mgbaldn/gba/Native;->setKeys(I)V

    return v2
.end method

.method otherKeys()I
    .locals 1

    .line 305
    iget v0, p0, Lio/mgbaldn/gba/GameView;->otherKeys:I

    return v0
.end method

.method setBackgroundImage(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 196
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->decorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 197
    :try_start_0
    iput-object p1, p0, Lio/mgbaldn/gba/GameView;->backgroundSource:Landroid/graphics/Bitmap;

    .line 198
    invoke-direct {p0}, Lio/mgbaldn/gba/GameView;->rebuildBackground()V

    .line 199
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method setColorMode(II)V
    .locals 13

    .line 104
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const/16 v1, 0x64

    .line 105
    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    const/16 v2, 0x14

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq p1, v4, :cond_4

    const/4 v4, 0x2

    if-eq p1, v4, :cond_3

    const/4 v4, 0x3

    if-eq p1, v4, :cond_2

    const/4 v6, 0x4

    if-eq p1, v6, :cond_0

    move-object v3, v5

    goto/16 :goto_1

    .line 131
    :cond_0
    new-array v7, v4, [F

    fill-array-data v7, :array_0

    .line 132
    new-array v8, v4, [F

    fill-array-data v8, :array_1

    .line 133
    new-array v2, v2, [F

    :goto_0
    if-ge v3, v4, :cond_1

    .line 135
    aget v9, v8, v3

    aget v10, v7, v3

    sub-float/2addr v9, v10

    const/high16 v10, 0x437f0000    # 255.0f

    div-float/2addr v9, v10

    mul-int/lit8 v10, v3, 0x5

    const v11, 0x3e991687    # 0.299f

    mul-float/2addr v11, v9

    .line 136
    aput v11, v2, v10

    add-int/lit8 v11, v10, 0x1

    const v12, 0x3f1645a2    # 0.587f

    mul-float/2addr v12, v9

    .line 137
    aput v12, v2, v11

    add-int/lit8 v11, v10, 0x2

    const v12, 0x3de978d5    # 0.114f

    mul-float/2addr v9, v12

    .line 138
    aput v9, v2, v11

    add-int/2addr v10, v6

    .line 139
    aget v9, v7, v3

    aput v9, v2, v10

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/16 v3, 0x12

    const/high16 v4, 0x3f800000    # 1.0f

    .line 141
    aput v4, v2, v3

    .line 142
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 143
    invoke-virtual {v0, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    goto :goto_1

    .line 124
    :cond_2
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v2, 0x0

    .line 125
    invoke-virtual {v3, v2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    goto :goto_1

    .line 118
    :cond_3
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    const v4, 0x3fa66666    # 1.3f

    .line 119
    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 120
    new-instance v4, Landroid/graphics/ColorMatrix;

    new-array v2, v2, [F

    fill-array-data v2, :array_2

    invoke-direct {v4, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    goto :goto_1

    .line 110
    :cond_4
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    const v4, 0x3f3851ec    # 0.72f

    .line 111
    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 112
    new-instance v4, Landroid/graphics/ColorMatrix;

    new-array v2, v2, [F

    fill-array-data v2, :array_3

    invoke-direct {v4, v2}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 114
    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    :goto_1
    if-eqz v3, :cond_5

    .line 150
    invoke-virtual {v0, v3}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    .line 152
    :cond_5
    iget-object v2, p0, Lio/mgbaldn/gba/GameView;->picture:Landroid/graphics/Paint;

    if-nez p1, :cond_6

    if-lt p2, v1, :cond_6

    goto :goto_2

    :cond_6
    new-instance v5, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v5, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    :goto_2
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void

    :array_0
    .array-data 4
        0x41b00000    # 22.0f
        0x424c0000    # 51.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_1
    .array-data 4
        0x431c0000    # 156.0f
        0x43330000    # 179.0f
        0x42680000    # 58.0f
    .end array-data

    :array_2
    .array-data 4
        0x3f8a3d71    # 1.08f
        0x0
        0x0
        0x0
        -0x3ee00000    # -10.0f
        0x0
        0x3f8a3d71    # 1.08f
        0x0
        0x0
        -0x3ee00000    # -10.0f
        0x0
        0x0
        0x3f8a3d71    # 1.08f
        0x0
        -0x3ee00000    # -10.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x3f6b851f    # 0.92f
        0x0
        0x0
        0x0
        0x41200000    # 10.0f
        0x0
        0x3f6b851f    # 0.92f
        0x0
        0x0
        0x41200000    # 10.0f
        0x0
        0x0
        0x3f6b851f    # 0.92f
        0x0
        0x41200000    # 10.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method setColors([I)V
    .locals 0

    .line 187
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lio/mgbaldn/gba/GameView;->colors:[I

    return-void
.end method

.method setControlsOpacity(I)V
    .locals 1

    const/16 v0, 0x64

    .line 178
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x5

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lio/mgbaldn/gba/GameView;->controlsOpacity:I

    return-void
.end method

.method setControlsVisible(Z)V
    .locals 0

    .line 174
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->controlsVisible:Z

    return-void
.end method

.method setFrameCounter(ZI)V
    .locals 0

    .line 156
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->showFrameCounter:Z

    .line 157
    iput p2, p0, Lio/mgbaldn/gba/GameView;->frameCounterInset:I

    return-void
.end method

.method setOtherKeys(I)V
    .locals 1

    .line 300
    iput p1, p0, Lio/mgbaldn/gba/GameView;->otherKeys:I

    .line 301
    iget p1, p0, Lio/mgbaldn/gba/GameView;->touchKeys:I

    iget v0, p0, Lio/mgbaldn/gba/GameView;->otherKeys:I

    or-int/2addr p1, v0

    invoke-static {p1}, Lio/mgbaldn/gba/Native;->setKeys(I)V

    return-void
.end method

.method setPanelColor(II)V
    .locals 2

    .line 237
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->panelColor:[I

    const/high16 v1, -0x1000000

    or-int/2addr p2, v1

    aput p2, v0, p1

    return-void
.end method

.method setPanelImage(ILandroid/graphics/Bitmap;)V
    .locals 2

    .line 248
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->decorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_0
    iget-object v1, p0, Lio/mgbaldn/gba/GameView;->panelSource:[Landroid/graphics/Bitmap;

    aput-object p2, v1, p1

    .line 250
    iget-object p1, p0, Lio/mgbaldn/gba/GameView;->panelScaled:[Landroid/graphics/Bitmap;

    const/4 p2, 0x0

    const/4 v1, 0x0

    aput-object v1, p1, p2

    const/4 p2, 0x1

    .line 251
    aput-object v1, p1, p2

    .line 252
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method setPanelMirror(Z)V
    .locals 3

    .line 257
    iget-object v0, p0, Lio/mgbaldn/gba/GameView;->decorLock:Ljava/lang/Object;

    monitor-enter v0

    .line 258
    :try_start_0
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->panelMirror:Z

    .line 259
    iget-object p1, p0, Lio/mgbaldn/gba/GameView;->panelScaled:[Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-object v2, p1, v1

    .line 260
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method setPixelMode(I)V
    .locals 0

    .line 423
    iput p1, p0, Lio/mgbaldn/gba/GameView;->pixelMode:I

    return-void
.end method

.method setScanlines(ZI)V
    .locals 0

    .line 182
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->scanlines:Z

    const/16 p1, 0x64

    .line 183
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x5

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lio/mgbaldn/gba/GameView;->scanlineStrength:I

    return-void
.end method

.method setVerticalColor(I)V
    .locals 1

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    .line 244
    iput p1, p0, Lio/mgbaldn/gba/GameView;->verticalColor:I

    return-void
.end method

.method setVerticalScanlines(ZI)V
    .locals 0

    .line 418
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->vScanlines:Z

    const/16 p1, 0x64

    .line 419
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x5

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lio/mgbaldn/gba/GameView;->vScanlineStrength:I

    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x1

    .line 610
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->surfaceReady:Z

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    const/4 p1, 0x0

    .line 618
    iput-boolean p1, p0, Lio/mgbaldn/gba/GameView;->surfaceReady:Z

    return-void
.end method
