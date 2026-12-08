.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Lru/stalker/anomaly/ShopApi$Reply;

.field public final synthetic f$2:Lru/stalker/anomaly/ShopApi$Reply;

.field public final synthetic f$3:Lru/stalker/anomaly/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$1:Lru/stalker/anomaly/ShopApi$Reply;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$2:Lru/stalker/anomaly/ShopApi$Reply;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$3:Lru/stalker/anomaly/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$1:Lru/stalker/anomaly/ShopApi$Reply;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$2:Lru/stalker/anomaly/ShopApi$Reply;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda200;->f$3:Lru/stalker/anomaly/ShopApi$Reply;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/SocialPage;->lambda$loadSeasonLeague$122$ru-stalker-anomaly-SocialPage(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
