.class public final synthetic Lru/stalker/hub/PromoBadge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/PromoBadge;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/PromoBadge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/PromoBadge$$ExternalSyntheticLambda0;->f$0:Lru/stalker/hub/PromoBadge;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/hub/PromoBadge$$ExternalSyntheticLambda0;->f$0:Lru/stalker/hub/PromoBadge;

    invoke-virtual {v0, p1}, Lru/stalker/hub/PromoBadge;->lambda$restart$0$ru-stalker-hub-PromoBadge(Landroid/animation/ValueAnimator;)V

    return-void
.end method
