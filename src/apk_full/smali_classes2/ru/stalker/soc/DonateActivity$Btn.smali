.class final Lru/stalker/soc/DonateActivity$Btn;
.super Landroid/view/View;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/DonateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Btn"
.end annotation


# instance fields
.field private bmp:Landroid/graphics/Bitmap;

.field private down:Z

.field private final k:F

.field private final p:Landroid/graphics/Paint;

.field private primary:Z

.field private final sp:F

.field sub:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;F)V
    .locals 1

    .line 705
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 700
    sget p1, Lru/stalker/soc/DonateActivity;->K:F

    iput p1, p0, Lru/stalker/soc/DonateActivity$Btn;->k:F

    .line 702
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    .line 706
    iput-object p3, p0, Lru/stalker/soc/DonateActivity$Btn;->title:Ljava/lang/String;

    .line 707
    iput p4, p0, Lru/stalker/soc/DonateActivity$Btn;->sp:F

    .line 708
    invoke-virtual {p0, p2}, Lru/stalker/soc/DonateActivity$Btn;->setImage(I)V

    const/4 p1, 0x1

    .line 709
    invoke-virtual {p0, p1}, Lru/stalker/soc/DonateActivity$Btn;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 727
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 728
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 729
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, v3

    .line 730
    iget-object v4, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/RectF;

    sub-float v3, v0, v2

    sub-float v6, v1, v2

    invoke-direct {v5, v2, v2, v3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v6, v1, v2

    iget-boolean v7, p0, Lru/stalker/soc/DonateActivity$Btn;->primary:Z

    iget-boolean v2, p0, Lru/stalker/soc/DonateActivity$Btn;->down:Z

    const/4 v12, 0x0

    if-eqz v2, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    move v9, v2

    goto :goto_0

    :cond_0
    move v9, v12

    :goto_0
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v11, v2, Landroid/util/DisplayMetrics;->density:F

    const/4 v8, 0x1

    const-string v10, "soc"

    move-object v3, p1

    invoke-static/range {v3 .. v11}, Lru/stalker/hub/Skin;->drawPlate(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZFLjava/lang/String;F)V

    .line 731
    iget p1, p0, Lru/stalker/soc/DonateActivity$Btn;->sp:F

    iget v2, p0, Lru/stalker/soc/DonateActivity$Btn;->k:F

    mul-float/2addr p1, v2

    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v4, 0x1

    invoke-static {v4, p1, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    .line 732
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 733
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 734
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const v5, 0x3d75c28f    # 0.06f

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 735
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 736
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->title:Ljava/lang/String;

    if-nez v2, :cond_1

    const-string v2, ""

    .line 737
    :cond_1
    iget-object v5, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const v6, 0x3f51eb85    # 0.82f

    mul-float/2addr v6, v0

    invoke-static {v5, v2, v6}, Lru/stalker/soc/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 738
    iget-object v5, p0, Lru/stalker/soc/DonateActivity$Btn;->sub:Ljava/lang/String;

    const/high16 v6, 0x40000000    # 2.0f

    if-nez v5, :cond_2

    div-float v5, v1, v6

    goto :goto_1

    :cond_2
    const v5, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v1

    .line 739
    :goto_1
    iget-object v7, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const v8, 0x3e99999a    # 0.3f

    mul-float/2addr v8, p1

    const v9, 0x3da3d70a    # 0.08f

    mul-float/2addr v9, p1

    const/high16 v10, -0x1a000000

    invoke-virtual {v7, v8, v12, v9, v10}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 740
    iget-object v7, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    iget-boolean v8, p0, Lru/stalker/soc/DonateActivity$Btn;->primary:Z

    if-eqz v8, :cond_3

    const-string v8, "soc"

    invoke-static {v8, v4, v4}, Lru/stalker/hub/Skin;->buttonText(Ljava/lang/String;ZZ)I

    move-result v4

    goto :goto_2

    :cond_3
    const v4, -0x121c3a

    :goto_2
    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    div-float v4, v0, v6

    .line 741
    iget-object v7, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->descent()F

    move-result v7

    iget-object v8, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->ascent()F

    move-result v8

    add-float/2addr v7, v8

    div-float/2addr v7, v6

    sub-float/2addr v5, v7

    iget-object v6, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 742
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->sub:Ljava/lang/String;

    if-eqz v2, :cond_4

    .line 743
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const v5, 0x3eb851ec    # 0.36f

    mul-float/2addr p1, v5

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 744
    iget-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const v2, 0x3e23d70a    # 0.16f

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 745
    iget-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    const v2, -0x163676

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 746
    iget-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/soc/DonateActivity$Btn;->sub:Ljava/lang/String;

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v5

    invoke-static {p1, v2, v0}, Lru/stalker/soc/MpLobby;->shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V

    .line 747
    iget-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->sub:Ljava/lang/String;

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v0

    iget-object v0, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, p1, v4, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 749
    :cond_4
    iget-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 750
    iget-object p1, p0, Lru/stalker/soc/DonateActivity$Btn;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v12}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 719
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 720
    iput-boolean v1, p0, Lru/stalker/soc/DonateActivity$Btn;->down:Z

    goto :goto_0

    :cond_0
    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    .line 721
    iput-boolean v0, p0, Lru/stalker/soc/DonateActivity$Btn;->down:Z

    .line 722
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->invalidate()V

    .line 723
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method setImage(I)V
    .locals 1

    .line 713
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/soc/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/DonateActivity$Btn;->bmp:Landroid/graphics/Bitmap;

    const v0, 0x7f010fc0

    if-eq p1, v0, :cond_1

    const v0, 0x7f010fca

    if-eq p1, v0, :cond_1

    const v0, 0x7f010fbd

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 714
    :goto_1
    iput-boolean p1, p0, Lru/stalker/soc/DonateActivity$Btn;->primary:Z

    .line 715
    invoke-virtual {p0}, Lru/stalker/soc/DonateActivity$Btn;->invalidate()V

    return-void
.end method
