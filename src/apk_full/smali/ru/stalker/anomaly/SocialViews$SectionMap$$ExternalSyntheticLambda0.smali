.class public final synthetic Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialViews$SectionMap;

.field public final synthetic f$1:F

.field public final synthetic f$2:[F

.field public final synthetic f$3:F

.field public final synthetic f$4:F


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialViews$SectionMap;F[FFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SocialViews$SectionMap;

    iput p2, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$1:F

    iput-object p3, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$2:[F

    iput p4, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$3:F

    iput p5, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$4:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/SocialViews$SectionMap;

    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$1:F

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$2:[F

    iget v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$3:F

    iget v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;->f$4:F

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->lambda$show$0$ru-stalker-anomaly-SocialViews$SectionMap(F[FFFLandroid/animation/ValueAnimator;)V

    return-void
.end method
