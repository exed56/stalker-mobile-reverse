.class final Lru/stalker/ts/ShopMini$Pick;
.super Ljava/lang/Object;
.source "ShopMini.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ts/ShopMini;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pick"
.end annotation


# instance fields
.field art:Landroid/graphics/Bitmap;

.field final badge:Ljava/lang/String;

.field final color:I

.field final it:Lru/stalker/ts/ShopPage$Item;

.field final offer:Lru/stalker/ts/ShopHome$Offer;


# direct methods
.method constructor <init>(Lru/stalker/ts/ShopPage$Item;Lru/stalker/ts/ShopHome$Offer;Ljava/lang/String;I)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lru/stalker/ts/ShopMini$Pick;->it:Lru/stalker/ts/ShopPage$Item;

    .line 58
    iput-object p2, p0, Lru/stalker/ts/ShopMini$Pick;->offer:Lru/stalker/ts/ShopHome$Offer;

    .line 59
    iput-object p3, p0, Lru/stalker/ts/ShopMini$Pick;->badge:Ljava/lang/String;

    .line 60
    iput p4, p0, Lru/stalker/ts/ShopMini$Pick;->color:I

    return-void
.end method


# virtual methods
.method name()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lru/stalker/ts/ShopMini$Pick;->offer:Lru/stalker/ts/ShopHome$Offer;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lru/stalker/ts/ShopHome$Offer;->name:Ljava/lang/String;

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/ts/ShopMini$Pick;->it:Lru/stalker/ts/ShopPage$Item;

    iget-object v0, v0, Lru/stalker/ts/ShopPage$Item;->name:Ljava/lang/String;

    return-object v0
.end method

.method old()I
    .locals 1

    .line 63
    iget-object v0, p0, Lru/stalker/ts/ShopMini$Pick;->offer:Lru/stalker/ts/ShopHome$Offer;

    if-eqz v0, :cond_0

    iget v0, v0, Lru/stalker/ts/ShopHome$Offer;->old:I

    return v0

    :cond_0
    iget-object v0, p0, Lru/stalker/ts/ShopMini$Pick;->it:Lru/stalker/ts/ShopPage$Item;

    iget v0, v0, Lru/stalker/ts/ShopPage$Item;->old:I

    return v0
.end method

.method price()I
    .locals 1

    .line 65
    iget-object v0, p0, Lru/stalker/ts/ShopMini$Pick;->it:Lru/stalker/ts/ShopPage$Item;

    iget v0, v0, Lru/stalker/ts/ShopPage$Item;->price:I

    return v0
.end method
