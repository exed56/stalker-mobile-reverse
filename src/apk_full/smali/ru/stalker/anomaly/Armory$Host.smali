.class interface abstract Lru/stalker/anomaly/Armory$Host;
.super Ljava/lang/Object;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Armory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract bagKg()I
.end method

.method public abstract bags()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end method

.method public abstract balance()J
.end method

.method public abstract bundleOff()I
.end method

.method public abstract buy(Lru/stalker/anomaly/ShopPage$Item;ILandroid/widget/TextView;)V
.end method

.method public abstract buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;[II",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation
.end method

.method public abstract cats()[Ljava/lang/String;
.end method

.method public abstract close()V
.end method

.method public abstract daily(ZLjava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/function/Consumer<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation
.end method

.method public download(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public abstract gameDir()Ljava/io/File;
.end method

.method public abstract history()V
.end method

.method public hit()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract inGame()Z
.end method

.method public abstract item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;
.end method

.method public abstract items()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end method

.method public abstract kind(Lru/stalker/anomaly/ShopPage$Item;)Ljava/lang/String;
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

.method public abstract merc()Lru/stalker/anomaly/MercPanel;
.end method

.method public abstract offerItem(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopPage$Item;
.end method

.method public abstract openOld(Ljava/lang/String;)V
.end method

.method public abstract packs()[[I
.end method

.method public abstract payNote()Ljava/lang/String;
.end method

.method public abstract payPack(I)V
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

.method public abstract pop(Ljava/lang/String;)I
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

.method public abstract promo()Lorg/json/JSONObject;
.end method

.method public abstract rows(Lru/stalker/anomaly/ShopPage$Item;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ShopPage$Item;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopPage$Row;",
            ">;"
        }
    .end annotation
.end method

.method public abstract rubFor(J)I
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

.method public abstract subs(I)[Ljava/lang/String;
.end method

.method public abstract together(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract topupFor(Lru/stalker/anomaly/ShopPage$Item;I)V
.end method
