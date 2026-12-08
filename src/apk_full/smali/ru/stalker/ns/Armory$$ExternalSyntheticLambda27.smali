.class public final synthetic Lru/stalker/ns/Armory$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/Armory;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/Armory;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/Armory$$ExternalSyntheticLambda27;->f$0:Lru/stalker/ns/Armory;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ns/Armory$$ExternalSyntheticLambda27;->f$0:Lru/stalker/ns/Armory;

    check-cast p1, Lru/stalker/ns/ShopPage$Item;

    check-cast p2, Lru/stalker/ns/ShopPage$Item;

    invoke-virtual {v0, p1, p2}, Lru/stalker/ns/Armory;->lambda$showHome$25$ru-stalker-ns-Armory(Lru/stalker/ns/ShopPage$Item;Lru/stalker/ns/ShopPage$Item;)I

    move-result p1

    return p1
.end method
