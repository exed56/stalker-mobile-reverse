.class public final synthetic Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ShopPage;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ShopPage;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda64;->f$0:Lru/stalker/ts/ShopPage;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda64;->f$0:Lru/stalker/ts/ShopPage;

    check-cast p1, Lru/stalker/ts/ShopPage$Item;

    check-cast p2, Lru/stalker/ts/ShopPage$Item;

    invoke-virtual {v0, p1, p2}, Lru/stalker/ts/ShopPage;->lambda$showCat$27$ru-stalker-ts-ShopPage(Lru/stalker/ts/ShopPage$Item;Lru/stalker/ts/ShopPage$Item;)I

    move-result p1

    return p1
.end method
