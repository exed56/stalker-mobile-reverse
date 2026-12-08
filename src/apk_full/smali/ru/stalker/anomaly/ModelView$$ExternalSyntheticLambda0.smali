.class public final synthetic Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ModelView;

.field public final synthetic f$1:Landroid/view/ScaleGestureDetector;

.field public final synthetic f$2:Landroid/view/GestureDetector;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ModelView;Landroid/view/ScaleGestureDetector;Landroid/view/GestureDetector;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ModelView;

    iput-object p2, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;->f$1:Landroid/view/ScaleGestureDetector;

    iput-object p3, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;->f$2:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ModelView;

    iget-object v1, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;->f$1:Landroid/view/ScaleGestureDetector;

    iget-object v2, p0, Lru/stalker/anomaly/ModelView$$ExternalSyntheticLambda0;->f$2:Landroid/view/GestureDetector;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/anomaly/ModelView;->lambda$touch$4$ru-stalker-anomaly-ModelView(Landroid/view/ScaleGestureDetector;Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
