.class interface abstract Lru/stalker/anomaly/ShopMini$Host;
.super Ljava/lang/Object;
.source "ShopMini.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopMini;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract drawItem(Landroid/graphics/Canvas;Lru/stalker/anomaly/ShopPage$Item;Landroid/graphics/RectF;)V
.end method

.method public abstract hit()Ljava/lang/String;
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

.method public abstract offerItem(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopPage$Item;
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

.method public abstract ready()Z
.end method
