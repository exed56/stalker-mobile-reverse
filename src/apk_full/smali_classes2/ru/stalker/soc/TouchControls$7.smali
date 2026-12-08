.class Lru/stalker/soc/TouchControls$7;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/TouchControls;->tuneSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/TouchControls;

.field final synthetic val$b:Lru/stalker/soc/TouchControls$Btn;

.field final synthetic val$opText:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lru/stalker/soc/TouchControls;Lru/stalker/soc/TouchControls$Btn;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2797
    iput-object p1, p0, Lru/stalker/soc/TouchControls$7;->this$0:Lru/stalker/soc/TouchControls;

    iput-object p2, p0, Lru/stalker/soc/TouchControls$7;->val$b:Lru/stalker/soc/TouchControls$Btn;

    iput-object p3, p0, Lru/stalker/soc/TouchControls$7;->val$opText:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 2799
    iget-object p1, p0, Lru/stalker/soc/TouchControls$7;->val$b:Lru/stalker/soc/TouchControls$Btn;

    int-to-float p3, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p3, v0

    iput p3, p1, Lru/stalker/soc/TouchControls$Btn;->op:F

    .line 2800
    iget-object p1, p0, Lru/stalker/soc/TouchControls$7;->val$opText:Landroid/widget/TextView;

    invoke-static {p2}, Lru/stalker/soc/TouchControls;->-$$Nest$smopLabel(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2801
    iget-object p1, p0, Lru/stalker/soc/TouchControls$7;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {p1}, Lru/stalker/soc/TouchControls;->invalidate()V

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
