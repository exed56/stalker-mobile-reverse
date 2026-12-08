.class public final synthetic Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage$BalanceChip;

.field public final synthetic f$1:J

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage$BalanceChip;JJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ShopPage$BalanceChip;

    iput-wide p2, p0, Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;->f$1:J

    iput-wide p4, p0, Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ShopPage$BalanceChip;

    iget-wide v1, p0, Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;->f$1:J

    iget-wide v3, p0, Lru/stalker/anomaly/ShopPage$BalanceChip$$ExternalSyntheticLambda0;->f$2:J

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopPage$BalanceChip;->lambda$animateTo$0$ru-stalker-anomaly-ShopPage$BalanceChip(JJLandroid/animation/ValueAnimator;)V

    return-void
.end method
