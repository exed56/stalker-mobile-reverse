.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:[[B

.field public final synthetic f$2:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;[[BLandroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;->f$1:[[B

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;->f$2:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;->f$1:[[B

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda345;->f$2:Landroid/widget/ImageView;

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/SocialPage;->lambda$photoUpload$115$ru-stalker-anomaly-SocialPage([[BLandroid/widget/ImageView;Landroid/net/Uri;)V

    return-void
.end method
