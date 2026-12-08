.class final Lru/stalker/anomaly/WarPage$Glass;
.super Landroid/graphics/drawable/Drawable;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/WarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Glass"
.end annotation


# instance fields
.field private final accent:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final solid:Z

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;I)V
    .locals 1

    const/4 v0, 0x0

    .line 135
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/anomaly/WarPage$Glass;-><init>(Lru/stalker/anomaly/WarPage;IZ)V

    return-void
.end method

.method constructor <init>(Lru/stalker/anomaly/WarPage;IZ)V
    .locals 1

    .line 137
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$Glass;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 129
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    .line 130
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$Glass;->r:Landroid/graphics/RectF;

    .line 137
    iput p2, p0, Lru/stalker/anomaly/WarPage$Glass;->accent:I

    iput-boolean p3, p0, Lru/stalker/anomaly/WarPage$Glass;->solid:Z

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 140
    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$Glass;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 141
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$Glass;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 142
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$Glass;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v1

    int-to-float v1, v1

    .line 143
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v4

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v4

    iget-boolean v4, p0, Lru/stalker/anomaly/WarPage$Glass;->solid:Z

    if-eqz v4, :cond_0

    const v6, -0xebe4dd

    goto :goto_0

    :cond_0
    const v6, -0xfebe4dd

    :goto_0
    move v8, v6

    if-eqz v4, :cond_1

    const v4, -0xf6f3f0

    goto :goto_1

    :cond_1
    const v4, -0xff6f3f0

    :goto_1
    move v9, v4

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 145
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 146
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 148
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$Glass;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 149
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    const v4, 0x30ffffff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$Glass;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {v4, v5}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v6, p0, Lru/stalker/anomaly/WarPage$Glass;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v6, v5}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 151
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->r:Landroid/graphics/RectF;

    iget-object v4, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 152
    iget v2, p0, Lru/stalker/anomaly/WarPage$Glass;->accent:I

    if-eqz v2, :cond_2

    .line 153
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 154
    iget-object v2, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    iget v6, v0, Landroid/graphics/Rect;->right:I

    int-to-float v7, v6

    iget v6, p0, Lru/stalker/anomaly/WarPage$Glass;->accent:I

    const/4 v8, 0x0

    filled-new-array {v8, v6, v8}, [I

    move-result-object v9

    const/4 v10, 0x0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 155
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float v5, v2, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v6, v2

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float v7, v2, v1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$Glass;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v8, v0

    iget-object v9, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 156
    iget-object p1, p0, Lru/stalker/anomaly/WarPage$Glass;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_2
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
