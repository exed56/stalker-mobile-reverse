.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:F

.field public final synthetic f$2:F


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;FF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;->f$0:Landroid/widget/TextView;

    iput p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;->f$1:F

    iput p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;->f$2:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;->f$0:Landroid/widget/TextView;

    iget v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;->f$1:F

    iget v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda190;->f$2:F

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/SocialPage;->lambda$fitLine$475(Landroid/widget/TextView;FF)V

    return-void
.end method
