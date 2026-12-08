.class Lru/stalker/anomaly/ModelView$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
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


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModelView;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lru/stalker/anomaly/ModelView$2;->this$0:Lru/stalker/anomaly/ModelView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 219
    iget-object v0, p0, Lru/stalker/anomaly/ModelView$2;->this$0:Lru/stalker/anomaly/ModelView;

    iget v1, v0, Lru/stalker/anomaly/ModelView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const p1, 0x40266666    # 2.6f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v1, 0x3f59999a    # 0.85f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lru/stalker/anomaly/ModelView;->zoom:F

    iput p1, v0, Lru/stalker/anomaly/ModelView;->zoomTarget:F

    .line 220
    iget-object p1, p0, Lru/stalker/anomaly/ModelView$2;->this$0:Lru/stalker/anomaly/ModelView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lru/stalker/anomaly/ModelView;->-$$Nest$fputtouchAt(Lru/stalker/anomaly/ModelView;J)V

    const/4 p1, 0x1

    return p1
.end method
