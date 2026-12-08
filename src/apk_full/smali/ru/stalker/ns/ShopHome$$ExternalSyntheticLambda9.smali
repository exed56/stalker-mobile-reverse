.class public final synthetic Lru/stalker/ns/ShopHome$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/ShopHome;

.field public final synthetic f$1:Lru/stalker/ns/ShopPage$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/ShopHome;Lru/stalker/ns/ShopPage$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/ShopHome$$ExternalSyntheticLambda9;->f$0:Lru/stalker/ns/ShopHome;

    iput-object p2, p0, Lru/stalker/ns/ShopHome$$ExternalSyntheticLambda9;->f$1:Lru/stalker/ns/ShopPage$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/ShopHome$$ExternalSyntheticLambda9;->f$0:Lru/stalker/ns/ShopHome;

    iget-object v1, p0, Lru/stalker/ns/ShopHome$$ExternalSyntheticLambda9;->f$1:Lru/stalker/ns/ShopPage$Item;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ns/ShopHome;->lambda$itemTile$7$ru-stalker-ns-ShopHome(Lru/stalker/ns/ShopPage$Item;Landroid/view/View;)V

    return-void
.end method
