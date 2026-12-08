.class final Lru/stalker/anomaly/MercPanel$WeaponTile;
.super Landroid/view/View;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WeaponTile"
.end annotation


# instance fields
.field final idx:I

.field private final kind:Landroid/text/TextPaint;

.field private final name:Landroid/text/TextPaint;

.field private final price:Landroid/text/TextPaint;

.field selT:F

.field final synthetic this$0:Lru/stalker/anomaly/MercPanel;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;I)V
    .locals 3

    .line 785
    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    .line 786
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 782
    new-instance p2, Landroid/text/TextPaint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p2, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->name:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->kind:Landroid/text/TextPaint;

    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    .line 787
    iput p3, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->idx:I

    .line 788
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/MercPanel$WeaponTile;->setClickable(Z)V

    .line 789
    sget-object p3, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p3, 0x41500000    # 13.0f

    .line 790
    invoke-static {p1, p3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTextSize(F)V

    const p3, -0x161d13

    .line 791
    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 792
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41280000    # 10.5f

    .line 793
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p2

    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x72655f

    .line 794
    invoke-virtual {v1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 795
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 p2, 0x41480000    # 12.5f

    .line 796
    invoke-static {p1, p2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    const p1, -0x1361a2

    .line 797
    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 798
    sget-object p1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, p1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private dots(Landroid/graphics/Canvas;IFFI)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 875
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v1

    if-ge v0, p2, :cond_0

    move v2, p5

    goto :goto_1

    :cond_0
    const v2, 0x30ffffff

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 876
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    mul-int/2addr v1, v0

    int-to-float v1, v1

    add-float/2addr v1, p3

    iget-object v2, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const v3, 0x40266666    # 2.6f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p1, v1, p4, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method synthetic lambda$setSel$0$ru-stalker-anomaly-MercPanel$WeaponTile(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 806
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$WeaponTile;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 816
    iget v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->idx:I

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetweapons(Lru/stalker/anomaly/MercPanel;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    return-void

    .line 817
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetweapons(Lru/stalker/anomaly/MercPanel;)Ljava/util/List;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->idx:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lru/stalker/anomaly/MercPanel$Weapon;

    .line 818
    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$WeaponTile;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$WeaponTile;->getHeight()I

    move-result v2

    int-to-float v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    .line 819
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v6, v8, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 820
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v4

    new-instance v9, Landroid/graphics/LinearGradient;

    const v10, -0xcce0f1

    iget v11, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    const v12, -0xe0e1e9

    invoke-static {v12, v10, v11}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v14

    const v15, -0xf0f1f6

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move v13, v5

    invoke-direct/range {v9 .. v16}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 821
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v9

    invoke-virtual {v1, v4, v2, v2, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 822
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 823
    iget-object v4, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgethost(Lru/stalker/anomaly/MercPanel;)Lru/stalker/anomaly/MercPanel$Host;

    move-result-object v4

    iget-object v10, v7, Lru/stalker/anomaly/MercPanel$Weapon;->section:Ljava/lang/String;

    invoke-interface {v4, v10}, Lru/stalker/anomaly/MercPanel$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v10

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, v8

    const/4 v12, 0x0

    if-eqz v10, :cond_2

    .line 825
    iget-object v14, v10, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    if-eqz v14, :cond_2

    .line 826
    iget-object v14, v10, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    iget-object v15, v10, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    int-to-float v15, v15

    move/from16 v16, v6

    .line 827
    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const v17, 0x3f333333    # 0.7f

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v6, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    sub-float v6, v4, v6

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v18, 0x40000000    # 2.0f

    const/high16 v13, 0x41f00000    # 30.0f

    invoke-static {v11, v13}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v5, v11

    div-float v13, v6, v14

    div-float v9, v11, v15

    .line 828
    invoke-static {v13, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    mul-float/2addr v14, v9

    mul-float/2addr v15, v9

    .line 829
    iget-object v9, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v9, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v6, v14

    div-float v6, v6, v18

    add-float/2addr v9, v6

    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v11, v15

    div-float v11, v11, v18

    add-float/2addr v11, v6

    .line 830
    iget v6, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    cmpl-float v6, v6, v16

    if-lez v6, :cond_1

    .line 831
    iget-object v6, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v6}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v6

    new-instance v19, Landroid/graphics/RadialGradient;

    div-float v13, v14, v18

    add-float v20, v9, v13

    div-float v13, v15, v18

    add-float v21, v11, v13

    invoke-static {v14, v15}, Ljava/lang/Math;->max(FF)F

    move-result v13

    mul-float v22, v13, v17

    const v13, 0x3e6147ae    # 0.22f

    iget v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    mul-float/2addr v3, v13

    const v13, -0x267fc9

    .line 832
    invoke-static {v13, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    filled-new-array {v3, v12}, [I

    move-result-object v23

    const/16 v24, 0x0

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v19

    .line 831
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 833
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v6

    move v3, v2

    const/4 v2, 0x0

    move v13, v3

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v6, v5

    .line 834
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_0

    :cond_1
    move v13, v2

    move v6, v5

    .line 836
    :goto_0
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const/high16 v3, 0x3e800000    # 0.25f

    iget v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    mul-float/2addr v5, v3

    const/high16 v3, 0x3f400000    # 0.75f

    add-float/2addr v5, v3

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 837
    iget-object v2, v10, Lru/stalker/anomaly/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    add-float/2addr v14, v9

    add-float/2addr v15, v11

    invoke-direct {v3, v9, v11, v14, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v5

    const/4 v9, 0x0

    invoke-virtual {v1, v2, v9, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 838
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_1

    :cond_2
    move v13, v2

    move v6, v5

    const v17, 0x3f333333    # 0.7f

    const/high16 v18, 0x40000000    # 2.0f

    .line 840
    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    move/from16 v3, v18

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v4, v2

    sub-float v2, v8, v4

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v3, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    .line 841
    iget-object v3, v7, Lru/stalker/anomaly/MercPanel$Weapon;->name:Ljava/lang/String;

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->kind:Landroid/text/TextPaint;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v5, v2, v10}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v5, v10}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->kind:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v4, v5, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 842
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mweaponName(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object v3

    .line 843
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v10, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->name:Landroid/text/TextPaint;

    const/4 v11, 0x1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v11, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v3, v12, v5, v10, v2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const/4 v3, 0x2

    .line 844
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2, v12}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    const v3, 0x3f666666    # 0.9f

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 845
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    .line 846
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 847
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v3, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 848
    invoke-virtual {v2, v1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 849
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 851
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v4, v6, v2

    .line 852
    iget v2, v7, Lru/stalker/anomaly/MercPanel$Weapon;->dmg:I

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    const v5, -0x1a9fb6

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/MercPanel$WeaponTile;->dots(Landroid/graphics/Canvas;IFFI)V

    .line 853
    iget v2, v7, Lru/stalker/anomaly/MercPanel$Weapon;->range:I

    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v1

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v5, 0x42400000    # 48.0f

    invoke-static {v3, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    add-int/2addr v1, v3

    int-to-float v3, v1

    const v5, -0x1066ae

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/MercPanel$WeaponTile;->dots(Landroid/graphics/Canvas;IFFI)V

    .line 854
    iget v2, v7, Lru/stalker/anomaly/MercPanel$Weapon;->price:I

    if-nez v2, :cond_3

    const-string v2, "\u0432\u0445\u043e\u0434\u0438\u0442"

    goto :goto_2

    :cond_3
    iget v2, v7, Lru/stalker/anomaly/MercPanel$Weapon;->price:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "+"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 855
    :goto_2
    iget v3, v7, Lru/stalker/anomaly/MercPanel$Weapon;->price:I

    const v4, -0x1361a2

    if-nez v3, :cond_4

    .line 856
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    const v5, -0x7936a6

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 857
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v8, v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v5, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v6, v5

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 858
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    goto :goto_3

    :cond_4
    const/high16 v7, 0x41000000    # 8.0f

    .line 860
    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v5, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    .line 861
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v11

    int-to-float v11, v11

    sub-float v11, v8, v11

    iget-object v12, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v12, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v12

    int-to-float v12, v12

    sub-float v12, v6, v12

    iget-object v14, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v11, v12, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 862
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    const/4 v11, -0x1

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 863
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v11, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v11, v9}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v9

    int-to-float v9, v9

    sub-float v9, v8, v9

    sub-float/2addr v9, v3

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v11, 0x40800000    # 4.0f

    invoke-static {v3, v11}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v9, v3

    sub-float/2addr v9, v5

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3, v7}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v6, v3

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->price:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->getTextSize()F

    move-result v7

    const v11, 0x3eb851ec    # 0.36f

    mul-float/2addr v7, v11

    sub-float/2addr v3, v7

    invoke-static {v1, v2, v9, v3, v5}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 865
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 866
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    iget v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    const/high16 v7, 0x3f800000    # 1.0f

    mul-float/2addr v5, v7

    add-float/2addr v5, v7

    invoke-static {v3, v5}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 867
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    cmpl-float v5, v3, v10

    if-lez v5, :cond_5

    const v5, 0x3e99999a    # 0.3f

    mul-float v3, v3, v17

    add-float/2addr v3, v5

    invoke-static {v4, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    goto :goto_4

    :cond_5
    const v3, -0xd2d4df

    :goto_4
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 868
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v3, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v5, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v5

    int-to-float v5, v5

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v8, v7

    iget-object v7, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v7, v4}, Lru/stalker/anomaly/MercPanel;->-$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v6, v4

    invoke-virtual {v2, v3, v5, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 869
    iget-object v2, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v2}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v3}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v2, v13, v13, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 870
    iget-object v1, v0, Lru/stalker/anomaly/MercPanel$WeaponTile;->this$0:Lru/stalker/anomaly/MercPanel;

    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->-$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;

    move-result-object v1

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public setPressed(Z)V
    .locals 4

    .line 811
    invoke-super {p0, p1}, Landroid/view/View;->setPressed(Z)V

    .line 812
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$WeaponTile;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f770a3d    # 0.965f

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    if-eqz p1, :cond_2

    const-wide/16 v1, 0x46

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0xa0

    :goto_2
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method setSel(Z)V
    .locals 3

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 803
    :goto_0
    iget v0, p0, Lru/stalker/anomaly/MercPanel$WeaponTile;->selT:F

    cmpl-float v1, v0, p1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x2

    .line 804
    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    .line 805
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 806
    new-instance v0, Lru/stalker/anomaly/MercPanel$WeaponTile$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/MercPanel$WeaponTile$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/MercPanel$WeaponTile;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 807
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
