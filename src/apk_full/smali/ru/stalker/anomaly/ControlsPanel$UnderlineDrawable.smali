.class final Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ControlsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UnderlineDrawable"
.end annotation


# instance fields
.field private final fill:I

.field private final h:I

.field private final line:I

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(III)V
    .locals 2

    .line 732
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 730
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->p:Landroid/graphics/Paint;

    .line 732
    iput p1, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->fill:I

    iput p2, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->line:I

    iput p3, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->h:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 734
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 735
    iget v1, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->fill:I

    ushr-int/lit8 v2, v1, 0x18

    if-eqz v2, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 736
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->p:Landroid/graphics/Paint;

    iget v2, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->line:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 737
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->h:I

    sub-int/2addr v1, v2

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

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
