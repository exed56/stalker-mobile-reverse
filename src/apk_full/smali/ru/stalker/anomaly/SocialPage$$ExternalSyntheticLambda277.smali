.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda277;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda277;->f$0:Lru/stalker/anomaly/SocialPage;

    iput p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda277;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda277;->f$0:Lru/stalker/anomaly/SocialPage;

    iget v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda277;->f$1:I

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/SocialPage;->lambda$renderSeasonHistory$318$ru-stalker-anomaly-SocialPage(ILandroid/view/View;)V

    return-void
.end method
