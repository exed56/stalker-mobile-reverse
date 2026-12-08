.class public final synthetic Lru/stalker/cs/ShopHome$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/ShopHome;

.field public final synthetic f$1:Lru/stalker/cs/ShopHome$Offer;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/ShopHome;Lru/stalker/cs/ShopHome$Offer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/ShopHome$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cs/ShopHome;

    iput-object p2, p0, Lru/stalker/cs/ShopHome$$ExternalSyntheticLambda11;->f$1:Lru/stalker/cs/ShopHome$Offer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/ShopHome$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cs/ShopHome;

    iget-object v1, p0, Lru/stalker/cs/ShopHome$$ExternalSyntheticLambda11;->f$1:Lru/stalker/cs/ShopHome$Offer;

    invoke-virtual {v0, v1, p1}, Lru/stalker/cs/ShopHome;->lambda$offerTile$8$ru-stalker-cs-ShopHome(Lru/stalker/cs/ShopHome$Offer;Landroid/view/View;)V

    return-void
.end method
