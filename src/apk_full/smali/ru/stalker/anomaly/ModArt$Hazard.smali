.class final Lru/stalker/anomaly/ModArt$Hazard;
.super Landroid/view/View;
.source "ModArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hazard"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 180
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 178
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/ModArt$Hazard;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 183
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Hazard;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Hazard;->getHeight()I

    move-result v1

    int-to-float v6, v1

    const v2, 0x3fcccccd    # 1.6f

    mul-float v8, v6, v2

    .line 185
    iget-object v2, p0, Lru/stalker/anomaly/ModArt$Hazard;->p:Landroid/graphics/Paint;

    const v3, -0xd5d9e0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v5, v0

    .line 186
    iget-object v7, p0, Lru/stalker/anomaly/ModArt$Hazard;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 187
    iget-object p1, p0, Lru/stalker/anomaly/ModArt$Hazard;->p:Landroid/graphics/Paint;

    const v0, -0x4f368fd9

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    neg-int p1, v1

    int-to-float p1, p1

    :goto_0
    cmpg-float v0, p1, v5

    if-gez v0, :cond_0

    .line 189
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 190
    invoke-virtual {v0, p1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v1, p1, v6

    const/4 v3, 0x0

    .line 191
    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v8, v4

    add-float/2addr v1, v4

    .line 192
    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v4, p1

    .line 193
    invoke-virtual {v0, v4, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 194
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 195
    iget-object v1, p0, Lru/stalker/anomaly/ModArt$Hazard;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    add-float/2addr p1, v8

    goto :goto_0

    :cond_0
    return-void
.end method
