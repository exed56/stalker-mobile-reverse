.class final Lru/stalker/anomaly/HubViews$TabBar;
.super Landroid/view/View;
.source "HubViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/HubViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TabBar"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/HubViews$TabBar$Listener;
    }
.end annotation


# static fields
.field private static final ICONS:[I


# instance fields
.field final badges:[I

.field private final icons:[Landroid/graphics/Bitmap;

.field private final ir:Landroid/graphics/RectF;

.field listener:Lru/stalker/anomaly/HubViews$TabBar$Listener;

.field private final off:Landroid/graphics/PorterDuffColorFilter;

.field private final on:Landroid/graphics/PorterDuffColorFilter;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field sel:I

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    .line 119
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/anomaly/HubViews$TabBar;->ICONS:[I

    return-void

    :array_0
    .array-data 4
        0x7f0102d1
        0x7f0102c9
        0x7f0102cf
        0x7f0102cb
        0x7f0102c6
        0x7f0102cc
        0x7f0102c7
        0x7f0102ce
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 132
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 121
    sget-object v0, Lru/stalker/anomaly/SocialViews$TopBar;->TABS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->badges:[I

    .line 124
    sget-object v0, Lru/stalker/anomaly/HubViews$TabBar;->ICONS:[I

    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->icons:[Landroid/graphics/Bitmap;

    .line 125
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    .line 126
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    .line 127
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->ir:Landroid/graphics/RectF;

    .line 128
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0x54981

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->on:Landroid/graphics/PorterDuffColorFilter;

    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0x575e70

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->off:Landroid/graphics/PorterDuffColorFilter;

    const/4 v0, 0x0

    .line 133
    :goto_0
    sget-object v2, Lru/stalker/anomaly/HubViews$TabBar;->ICONS:[I

    array-length v3, v2

    if-ge v0, v3, :cond_0

    iget-object v3, p0, Lru/stalker/anomaly/HubViews$TabBar;->icons:[Landroid/graphics/Bitmap;

    aget v2, v2, v0

    invoke-static {p1, v2}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    aput-object v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 134
    :cond_0
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/HubViews$TabBar;->setClickable(Z)V

    return-void
.end method

.method private px(F)F
    .locals 1

    .line 137
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$TabBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/HubViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 26

    move-object/from16 v0, p0

    .line 153
    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$TabBar;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$TabBar;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/high16 v13, 0x40400000    # 3.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v14

    .line 154
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    move v9, v5

    new-instance v5, Landroid/graphics/LinearGradient;

    const v11, -0xf9f9fb

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const v10, -0xf2f2f4

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 155
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v5, v9

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 156
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 157
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const v2, 0x33e8893c

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v10, 0x3f800000    # 1.0f

    .line 158
    invoke-direct {v0, v10}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    sub-float/2addr v4, v14

    .line 159
    sget-object v2, Lru/stalker/anomaly/HubViews$TabBar;->ICONS:[I

    array-length v2, v2

    int-to-float v2, v2

    div-float v11, v4, v2

    .line 160
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 161
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 162
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    const v3, 0x3dcccccd    # 0.1f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 163
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v15, 0x0

    .line 164
    :goto_0
    sget-object v2, Lru/stalker/anomaly/HubViews$TabBar;->ICONS:[I

    array-length v2, v2

    if-ge v15, v2, :cond_7

    .line 165
    iget v2, v0, Lru/stalker/anomaly/HubViews$TabBar;->sel:I

    if-ne v15, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    int-to-float v3, v15

    mul-float/2addr v3, v11

    add-float/2addr v3, v14

    add-float v4, v3, v11

    sub-float/2addr v4, v14

    add-float v5, v3, v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 167
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    move/from16 v16, v6

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v12

    invoke-direct {v0, v13}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v17

    sub-float v13, v9, v17

    invoke-virtual {v7, v3, v12, v4, v13}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v3, 0x40a00000    # 5.0f

    if-eqz v2, :cond_1

    .line 169
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/LinearGradient;

    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v12, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    const v24, 0x10e8893c

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v21, 0x0

    const v23, 0x40e8893c

    move/from16 v20, v7

    move/from16 v22, v12

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v7, v18

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 170
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v12, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 171
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 172
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 173
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const v7, 0x3f99999a    # 1.2f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 174
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const v7, -0x1776c4

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 175
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/BlurMaskFilter;

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v6

    sget-object v12, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v7, v6, v12}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 176
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v6

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    iget-object v12, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v7, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 177
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 178
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v6

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    iget-object v12, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v7, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 179
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_2

    .line 181
    :cond_1
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    new-instance v18, Landroid/graphics/LinearGradient;

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    const v24, -0xf0f0f2

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v19, 0x0

    const/16 v21, 0x0

    const v23, -0xe8e8eb

    move/from16 v20, v6

    move/from16 v22, v7

    invoke-direct/range {v18 .. v25}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v6, v18

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 182
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v6

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    iget-object v12, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v7, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 183
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 184
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v10}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v6

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 186
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const v6, 0x1fffffff

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 187
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v6

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    iget-object v12, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v7, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 188
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_2
    const/high16 v4, 0x41b00000    # 22.0f

    .line 190
    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    const/high16 v7, 0x41700000    # 15.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    add-float/2addr v6, v7

    .line 191
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->ir:Landroid/graphics/RectF;

    div-float v12, v4, v16

    sub-float v13, v5, v12

    sub-float v10, v6, v12

    add-float v8, v5, v12

    add-float/2addr v12, v6

    invoke-virtual {v7, v13, v10, v8, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 192
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->icons:[Landroid/graphics/Bitmap;

    aget-object v7, v7, v15

    if-eqz v7, :cond_4

    .line 193
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 194
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_2

    iget-object v8, v0, Lru/stalker/anomaly/HubViews$TabBar;->on:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_3

    :cond_2
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$TabBar;->off:Landroid/graphics/PorterDuffColorFilter;

    :goto_3
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    if-eqz v2, :cond_3

    .line 196
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/BlurMaskFilter;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v3

    sget-object v10, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v8, v3, v10}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 197
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$TabBar;->icons:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v15

    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->ir:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v7, v8}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 198
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    goto :goto_4

    :cond_3
    const/4 v8, 0x0

    .line 200
    :goto_4
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$TabBar;->icons:[Landroid/graphics/Bitmap;

    aget-object v3, v3, v15

    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->ir:Landroid/graphics/RectF;

    iget-object v10, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v7, v10}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 201
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_5

    :cond_4
    const/4 v8, 0x0

    .line 203
    :goto_5
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    if-eqz v2, :cond_5

    const v2, -0x54981

    goto :goto_6

    :cond_5
    const v2, -0x63697c

    :goto_6
    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 204
    sget-object v2, Lru/stalker/anomaly/SocialViews$TopBar;->TABS:[Ljava/lang/String;

    aget-object v2, v2, v15

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lru/stalker/anomaly/HubViews;->-$$Nest$sfgetRU()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$TabBar;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result v7

    sub-float/2addr v3, v7

    iget-object v7, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v5, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 205
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$TabBar;->badges:[I

    aget v2, v2, v15

    if-lez v2, :cond_6

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    add-float/2addr v5, v3

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v4, v3

    sub-float v3, v6, v4

    move v4, v2

    move v2, v5

    iget-object v5, v0, Lru/stalker/anomaly/HubViews$TabBar;->p:Landroid/graphics/Paint;

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$TabBar;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/SocialViews;->drawBadge(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;Landroid/text/TextPaint;Landroid/content/Context;)V

    :cond_6
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p1

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v13, 0x40400000    # 3.0f

    goto/16 :goto_0

    .line 207
    :cond_7
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 208
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$TabBar;->tp:Landroid/text/TextPaint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 140
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 p2, 0x42480000    # 50.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/HubViews$TabBar;->px(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/HubViews$TabBar;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 144
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/HubViews$TabBar;->listener:Lru/stalker/anomaly/HubViews$TabBar$Listener;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$TabBar;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sget-object v3, Lru/stalker/anomaly/HubViews$TabBar;->ICONS:[I

    array-length v4, v3

    int-to-float v4, v4

    div-float/2addr v2, v4

    div-float/2addr v0, v2

    float-to-int v0, v0

    if-ltz v0, :cond_0

    .line 146
    array-length v2, v3

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/HubViews$TabBar;->listener:Lru/stalker/anomaly/HubViews$TabBar$Listener;

    invoke-interface {v2, v0}, Lru/stalker/anomaly/HubViews$TabBar$Listener;->onTab(I)V

    .line 148
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v1
.end method
