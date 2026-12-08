.class public final synthetic Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ShopPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ShopPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/soc/ShopPage;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda42;->f$0:Lru/stalker/soc/ShopPage;

    check-cast p1, Lru/stalker/soc/ShopPage$Item;

    check-cast p2, Lru/stalker/soc/ShopPage$Item;

    invoke-virtual {v0, p1, p2}, Lru/stalker/soc/ShopPage;->lambda$showCat$28$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;Lru/stalker/soc/ShopPage$Item;)I

    move-result p1

    return p1
.end method
