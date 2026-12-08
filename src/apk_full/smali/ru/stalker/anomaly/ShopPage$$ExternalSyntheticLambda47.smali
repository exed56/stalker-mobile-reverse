.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda47;->f$0:Lru/stalker/anomaly/ShopPage;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda47;->f$0:Lru/stalker/anomaly/ShopPage;

    check-cast p1, Lru/stalker/anomaly/ShopPage$Item;

    check-cast p2, Lru/stalker/anomaly/ShopPage$Item;

    invoke-virtual {v0, p1, p2}, Lru/stalker/anomaly/ShopPage;->lambda$showCat$28$ru-stalker-anomaly-ShopPage(Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopPage$Item;)I

    move-result p1

    return p1
.end method
