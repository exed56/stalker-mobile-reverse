.class Lru/stalker/anomaly/GamepadActivity$1;
.super Ljava/lang/Object;
.source "GamepadActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GamepadActivity;->stickSlider(Ljava/lang/String;Ljava/lang/String;FLjava/io/File;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GamepadActivity;

.field final synthetic val$base:F

.field final synthetic val$gameDir:Ljava/io/File;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$label:Landroid/widget/TextView;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GamepadActivity;Landroid/widget/TextView;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 244
    iput-object p1, p0, Lru/stalker/anomaly/GamepadActivity$1;->this$0:Lru/stalker/anomaly/GamepadActivity;

    iput-object p2, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$label:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$gameDir:Ljava/io/File;

    iput-object p5, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$key:Ljava/lang/String;

    iput p6, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$base:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 245
    iget-object p1, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$label:Landroid/widget/TextView;

    iget-object p3, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$name:Ljava/lang/String;

    add-int/lit8 p2, p2, 0x19

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "%"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 4

    .line 248
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity$1;->this$0:Lru/stalker/anomaly/GamepadActivity;

    iget-object v1, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$gameDir:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$key:Ljava/lang/String;

    iget v3, p0, Lru/stalker/anomaly/GamepadActivity$1;->val$base:F

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    add-int/lit8 p1, p1, 0x19

    int-to-float p1, p1

    mul-float/2addr v3, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr v3, p1

    invoke-static {v3}, Lru/stalker/anomaly/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lru/stalker/anomaly/GamepadActivity;->-$$Nest$msaveStick(Lru/stalker/anomaly/GamepadActivity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
