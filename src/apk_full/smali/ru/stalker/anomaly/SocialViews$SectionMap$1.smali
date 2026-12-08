.class Lru/stalker/anomaly/SocialViews$SectionMap$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialViews$SectionMap;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/SocialViews$SectionMap;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialViews$SectionMap;)V
    .locals 0

    .line 1433
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap$1;->this$0:Lru/stalker/anomaly/SocialViews$SectionMap;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 3

    .line 1435
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap$1;->this$0:Lru/stalker/anomaly/SocialViews$SectionMap;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result p1

    invoke-static {v0, v1, v2, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->-$$Nest$mzoomAt(Lru/stalker/anomaly/SocialViews$SectionMap;FFF)V

    const/4 p1, 0x1

    return p1
.end method
