.class public final synthetic Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:F

.field public final synthetic f$2:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;FLandroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;->f$0:Landroid/view/View;

    iput p2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;->f$1:F

    iput-object p3, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;->f$2:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;->f$0:Landroid/view/View;

    iget v1, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;->f$1:F

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$$ExternalSyntheticLambda7;->f$2:Landroid/widget/FrameLayout;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/anomaly/GameActivity;->lambda$makeShopButton$18(Landroid/view/View;FLandroid/widget/FrameLayout;Landroid/animation/ValueAnimator;)V

    return-void
.end method
