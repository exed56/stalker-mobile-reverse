.class Lru/stalker/cop/TouchControls$1;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/cop/TouchControls;)V
    .locals 0

    .line 1105
    iput-object p1, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 6

    .line 1107
    iget-wide v0, p1, Landroid/hardware/SensorEvent;->timestamp:J

    .line 1108
    iget-object v2, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroLastNs(Lru/stalker/cop/TouchControls;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroLastNs(Lru/stalker/cop/TouchControls;)J

    move-result-wide v4

    sub-long v4, v0, v4

    long-to-float v2, v4

    const v4, 0x3089705f    # 1.0E-9f

    mul-float/2addr v2, v4

    .line 1109
    :goto_0
    iget-object v4, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4, v0, v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fputgyroLastNs(Lru/stalker/cop/TouchControls;J)V

    cmpg-float v0, v2, v3

    if-lez v0, :cond_8

    const v0, 0x3dcccccd    # 0.1f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_1

    goto/16 :goto_3

    .line 1112
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetediting(Lru/stalker/cop/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/cop/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroOn(Lru/stalker/cop/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    .line 1113
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v3, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v3}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroMuteUntil(Lru/stalker/cop/TouchControls;)J

    move-result-wide v3

    cmp-long v0, v0, v3

    if-gez v0, :cond_3

    goto :goto_3

    .line 1114
    :cond_3
    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroMode(Lru/stalker/cop/TouchControls;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$maiming(Lru/stalker/cop/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$mengineZoomed(Lru/stalker/cop/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_3

    .line 1115
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    goto :goto_1

    :cond_5
    move v0, v1

    :goto_1
    const/4 v3, 0x3

    if-ne v0, v3, :cond_6

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_6
    const/high16 v0, -0x40800000    # -1.0f

    .line 1117
    :goto_2
    iget-object v3, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    mul-float/2addr v3, v0

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v1

    neg-float p1, p1

    mul-float/2addr p1, v0

    .line 1118
    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroInvY(Lru/stalker/cop/TouchControls;)Z

    move-result v0

    if-eqz v0, :cond_7

    neg-float p1, p1

    .line 1119
    :cond_7
    iget-object v0, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgyroSens(Lru/stalker/cop/TouchControls;)F

    move-result v0

    const v1, 0x43d08000    # 417.0f

    mul-float/2addr v0, v1

    mul-float/2addr v0, v2

    .line 1120
    iget-object v1, p0, Lru/stalker/cop/TouchControls$1;->this$0:Lru/stalker/cop/TouchControls;

    mul-float/2addr v3, v0

    mul-float/2addr p1, v0

    invoke-static {v1, v3, p1}, Lru/stalker/cop/TouchControls;->-$$Nest$mmouseMove(Lru/stalker/cop/TouchControls;FF)V

    :cond_8
    :goto_3
    return-void
.end method
