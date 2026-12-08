.class final Lru/stalker/anomaly/ShopHome$Offer;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Offer"
.end annotation


# static fields
.field static final KIT:I = 0x0

.field static final PEACE:I = 0x2

.field static final SERVICE:I = 0x1


# instance fields
.field final art:Ljava/lang/String;

.field final desc:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final itemN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final itemS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final kind:I

.field final maxQty:I

.field final name:Ljava/lang/String;

.field final old:I

.field final price:I

.field final s:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V
    .locals 1

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome$Offer;->itemN:Ljava/util/List;

    .line 227
    iput p1, p0, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    .line 228
    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$Offer;->s:Ljava/lang/String;

    .line 229
    iput-object p3, p0, Lru/stalker/anomaly/ShopHome$Offer;->id:Ljava/lang/String;

    .line 230
    iput-object p4, p0, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    .line 231
    iput-object p5, p0, Lru/stalker/anomaly/ShopHome$Offer;->desc:Ljava/lang/String;

    .line 232
    iput-object p6, p0, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    .line 233
    iput p7, p0, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    .line 234
    iput p8, p0, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    .line 235
    iput p9, p0, Lru/stalker/anomaly/ShopHome$Offer;->maxQty:I

    return-void
.end method


# virtual methods
.method discount()I
    .locals 3

    .line 238
    iget v0, p0, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iget v1, p0, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    if-le v0, v1, :cond_0

    if-lez v0, :cond_0

    sub-int v1, v0, v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method label()Ljava/lang/String;
    .locals 2

    .line 240
    iget v0, p0, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    if-nez v0, :cond_0

    const-string v0, "\u041d\u0410\u0411\u041e\u0420"

    return-object v0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string v0, "\u041c\u0418\u0420 \u0421 \u0413\u0420\u0423\u041f\u041f\u0418\u0420\u041e\u0412\u041a\u041e\u0419"

    return-object v0

    :cond_1
    const-string v0, "\u0423\u0421\u041b\u0423\u0413\u0410"

    return-object v0
.end method
