.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda378;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Lru/stalker/anomaly/SocialViews$ContractCard;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Lru/stalker/anomaly/SocialViews$ContractCard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda378;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda378;->f$1:Lru/stalker/anomaly/SocialViews$ContractCard;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda378;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda378;->f$1:Lru/stalker/anomaly/SocialViews$ContractCard;

    invoke-virtual {v0, v1, p1}, Lru/stalker/anomaly/SocialPage;->lambda$contractCard$305$ru-stalker-anomaly-SocialPage(Lru/stalker/anomaly/SocialViews$ContractCard;Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
