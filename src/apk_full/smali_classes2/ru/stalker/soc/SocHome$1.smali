.class Lru/stalker/soc/SocHome$1;
.super Landroid/widget/LinearLayout;
.source "SocHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/SocHome;->neonBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 961
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 962
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    .line 963
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocHome$1;->r:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 964
    invoke-virtual {p0, p1}, Lru/stalker/soc/SocHome$1;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 967
    invoke-virtual {p0}, Lru/stalker/soc/SocHome$1;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v0

    .line 968
    iget-object v1, p0, Lru/stalker/soc/SocHome$1;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/soc/SocHome$1;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lru/stalker/soc/SocHome$1;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 969
    iget-object v1, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    const v2, -0xdf8f5f2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 970
    iget-object v1, p0, Lru/stalker/soc/SocHome$1;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v0

    iget-object v3, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 971
    iget-object v1, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x5

    :goto_0
    const/4 v3, 0x1

    if-lt v1, v3, :cond_0

    .line 973
    iget-object v3, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    int-to-float v4, v1

    mul-float/2addr v4, v0

    const v5, 0x3fb33333    # 1.4f

    mul-float/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 974
    iget-object v3, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    rsub-int/lit8 v4, v1, 0x6

    mul-int/lit8 v4, v4, 0x8

    add-int/lit8 v4, v4, 0xa

    shl-int/lit8 v4, v4, 0x18

    const v5, 0xb6e03a

    or-int/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 975
    iget-object v3, p0, Lru/stalker/soc/SocHome$1;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 977
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    const v3, 0x3f99999a    # 1.2f

    mul-float/2addr v0, v3

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 978
    iget-object v0, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    const v1, -0x491fc6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 979
    iget-object v0, p0, Lru/stalker/soc/SocHome$1;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 980
    iget-object v0, p0, Lru/stalker/soc/SocHome$1;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 981
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method
