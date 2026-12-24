.class public final synthetic Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lio/mgbaldn/gba/GameView;


# direct methods
.method public synthetic constructor <init>(Lio/mgbaldn/gba/GameView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;->f$0:Lio/mgbaldn/gba/GameView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda0;->f$0:Lio/mgbaldn/gba/GameView;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {v0, p1}, Lio/mgbaldn/gba/GameView;->setBackgroundImage(Landroid/graphics/Bitmap;)V

    return-void
.end method
