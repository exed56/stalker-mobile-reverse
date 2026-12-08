.class final Lru/stalker/hub/Skin$Plate;
.super Landroid/graphics/drawable/Drawable;
.source "Skin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/Skin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plate"
.end annotation


# instance fields
.field private final d:F

.field private enabled:Z

.field private final game:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field private pressed:Z

.field private final primary:Z

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Ljava/lang/String;ZF)V
    .locals 2

    .line 128
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 124
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/hub/Skin$Plate;->p:Landroid/graphics/Paint;

    .line 125
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/Skin$Plate;->r:Landroid/graphics/RectF;

    .line 126
    iput-boolean v1, p0, Lru/stalker/hub/Skin$Plate;->enabled:Z

    .line 129
    iput-object p1, p0, Lru/stalker/hub/Skin$Plate;->game:Ljava/lang/String;

    .line 130
    iput-boolean p2, p0, Lru/stalker/hub/Skin$Plate;->primary:Z

    .line 131
    iput p3, p0, Lru/stalker/hub/Skin$Plate;->d:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 135
    invoke-virtual {v0}, Lru/stalker/hub/Skin$Plate;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 136
    iget-boolean v2, v0, Lru/stalker/hub/Skin$Plate;->primary:Z

    if-eqz v2, :cond_0

    const/high16 v2, 0x40a00000    # 5.0f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x40000000    # 2.0f

    :goto_0
    iget v3, v0, Lru/stalker/hub/Skin$Plate;->d:F

    mul-float/2addr v3, v2

    .line 137
    iget-object v2, v0, Lru/stalker/hub/Skin$Plate;->r:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v4, v3

    iget v5, v1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v3

    iget v6, v1, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    sub-float/2addr v6, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    sub-float/2addr v1, v3

    invoke-virtual {v2, v4, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 138
    iget-object v8, v0, Lru/stalker/hub/Skin$Plate;->p:Landroid/graphics/Paint;

    iget-object v9, v0, Lru/stalker/hub/Skin$Plate;->r:Landroid/graphics/RectF;

    iget v15, v0, Lru/stalker/hub/Skin$Plate;->d:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v10, v15, v1

    iget-boolean v11, v0, Lru/stalker/hub/Skin$Plate;->primary:Z

    iget-boolean v12, v0, Lru/stalker/hub/Skin$Plate;->enabled:Z

    iget-boolean v1, v0, Lru/stalker/hub/Skin$Plate;->pressed:Z

    if-eqz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    move v13, v1

    iget-object v14, v0, Lru/stalker/hub/Skin$Plate;->game:Ljava/lang/String;

    move-object/from16 v7, p1

    invoke-static/range {v7 .. v15}, Lru/stalker/hub/Skin;->drawPlate(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZFLjava/lang/String;F)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
    .locals 2

    .line 157
    iget-boolean v0, p0, Lru/stalker/hub/Skin$Plate;->primary:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    int-to-float v0, v0

    iget v1, p0, Lru/stalker/hub/Skin$Plate;->d:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 158
    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/graphics/Rect;->set(IIII)V

    const/4 p1, 0x0

    return p1
.end method

.method public isStateful()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 8

    .line 145
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v2, v0, :cond_2

    aget v6, p1, v2

    const v7, 0x10100a7

    if-ne v6, v7, :cond_0

    move v3, v5

    :cond_0
    const v7, 0x101009e

    if-ne v6, v7, :cond_1

    move v4, v5

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 149
    :cond_2
    iget-boolean p1, p0, Lru/stalker/hub/Skin$Plate;->pressed:Z

    if-ne v3, p1, :cond_3

    iget-boolean p1, p0, Lru/stalker/hub/Skin$Plate;->enabled:Z

    if-ne v4, p1, :cond_3

    return v1

    .line 150
    :cond_3
    iput-boolean v3, p0, Lru/stalker/hub/Skin$Plate;->pressed:Z

    .line 151
    iput-boolean v4, p0, Lru/stalker/hub/Skin$Plate;->enabled:Z

    .line 152
    invoke-virtual {p0}, Lru/stalker/hub/Skin$Plate;->invalidateSelf()V

    return v5
.end method

.method public setAlpha(I)V
    .locals 1

    .line 162
    iget-object v0, p0, Lru/stalker/hub/Skin$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 163
    iget-object v0, p0, Lru/stalker/hub/Skin$Plate;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
