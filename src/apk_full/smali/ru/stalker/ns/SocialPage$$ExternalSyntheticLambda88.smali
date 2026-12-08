.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda88;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Lru/stalker/ns/SocialViews$ContractCard;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Lru/stalker/ns/SocialViews$ContractCard;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda88;->f$0:Lru/stalker/ns/SocialPage;

    iput-object p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda88;->f$1:Lru/stalker/ns/SocialViews$ContractCard;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda88;->f$0:Lru/stalker/ns/SocialPage;

    iget-object v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda88;->f$1:Lru/stalker/ns/SocialViews$ContractCard;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ns/SocialPage;->lambda$contractCard$305$ru-stalker-ns-SocialPage(Lru/stalker/ns/SocialViews$ContractCard;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
