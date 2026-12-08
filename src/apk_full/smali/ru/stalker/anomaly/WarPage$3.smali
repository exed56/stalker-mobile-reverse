.class Lru/stalker/anomaly/WarPage$3;
.super Landroid/view/View;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->medal(ILjava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final pa:Landroid/graphics/Path;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field private final tp:Landroid/graphics/Paint;

.field final synthetic val$color:I

.field final synthetic val$num:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;Landroid/content/Context;ILjava/lang/String;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$3;->this$0:Lru/stalker/anomaly/WarPage;

    iput p3, p0, Lru/stalker/anomaly/WarPage$3;->val$color:I

    iput-object p4, p0, Lru/stalker/anomaly/WarPage$3;->val$num:Ljava/lang/String;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 270
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$3;->tp:Landroid/graphics/Paint;

    .line 271
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 274
    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$3;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$3;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v4, v0, v2

    div-float v5, v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v2

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 275
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RadialGradient;

    const v2, 0x3fb33333    # 1.4f

    mul-float v6, v0, v2

    iget v2, p0, Lru/stalker/anomaly/WarPage$3;->val$color:I

    const v7, 0xffffff

    and-int/2addr v2, v7

    const/high16 v7, 0x66000000

    or-int/2addr v7, v2

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 276
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 277
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 278
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x6

    if-ge v1, v3, :cond_1

    const-wide v6, 0x3ff0c152382d7365L    # 1.0471975511965976

    int-to-double v8, v1

    mul-double/2addr v8, v6

    const-wide v6, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v8, v6

    .line 281
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v3, v6

    mul-float/2addr v3, v0

    add-float/2addr v3, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v0

    add-float/2addr v6, v5

    if-nez v1, :cond_0

    .line 282
    iget-object v7, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    invoke-virtual {v7, v3, v6}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 283
    :cond_0
    iget-object v7, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    invoke-virtual {v7, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 285
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 286
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 287
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    sub-float v8, v5, v0

    add-float v10, v5, v0

    iget v11, p0, Lru/stalker/anomaly/WarPage$3;->val$color:I

    invoke-static {v11}, Lru/stalker/anomaly/WarPage;->darker(I)I

    move-result v3

    invoke-static {v3}, Lru/stalker/anomaly/WarPage;->darker(I)I

    move-result v12

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 288
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 289
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 290
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 291
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$3;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v2, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 292
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    const v2, -0x33000001    # -1.3421772E8f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 293
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->pa:Landroid/graphics/Path;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 294
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 295
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->tp:Landroid/graphics/Paint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 296
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->tp:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 297
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->tp:Landroid/graphics/Paint;

    const v2, -0xf5f2f0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 298
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->tp:Landroid/graphics/Paint;

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 299
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$3;->val$num:Ljava/lang/String;

    const v2, 0x3e6147ae    # 0.22f

    mul-float/2addr v0, v2

    add-float/2addr v5, v0

    iget-object v0, p0, Lru/stalker/anomaly/WarPage$3;->tp:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v5, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
