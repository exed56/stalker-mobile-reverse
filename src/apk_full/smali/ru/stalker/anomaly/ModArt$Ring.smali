.class final Lru/stalker/anomaly/ModArt$Ring;
.super Landroid/view/View;
.source "ModArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ring"
.end annotation


# instance fields
.field private final arc:Landroid/graphics/Paint;

.field big:Ljava/lang/String;

.field color:I

.field private final glow:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field small:Ljava/lang/String;

.field private final t1:Landroid/graphics/Paint;

.field private final t2:Landroid/graphics/Paint;

.field private final track:Landroid/graphics/Paint;

.field value:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 8

    .line 138
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, -0x7034a6

    .line 131
    iput v0, p0, Lru/stalker/anomaly/ModArt$Ring;->color:I

    .line 132
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/ModArt$Ring;->big:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModArt$Ring;->small:Ljava/lang/String;

    .line 133
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ModArt$Ring;->track:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/ModArt$Ring;->arc:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/ModArt$Ring;->glow:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/ModArt$Ring;->t1:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/ModArt$Ring;->t2:Landroid/graphics/Paint;

    .line 135
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/ModArt$Ring;->r:Landroid/graphics/RectF;

    .line 139
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 140
    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v6, 0x40e00000    # 7.0f

    mul-float/2addr v6, p1

    .line 141
    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v7, -0xdde0d6

    .line 142
    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 144
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 145
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 146
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x41500000    # 13.0f

    mul-float/2addr v0, p1

    .line 147
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 148
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 149
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 150
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v0, -0x10170e

    .line 151
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr v0, p1

    .line 152
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 153
    sget-object v0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 154
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v0, -0x46503e

    .line 155
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x41080000    # 8.5f

    mul-float/2addr p1, v0

    .line 156
    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    const p1, 0x3da3d70a    # 0.08f

    .line 157
    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const/4 p1, 0x0

    .line 158
    invoke-virtual {p0, v1, p1}, Lru/stalker/anomaly/ModArt$Ring;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 162
    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Ring;->getWidth()I

    move-result v0

    int-to-float v6, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Ring;->getHeight()I

    move-result v0

    int-to-float v7, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Ring;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v1, v2

    .line 163
    iget-object v2, p0, Lru/stalker/anomaly/ModArt$Ring;->r:Landroid/graphics/RectF;

    sub-float v3, v6, v0

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v3, v8

    add-float/2addr v3, v1

    sub-float v4, v7, v0

    div-float/2addr v4, v8

    add-float/2addr v4, v1

    add-float v5, v6, v0

    div-float/2addr v5, v8

    sub-float/2addr v5, v1

    add-float/2addr v0, v7

    div-float/2addr v0, v8

    sub-float/2addr v0, v1

    invoke-virtual {v2, v3, v4, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 164
    iget-object v1, p0, Lru/stalker/anomaly/ModArt$Ring;->r:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, p0, Lru/stalker/anomaly/ModArt$Ring;->track:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 165
    iget-object v0, p0, Lru/stalker/anomaly/ModArt$Ring;->arc:Landroid/graphics/Paint;

    iget v1, p0, Lru/stalker/anomaly/ModArt$Ring;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    iget-object v0, p0, Lru/stalker/anomaly/ModArt$Ring;->glow:Landroid/graphics/Paint;

    iget v1, p0, Lru/stalker/anomaly/ModArt$Ring;->color:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 167
    iget-object v0, p0, Lru/stalker/anomaly/ModArt$Ring;->glow:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/BlurMaskFilter;

    invoke-virtual {p0}, Lru/stalker/anomaly/ModArt$Ring;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v2, v3

    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v1, v2, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 168
    iget v1, p0, Lru/stalker/anomaly/ModArt$Ring;->value:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3a83126f    # 0.001f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x43b40000    # 360.0f

    mul-float v3, v0, v1

    .line 169
    iget-object v1, p0, Lru/stalker/anomaly/ModArt$Ring;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/ModArt$Ring;->glow:Landroid/graphics/Paint;

    const/high16 v2, -0x3d4c0000    # -90.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 170
    iget-object v1, p0, Lru/stalker/anomaly/ModArt$Ring;->r:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/ModArt$Ring;->arc:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 171
    iget-object v1, p0, Lru/stalker/anomaly/ModArt$Ring;->big:Ljava/lang/String;

    div-float/2addr v6, v8

    div-float/2addr v7, v8

    iget-object v2, p0, Lru/stalker/anomaly/ModArt$Ring;->t1:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v3

    add-float/2addr v2, v7

    iget-object v4, p0, Lru/stalker/anomaly/ModArt$Ring;->t1:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v6, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 172
    iget-object v1, p0, Lru/stalker/anomaly/ModArt$Ring;->small:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/ModArt$Ring;->t1:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    mul-float/2addr v2, v3

    add-float/2addr v7, v2

    iget-object v2, p0, Lru/stalker/anomaly/ModArt$Ring;->t2:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v2, v3

    add-float/2addr v7, v2

    iget-object v2, p0, Lru/stalker/anomaly/ModArt$Ring;->t2:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v6, v7, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
