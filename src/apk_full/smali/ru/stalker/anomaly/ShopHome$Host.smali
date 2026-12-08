.class interface abstract Lru/stalker/anomaly/ShopHome$Host;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract catCount(I)I
.end method

.method public abstract drawItem(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;Landroid/graphics/RectF;)V
.end method

.method public abstract item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;
.end method

.method public abstract kits()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract mercs()Z
.end method

.method public abstract openCat(I)V
.end method

.method public abstract openItem(Lru/stalker/anomaly/ShopPage$Item;)V
.end method

.method public abstract openKits()V
.end method

.method public abstract openMercs()V
.end method

.method public abstract openOffer(Lru/stalker/anomaly/ShopHome$Offer;)V
.end method

.method public abstract openServices()V
.end method

.method public abstract peace()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract popular()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract priced()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end method

.method public abstract promos()Lorg/json/JSONArray;
.end method

.method public abstract services()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end method
