.class Lio/mgbaldn/gba/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mgbaldn/gba/MainActivity;->addSlider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILjava/util/function/IntConsumer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mgbaldn/gba/MainActivity;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$min:I

.field final synthetic val$onChange:Ljava/util/function/IntConsumer;

.field final synthetic val$title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lio/mgbaldn/gba/MainActivity;Landroid/widget/TextView;Ljava/lang/String;ILjava/util/function/IntConsumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 501
    iput-object p1, p0, Lio/mgbaldn/gba/MainActivity$2;->this$0:Lio/mgbaldn/gba/MainActivity;

    iput-object p2, p0, Lio/mgbaldn/gba/MainActivity$2;->val$title:Landroid/widget/TextView;

    iput-object p3, p0, Lio/mgbaldn/gba/MainActivity$2;->val$label:Ljava/lang/String;

    iput p4, p0, Lio/mgbaldn/gba/MainActivity$2;->val$min:I

    iput-object p5, p0, Lio/mgbaldn/gba/MainActivity$2;->val$onChange:Ljava/util/function/IntConsumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 504
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity$2;->val$title:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lio/mgbaldn/gba/MainActivity$2;->val$label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "："

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lio/mgbaldn/gba/MainActivity$2;->val$min:I

    add-int/2addr v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_0

    .line 506
    iget-object p1, p0, Lio/mgbaldn/gba/MainActivity$2;->val$onChange:Ljava/util/function/IntConsumer;

    iget p3, p0, Lio/mgbaldn/gba/MainActivity$2;->val$min:I

    add-int/2addr p2, p3

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
