.class public final synthetic Lru/stalker/cop/Armory$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/Armory;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/Armory;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/Armory$$ExternalSyntheticLambda31;->f$0:Lru/stalker/cop/Armory;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/Armory$$ExternalSyntheticLambda31;->f$0:Lru/stalker/cop/Armory;

    check-cast p1, Lru/stalker/cop/ShopPage$Item;

    check-cast p2, Lru/stalker/cop/ShopPage$Item;

    invoke-virtual {v0, p1, p2}, Lru/stalker/cop/Armory;->lambda$showHome$25$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I

    move-result p1

    return p1
.end method
