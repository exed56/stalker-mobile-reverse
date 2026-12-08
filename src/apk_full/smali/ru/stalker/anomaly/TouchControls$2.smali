.class Lru/stalker/anomaly/TouchControls$2;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TouchControls;)V
    .locals 0

    .line 1662
    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 10

    .line 1664
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetediting(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mpadMode(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetcurtainOpen(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 1668
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getDisplay()Landroid/view/Display;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    const/4 v3, 0x3

    .line 1669
    iget-object v4, p1, Landroid/hardware/SensorEvent;->values:[F

    if-ne v0, v3, :cond_2

    aget v2, v4, v2

    goto :goto_1

    :cond_2
    aget v2, v4, v2

    neg-float v2, v2

    .line 1670
    :goto_1
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    if-ne v0, v3, :cond_3

    aget p1, p1, v1

    neg-float p1, p1

    goto :goto_2

    :cond_3
    aget p1, p1, v1

    :goto_2
    float-to-double v2, v2

    float-to-double v4, p1

    .line 1671
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    cmpg-double p1, v6, v8

    if-gez p1, :cond_4

    goto/16 :goto_5

    .line 1672
    :cond_4
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    neg-double v2, v2

    double-to-float p1, v2

    .line 1673
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltBase(Lru/stalker/anomaly/TouchControls;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0, p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputtiltBase(Lru/stalker/anomaly/TouchControls;F)V

    .line 1674
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltBase(Lru/stalker/anomaly/TouchControls;)F

    move-result v0

    sub-float/2addr p1, v0

    .line 1675
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x40c00000    # 6.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_6

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltBase(Lru/stalker/anomaly/TouchControls;)F

    move-result v2

    const v3, 0x3ca3d70a    # 0.02f

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    invoke-static {v0, v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputtiltBase(Lru/stalker/anomaly/TouchControls;F)V

    .line 1676
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltKey(Lru/stalker/anomaly/TouchControls;)I

    move-result v0

    const/high16 v2, 0x41600000    # 14.0f

    cmpl-float v2, p1, v2

    if-lez v2, :cond_7

    const/16 v1, 0x21

    goto :goto_3

    :cond_7
    const/high16 v2, -0x3ea00000    # -14.0f

    cmpg-float v2, p1, v2

    if-gez v2, :cond_8

    const/16 v1, 0x2d

    goto :goto_3

    .line 1679
    :cond_8
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v2, 0x41000000    # 8.0f

    cmpg-float p1, p1, v2

    if-gez p1, :cond_9

    goto :goto_3

    :cond_9
    move v1, v0

    .line 1680
    :goto_3
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltKey(Lru/stalker/anomaly/TouchControls;)I

    move-result p1

    if-eq v1, p1, :cond_d

    .line 1681
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltKey(Lru/stalker/anomaly/TouchControls;)I

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltKey(Lru/stalker/anomaly/TouchControls;)I

    move-result p1

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$smkeyUp(I)V

    :cond_a
    if-eqz v1, :cond_b

    .line 1683
    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$smkeyDown(I)V

    .line 1684
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/TouchControls;->performHapticFeedback(I)Z

    .line 1686
    :cond_b
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1, v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputtiltKey(Lru/stalker/anomaly/TouchControls;I)V

    .line 1687
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    return-void

    .line 1665
    :cond_c
    :goto_4
    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltKey(Lru/stalker/anomaly/TouchControls;)I

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettiltKey(Lru/stalker/anomaly/TouchControls;)I

    move-result p1

    invoke-static {p1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$smkeyUp(I)V

    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {p1, v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputtiltKey(Lru/stalker/anomaly/TouchControls;I)V

    iget-object p1, p0, Lru/stalker/anomaly/TouchControls$2;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    :cond_d
    :goto_5
    return-void
.end method
