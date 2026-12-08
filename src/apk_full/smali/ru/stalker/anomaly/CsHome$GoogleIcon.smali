.class final Lru/stalker/anomaly/CsHome$GoogleIcon;
.super Landroid/graphics/drawable/Drawable;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GoogleIcon"
.end annotation


# instance fields
.field linked:Z

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 879
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 880
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    return-void
.end method

.method static drawG(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V
    .locals 8

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p3

    const/high16 v1, 0x40000000    # 2.0f

    div-float v6, v0, v1

    sub-float v1, p3, v6

    move v2, v1

    .line 886
    new-instance v1, Landroid/graphics/RectF;

    sub-float v3, p1, v2

    sub-float v4, p2, v2

    add-float v7, p1, v2

    add-float/2addr v2, p2

    invoke-direct {v1, v3, v4, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 887
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 888
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 889
    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v0, -0x15bccb

    .line 890
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42e80000    # 116.0f

    const/4 v4, 0x0

    const/high16 v2, 0x43480000    # 200.0f

    move-object v0, p0

    move-object v5, p4

    .line 891
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, -0x48bfb

    .line 892
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42540000    # 53.0f

    const/high16 v2, 0x43140000    # 148.0f

    move-object v0, p0

    .line 893
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, -0xcb57ad

    .line 894
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42d00000    # 104.0f

    const/high16 v2, 0x42340000    # 45.0f

    move-object v0, p0

    .line 895
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, -0xbd7a0c

    .line 896
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42400000    # 48.0f

    const/high16 v2, -0x40000000    # -2.0f

    move-object v0, p0

    .line 897
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 898
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3ca3d70a    # 0.02f

    mul-float/2addr v0, p3

    sub-float v1, p1, v0

    sub-float v2, p2, v6

    add-float v3, p1, p3

    const v0, 0x3f7ae148    # 0.98f

    mul-float/2addr v6, v0

    add-float v4, p2, v6

    move-object v0, p0

    .line 899
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 903
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$GoogleIcon;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 904
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    .line 905
    iget-object v4, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 906
    iget-object v4, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 907
    iget-object v4, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v4, 0x3f28f5c3    # 0.66f

    mul-float/2addr v4, v1

    .line 908
    iget-object v6, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-static {p1, v2, v3, v4, v6}, Lru/stalker/anomaly/CsHome$GoogleIcon;->drawG(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)V

    .line 909
    iget-boolean v2, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->linked:Z

    if-nez v2, :cond_0

    return-void

    :cond_0
    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, v2

    .line 910
    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float/2addr v0, v3

    .line 911
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    const v4, -0xf4eeea

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v3, 0x3f9c28f6    # 1.22f

    mul-float/2addr v3, v1

    .line 912
    iget-object v4, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 913
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    const v4, -0xcb57ad

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 914
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 915
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 916
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v4, v1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 917
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 918
    iget-object v3, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 919
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v1

    sub-float v4, v2, v4

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v5, v1

    add-float/2addr v5, v0

    .line 920
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v1

    sub-float v4, v2, v4

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, v1

    add-float/2addr v5, v0

    .line 921
    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v4, v1

    add-float/2addr v2, v4

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    .line 922
    invoke-virtual {v3, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 923
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 924
    iget-object p1, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 927
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 928
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$GoogleIcon;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
