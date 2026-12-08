.class Lru/stalker/soc/ModelView$2;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "ModelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/ModelView;->touch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/ModelView;


# direct methods
.method constructor <init>(Lru/stalker/soc/ModelView;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lru/stalker/soc/ModelView$2;->this$0:Lru/stalker/soc/ModelView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 220
    iget-object v0, p0, Lru/stalker/soc/ModelView$2;->this$0:Lru/stalker/soc/ModelView;

    iget v1, v0, Lru/stalker/soc/ModelView;->zoom:F

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    mul-float/2addr v1, p1

    const p1, 0x40266666    # 2.6f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v1, 0x3f59999a    # 0.85f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Lru/stalker/soc/ModelView;->zoom:F

    iput p1, v0, Lru/stalker/soc/ModelView;->zoomTarget:F

    .line 221
    iget-object p1, p0, Lru/stalker/soc/ModelView$2;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lru/stalker/soc/ModelView;->-$$Nest$fputtouchAt(Lru/stalker/soc/ModelView;J)V

    const/4 p1, 0x1

    return p1
.end method
