.class Lru/stalker/anomaly/WarPage$1;
.super Landroid/graphics/drawable/Drawable;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/anomaly/WarPage;

.field final synthetic val$accent:I

.field final synthetic val$main:Z


# direct methods
.method constructor <init>(Lru/stalker/anomaly/WarPage;ZI)V
    .locals 0

    .line 173
    iput-object p1, p0, Lru/stalker/anomaly/WarPage$1;->this$0:Lru/stalker/anomaly/WarPage;

    iput-boolean p2, p0, Lru/stalker/anomaly/WarPage$1;->val$main:Z

    iput p3, p0, Lru/stalker/anomaly/WarPage$1;->val$accent:I

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 174
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    .line 175
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 178
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lru/stalker/anomaly/WarPage$1;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 179
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$1;->this$0:Lru/stalker/anomaly/WarPage;

    invoke-static {v3, v2}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 180
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$1;->this$0:Lru/stalker/anomaly/WarPage;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v0

    int-to-float v0, v0

    .line 181
    iget-boolean v1, p0, Lru/stalker/anomaly/WarPage$1;->val$main:Z

    if-eqz v1, :cond_0

    .line 182
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 183
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    iget v6, v3, Landroid/graphics/RectF;->bottom:F

    iget v7, p0, Lru/stalker/anomaly/WarPage$1;->val$accent:I

    invoke-static {v7}, Lru/stalker/anomaly/WarPage;->darker(I)I

    move-result v8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 184
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 185
    iget-object p1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    .line 187
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 188
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    const v2, -0x3ff5f2ef

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 189
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 190
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 191
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$1;->this$0:Lru/stalker/anomaly/WarPage;

    const v3, 0x3f99999a    # 1.2f

    invoke-static {v2, v3}, Lru/stalker/anomaly/WarPage;->-$$Nest$mpx(Lru/stalker/anomaly/WarPage;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 192
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    iget v2, p0, Lru/stalker/anomaly/WarPage$1;->val$accent:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 193
    iget-object v1, p0, Lru/stalker/anomaly/WarPage$1;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$1;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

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
