.class final Lru/stalker/anomaly/ShopPage$Item;
.super Ljava/lang/Object;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field actorVisual:Ljava/lang/String;

.field art:Landroid/graphics/Bitmap;

.field buyLabel:Ljava/lang/String;

.field cat:I

.field cls:Ljava/lang/String;

.field cost:I

.field desc:Ljava/lang/String;

.field elems:[[I

.field ex:[I

.field gh:I

.field gw:I

.field gx:I

.field gy:I

.field icon:Landroid/graphics/Bitmap;

.field maxQty:I

.field merc:I

.field name:Ljava/lang/String;

.field offer:Lru/stalker/anomaly/ShopHome$Offer;

.field old:I

.field price:I

.field s:Ljava/lang/String;

.field shadow:Landroid/graphics/Bitmap;

.field shadowOff:[I

.field single:Z

.field sub:I

.field synth:Z

.field t:Lorg/json/JSONObject;

.field tier:I

.field visual:Ljava/lang/String;

.field weight:F


# direct methods
.method constructor <init>()V
    .locals 1

    .line 378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    .line 380
    iput v0, p0, Lru/stalker/anomaly/ShopPage$Item;->maxQty:I

    const/4 v0, -0x1

    .line 393
    iput v0, p0, Lru/stalker/anomaly/ShopPage$Item;->merc:I

    return-void
.end method


# virtual methods
.method num(Ljava/lang/String;)F
    .locals 6

    .line 412
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 416
    :cond_0
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v4, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v5, p1, v2

    .line 418
    :try_start_0
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    int-to-float p1, v3

    div-float v0, v4, p1

    :goto_1
    return v0
.end method

.method special()Z
    .locals 2

    .line 402
    iget v0, p0, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    iget v0, p0, Lru/stalker/anomaly/ShopPage$Item;->tier:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method stackable()Z
    .locals 3

    .line 404
    iget-boolean v0, p0, Lru/stalker/anomaly/ShopPage$Item;->single:Z

    if-nez v0, :cond_1

    iget v0, p0, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    const/16 v2, 0x9

    if-eq v0, v2, :cond_0

    const/4 v2, 0x7

    if-eq v0, v2, :cond_0

    const/16 v2, 0xa

    if-ne v0, v2, :cond_1

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method str(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 408
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$Item;->t:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$Item;->t:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    return-object v1
.end method
