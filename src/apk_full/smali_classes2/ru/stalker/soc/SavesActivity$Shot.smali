.class final Lru/stalker/soc/SavesActivity$Shot;
.super Landroid/view/View;
.source "SavesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/SavesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Shot"
.end annotation


# instance fields
.field private b:Landroid/graphics/Bitmap;

.field hint:Ljava/lang/String;

.field private it:Lru/stalker/soc/SavesActivity$Item;

.field private final k:F

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final src:Landroid/graphics/Rect;

.field final synthetic this$0:Lru/stalker/soc/SavesActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/SavesActivity;Landroid/content/Context;)V
    .locals 0

    .line 741
    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->this$0:Lru/stalker/soc/SavesActivity;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 734
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    .line 735
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    .line 736
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->src:Landroid/graphics/Rect;

    .line 737
    sget p1, Lru/stalker/soc/DonateActivity;->K:F

    iput p1, p0, Lru/stalker/soc/SavesActivity$Shot;->k:F

    .line 739
    const-string p1, ""

    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->hint:Ljava/lang/String;

    return-void
.end method

.method private imgTop()F
    .locals 3

    .line 755
    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getWidth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method private px(F)I
    .locals 1

    .line 743
    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p1

    iget v0, p0, Lru/stalker/soc/SavesActivity$Shot;->k:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method base()I
    .locals 2

    .line 746
    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v1, 0x432a0000    # 170.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 764
    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lru/stalker/soc/SavesActivity$Shot;->imgTop()F

    move-result v1

    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 765
    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {p0, v4}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v1, v6

    invoke-direct {p0, v4}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v0, v6

    invoke-direct {p0, v4}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    invoke-virtual {v3, v5, v1, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 766
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 769
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v0, v2

    const v2, 0x3fe38e39

    cmpl-float v3, v0, v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ltz v3, :cond_0

    .line 771
    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    iget-object v6, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v2

    div-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 772
    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->src:Landroid/graphics/Rect;

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    sub-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x2

    iget-object v5, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v6, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    add-int/2addr v6, v0

    div-int/lit8 v6, v6, 0x2

    invoke-virtual {v2, v4, v3, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 775
    :cond_0
    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    div-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 776
    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->src:Landroid/graphics/Rect;

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v3, v0

    div-int/lit8 v3, v3, 0x2

    iget-object v5, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    add-int/2addr v5, v0

    div-int/lit8 v5, v5, 0x2

    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {v2, v3, v4, v5, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 778
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->src:Landroid/graphics/Rect;

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 779
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const v6, 0x3f1eb852    # 0.62f

    mul-float/2addr v5, v6

    const/high16 v7, -0x50000000

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 780
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 781
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_2

    .line 783
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->bottom:F

    const v8, -0xf3f4f8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v7, -0xe3e6ee

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 784
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 785
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 786
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    const v1, 0x40c9a25a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 787
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 788
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    sget-object v1, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 789
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 790
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->it:Lru/stalker/soc/SavesActivity$Item;

    if-nez v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->hint:Ljava/lang/String;

    goto :goto_1

    :cond_2
    iget-object v0, v0, Lru/stalker/soc/SavesActivity$Item;->local:Lru/stalker/soc/CloudSaves$Local;

    if-nez v0, :cond_3

    const-string v0, "\u0421\u041d\u0418\u041c\u041e\u041a \u041f\u041e\u0414\u0413\u0420\u0423\u0416\u0410\u0415\u0422\u0421\u042f \u0418\u0417 \u041e\u0411\u041b\u0410\u041a\u0410"

    goto :goto_1

    :cond_3
    const-string v0, "\u0411\u0415\u0417 \u0421\u041d\u0418\u041c\u041a\u0410"

    .line 791
    :goto_1
    iget-object v1, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v2, v3

    invoke-static {v1, v0, v2}, Lru/stalker/soc/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 792
    iget-object v1, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 794
    :goto_2
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 795
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {p0, v1}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 796
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    const v1, -0x365da6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 797
    iget-object v0, p0, Lru/stalker/soc/SavesActivity$Shot;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 798
    iget-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->p:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 749
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 750
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    goto :goto_0

    :cond_0
    int-to-float p2, p1

    const/high16 v0, 0x41100000    # 9.0f

    mul-float/2addr p2, v0

    const/high16 v0, 0x41800000    # 16.0f

    div-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/high16 v0, 0x432a0000    # 170.0f

    invoke-direct {p0, v0}, Lru/stalker/soc/SavesActivity$Shot;->px(F)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 751
    :goto_0
    invoke-virtual {p0, p1, p2}, Lru/stalker/soc/SavesActivity$Shot;->setMeasuredDimension(II)V

    return-void
.end method

.method set(Landroid/graphics/Bitmap;Lru/stalker/soc/SavesActivity$Item;)V
    .locals 0

    .line 758
    iput-object p1, p0, Lru/stalker/soc/SavesActivity$Shot;->b:Landroid/graphics/Bitmap;

    .line 759
    iput-object p2, p0, Lru/stalker/soc/SavesActivity$Shot;->it:Lru/stalker/soc/SavesActivity$Item;

    .line 760
    invoke-virtual {p0}, Lru/stalker/soc/SavesActivity$Shot;->invalidate()V

    return-void
.end method
