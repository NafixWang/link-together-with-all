.class final Lio/mgbaldn/gba/GameView$Button;
.super Ljava/lang/Object;
.source "GameView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mgbaldn/gba/GameView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Button"
.end annotation


# instance fields
.field final area:Landroid/graphics/RectF;

.field final colorIndex:I

.field final key:I

.field final label:Ljava/lang/String;


# direct methods
.method constructor <init>(IILjava/lang/String;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/mgbaldn/gba/GameView$Button;->area:Landroid/graphics/RectF;

    .line 33
    iput p1, p0, Lio/mgbaldn/gba/GameView$Button;->key:I

    .line 34
    iput p2, p0, Lio/mgbaldn/gba/GameView$Button;->colorIndex:I

    .line 35
    iput-object p3, p0, Lio/mgbaldn/gba/GameView$Button;->label:Ljava/lang/String;

    return-void
.end method
