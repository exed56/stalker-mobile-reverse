.class final Lru/stalker/anomaly/ShopHome$Frame;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# static fields
.field private static final FP:Landroid/graphics/Paint;


# instance fields
.field final b:F

.field private bitmap:Landroid/graphics/Bitmap;

.field final l:F

.field final r:F

.field final res:Ljava/lang/String;

.field private spec:[I

.field final t:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 95
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lru/stalker/anomaly/ShopHome$Frame;->FP:Landroid/graphics/Paint;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;FFFF)V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Frame;->res:Ljava/lang/String;

    .line 79
    iput p2, p0, Lru/stalker/anomaly/ShopHome$Frame;->l:F

    .line 80
    iput p3, p0, Lru/stalker/anomaly/ShopHome$Frame;->t:F

    .line 81
    iput p4, p0, Lru/stalker/anomaly/ShopHome$Frame;->r:F

    .line 82
    iput p5, p0, Lru/stalker/anomaly/ShopHome$Frame;->b:F

    return-void
.end method

.method private load(Landroid/content/Context;)Z
    .locals 5

    .line 86
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Frame;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 87
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Frame;->res:Ljava/lang/String;

    invoke-static {p1, v0}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Frame;->bitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 89
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Frame;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 90
    iget v2, p0, Lru/stalker/anomaly/ShopHome$Frame;->l:F

    int-to-float p1, p1

    mul-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, p0, Lru/stalker/anomaly/ShopHome$Frame;->t:F

    int-to-float v1, v1

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, p0, Lru/stalker/anomaly/ShopHome$Frame;->r:F

    mul-float/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget v4, p0, Lru/stalker/anomaly/ShopHome$Frame;->b:F

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v1

    filled-new-array {v0, v2, v3, p1, v1}, [I

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Frame;->spec:[I

    :cond_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V
    .locals 6

    .line 107
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome$Frame;->load(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 108
    :cond_0
    sget-object v5, Lru/stalker/anomaly/ShopHome$Frame;->FP:Landroid/graphics/Paint;

    invoke-virtual {v5, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 109
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome$Frame;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome$Frame;->spec:[I

    const/4 p1, 0x2

    aget p1, v2, p1

    const/4 p5, 0x1

    invoke-static {p5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float v4, p4, p1

    move-object v0, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/SocialArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V

    return-void
.end method

.method draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V
    .locals 6

    const/16 v5, 0xff

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 103
    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$Frame;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/RectF;FI)V

    return-void
.end method

.method inset(Landroid/content/Context;FI)F
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome$Frame;->load(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 115
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome$Frame;->spec:[I

    aget p3, p1, p3

    int-to-float p3, p3

    mul-float/2addr p3, p2

    const/4 p2, 0x2

    aget p1, p1, p2

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p3, p1

    return p3
.end method
