.class Lru/stalker/anomaly/TouchControls$7;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/TouchControls;->tuneSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TouchControls;

.field final synthetic val$b:Lru/stalker/anomaly/TouchControls$Btn;

.field final synthetic val$opText:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TouchControls;Lru/stalker/anomaly/TouchControls$Btn;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3327
    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$7;->this$0:Lru/stalker/anomaly/TouchControls;

    iput-object p2, p0, Lru/stalker/anomaly/TouchControls$7;->val$b:Lru/stalker/anomaly/TouchControls$Btn;

    iput-object p3, p0, Lru/stalker/anomaly/TouchControls$7;->val$opText:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 3329
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$7;->val$b:Lru/stalker/anomaly/TouchControls$Btn;

    int-to-float p3, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p3, v0

    iput p3, p1, Lru/stalker/anomaly/TouchControls$Btn;->op:F

    .line 3330
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$7;->val$opText:Landroid/widget/TextView;

    invoke-static {p2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$smopLabel(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3331
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$7;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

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
