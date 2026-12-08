.class final Lru/stalker/anomaly/ShopPage$CheckDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CheckDrawable"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 3646
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 3647
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/ShopPage-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ShopPage$CheckDrawable;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 3649
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopPage$CheckDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 3650
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    .line 3651
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3652
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    const v4, -0x9040b6

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 3653
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3654
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3655
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v4, v1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3656
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 3657
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 3658
    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    const v4, -0xefdff6

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 3659
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v1

    sub-float v4, v2, v4

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, v1

    add-float/2addr v5, v0

    .line 3660
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3df5c28f    # 0.12f

    mul-float/2addr v4, v1

    sub-float v4, v2, v4

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v1

    add-float/2addr v5, v0

    .line 3661
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v1

    add-float/2addr v2, v4

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    .line 3662
    invoke-virtual {v3, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3663
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$CheckDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
