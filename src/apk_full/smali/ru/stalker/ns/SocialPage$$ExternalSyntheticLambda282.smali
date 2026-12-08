.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Lru/stalker/ns/ShopApi$Reply;

.field public final synthetic f$2:Lru/stalker/ns/ShopApi$Reply;

.field public final synthetic f$3:Lru/stalker/ns/ShopApi$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Lru/stalker/ns/ShopApi$Reply;Lru/stalker/ns/ShopApi$Reply;Lru/stalker/ns/ShopApi$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$0:Lru/stalker/ns/SocialPage;

    iput-object p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$1:Lru/stalker/ns/ShopApi$Reply;

    iput-object p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$2:Lru/stalker/ns/ShopApi$Reply;

    iput-object p4, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$3:Lru/stalker/ns/ShopApi$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$0:Lru/stalker/ns/SocialPage;

    iget-object v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$1:Lru/stalker/ns/ShopApi$Reply;

    iget-object v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$2:Lru/stalker/ns/ShopApi$Reply;

    iget-object v3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda282;->f$3:Lru/stalker/ns/ShopApi$Reply;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ns/SocialPage;->lambda$loadSeasonLeague$122$ru-stalker-ns-SocialPage(Lru/stalker/ns/ShopApi$Reply;Lru/stalker/ns/ShopApi$Reply;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
