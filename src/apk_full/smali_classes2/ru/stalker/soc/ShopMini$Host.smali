.class interface abstract Lru/stalker/soc/ShopMini$Host;
.super Ljava/lang/Object;
.source "ShopMini.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ShopMini;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract drawItem(Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;Landroid/graphics/RectF;)V
.end method

.method public abstract hit()Ljava/lang/String;
.end method

.method public abstract item(Ljava/lang/String;)Lru/stalker/soc/ShopPage$Item;
.end method

.method public abstract kits()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract offerItem(Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;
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
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end method

.method public abstract ready()Z
.end method
