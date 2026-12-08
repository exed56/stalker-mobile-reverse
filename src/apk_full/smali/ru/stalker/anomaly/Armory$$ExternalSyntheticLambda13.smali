.class public final synthetic Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/Armory;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/Armory;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda13;->f$0:Lru/stalker/anomaly/Armory;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/Armory$$ExternalSyntheticLambda13;->f$0:Lru/stalker/anomaly/Armory;

    check-cast p1, Lru/stalker/anomaly/ShopPage$Item;

    check-cast p2, Lru/stalker/anomaly/ShopPage$Item;

    invoke-virtual {v0, p1, p2}, Lru/stalker/anomaly/Armory;->lambda$showHome$25$ru-stalker-anomaly-Armory(Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopPage$Item;)I

    move-result p1

    return p1
.end method
