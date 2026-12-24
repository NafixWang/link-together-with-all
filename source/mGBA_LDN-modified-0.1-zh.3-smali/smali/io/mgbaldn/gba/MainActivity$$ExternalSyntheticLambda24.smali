.class public final synthetic Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lio/mgbaldn/gba/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lio/mgbaldn/gba/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;->f$0:Lio/mgbaldn/gba/MainActivity;

    iput p2, p0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;->f$0:Lio/mgbaldn/gba/MainActivity;

    iget v1, p0, Lio/mgbaldn/gba/MainActivity$$ExternalSyntheticLambda24;->f$1:I

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1, p1}, Lio/mgbaldn/gba/MainActivity;->$r8$lambda$IWBgM8riSWlzgBNGi3GfwEb-8RY(Lio/mgbaldn/gba/MainActivity;ILandroid/graphics/Bitmap;)V

    return-void
.end method
