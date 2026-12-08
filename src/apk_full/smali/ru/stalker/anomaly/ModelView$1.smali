.class Lru/stalker/anomaly/ModelView$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ModelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModelView;->touch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModelView;

.field final synthetic val$k:F


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModelView;F)V
    .locals 0

    .line 191
    iput-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    iput p2, p0, Lru/stalker/anomaly/ModelView$1;->val$k:F

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 212
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    iget v0, p1, Lru/stalker/anomaly/ModelView;->zoomTarget:F

    const v1, 0x3fb33333    # 1.4f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const v0, 0x400ccccd    # 2.2f

    :goto_0
    iput v0, p1, Lru/stalker/anomaly/ModelView;->zoomTarget:F

    .line 213
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lru/stalker/anomaly/ModelView;->-$$Nest$fputtouchAt(Lru/stalker/anomaly/ModelView;J)V

    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 193
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lru/stalker/anomaly/ModelView;->-$$Nest$fputspin(Lru/stalker/anomaly/ModelView;F)V

    .line 194
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lru/stalker/anomaly/ModelView;->-$$Nest$fputtouchAt(Lru/stalker/anomaly/ModelView;J)V

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 205
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    const p2, 0x3ed70a3d    # 0.42f

    mul-float/2addr p3, p2

    iget p2, p0, Lru/stalker/anomaly/ModelView$1;->val$k:F

    mul-float/2addr p3, p2

    const/high16 p2, 0x44340000    # 720.0f

    invoke-static {p2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p3, -0x3bcc0000    # -720.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/ModelView;->-$$Nest$fputspin(Lru/stalker/anomaly/ModelView;F)V

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    .line 198
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    const/4 p2, 0x1

    if-le p1, p2, :cond_0

    const/4 p1, 0x0

    return p1

    .line 199
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    iget v0, p1, Lru/stalker/anomaly/ModelView;->yaw:F

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr p3, v1

    iget v1, p0, Lru/stalker/anomaly/ModelView$1;->val$k:F

    mul-float/2addr p3, v1

    sub-float/2addr v0, p3

    iput v0, p1, Lru/stalker/anomaly/ModelView;->yaw:F

    .line 200
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    iget p3, p1, Lru/stalker/anomaly/ModelView;->pitch:F

    const v0, 0x3e6147ae    # 0.22f

    mul-float/2addr p4, v0

    iget v0, p0, Lru/stalker/anomaly/ModelView$1;->val$k:F

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    const/high16 p4, 0x42000000    # 32.0f

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 p4, -0x3f000000    # -8.0f

    invoke-static {p4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    iput p3, p1, Lru/stalker/anomaly/ModelView;->pitch:F

    .line 201
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    invoke-static {p1, p3, p4}, Lru/stalker/anomaly/ModelView;->-$$Nest$fputtouchAt(Lru/stalker/anomaly/ModelView;J)V

    return p2
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 209
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$1;->this$0:Lru/stalker/anomaly/ModelView;

    invoke-virtual {p1}, Lru/stalker/anomaly/ModelView;->performClick()Z

    move-result p1

    return p1
.end method
