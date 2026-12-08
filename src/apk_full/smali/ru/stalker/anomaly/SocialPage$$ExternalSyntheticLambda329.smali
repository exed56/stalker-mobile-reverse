.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Lru/stalker/anomaly/ShopApi$Reply;

.field public final synthetic f$4:Lru/stalker/anomaly/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;ILandroid/widget/LinearLayout;Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$0:Lru/stalker/anomaly/SocialPage;

    iput p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$1:I

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$3:Lru/stalker/anomaly/ShopApi$Reply;

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$4:Lru/stalker/anomaly/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$0:Lru/stalker/anomaly/SocialPage;

    iget v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$1:I

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$3:Lru/stalker/anomaly/ShopApi$Reply;

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda329;->f$4:Lru/stalker/anomaly/SocialViews$Plate;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/SocialPage;->lambda$previewShare$195$ru-stalker-anomaly-SocialPage(ILandroid/widget/LinearLayout;Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/SocialViews$Plate;)V

    return-void
.end method
