.class final Lru/stalker/anomaly/Legends$FaceView;
.super Landroid/view/View;
.source "Legends.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Legends;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FaceView"
.end annotation


# static fields
.field static final ALIVE:I = 0x0

.field static final DEAD:I = 0x1

.field static final IDLE:I = 0x2


# instance fields
.field private final faces:Lru/stalker/anomaly/Legends$Faces;

.field private final grey:Landroid/graphics/ColorMatrixColorFilter;

.field final kind:Ljava/lang/String;

.field private final p:Landroid/graphics/Paint;

.field final state:I

.field final victims:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;II)V
    .locals 2

    .line 198
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 191
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    .line 199
    new-instance v0, Lru/stalker/anomaly/Legends$Faces;

    invoke-direct {v0, p1}, Lru/stalker/anomaly/Legends$Faces;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/Legends$FaceView;->faces:Lru/stalker/anomaly/Legends$Faces;

    .line 200
    invoke-static {p2}, Lru/stalker/anomaly/Legends;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/Legends$FaceView;->kind:Ljava/lang/String;

    .line 201
    iput p3, p0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    .line 202
    iput p4, p0, Lru/stalker/anomaly/Legends$FaceView;->victims:I

    .line 203
    new-instance p1, Landroid/graphics/ColorMatrix;

    invoke-direct {p1}, Landroid/graphics/ColorMatrix;-><init>()V

    const p2, 0x3dcccccd    # 0.1f

    .line 204
    invoke-virtual {p1, p2}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 205
    new-instance p2, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {p2, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object p2, p0, Lru/stalker/anomaly/Legends$FaceView;->grey:Landroid/graphics/ColorMatrixColorFilter;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 209
    invoke-virtual {v0}, Lru/stalker/anomaly/Legends$FaceView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/Legends$FaceView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3ec28f5c    # 0.38f

    mul-float v7, v4, v5

    const/high16 v4, 0x40000000    # 2.0f

    div-float v5, v2, v4

    div-float v6, v3, v4

    .line 210
    invoke-virtual {v0}, Lru/stalker/anomaly/Legends$FaceView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v15, v2, Landroid/util/DisplayMetrics;->density:F

    .line 211
    iget v2, v0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    const/high16 v16, 0x3f000000    # 0.5f

    if-nez v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v8, 0x3f747ae147ae147bL    # 0.005

    mul-double/2addr v2, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    const v3, 0x3f0ccccd    # 0.55f

    add-float/2addr v2, v3

    move/from16 v17, v2

    goto :goto_0

    :cond_0
    move/from16 v17, v16

    .line 212
    :goto_0
    iget v2, v0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    const/16 v4, -0x5296

    :goto_1
    move/from16 v18, v4

    goto :goto_2

    :cond_1
    if-nez v2, :cond_2

    const v4, -0xa5bc

    goto :goto_1

    :cond_2
    const v4, -0x4c5772

    goto :goto_1

    :goto_2
    const/4 v4, 0x0

    const v19, 0xffffff

    if-nez v2, :cond_3

    .line 214
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 215
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    const v9, 0x3fa66666    # 1.3f

    mul-float v11, v7, v9

    const/high16 v9, 0x43200000    # 160.0f

    mul-float v9, v9, v17

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    shl-int/lit8 v9, v9, 0x18

    iget-object v10, v0, Lru/stalker/anomaly/Legends$FaceView;->kind:Ljava/lang/String;

    invoke-static {v10}, Lru/stalker/anomaly/Legends;->color(Ljava/lang/String;)I

    move-result v10

    and-int v10, v10, v19

    or-int v12, v9, v10

    const/4 v13, 0x0

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v9, v5

    move v10, v6

    invoke-direct/range {v8 .. v14}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 216
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v11, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 217
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 219
    :cond_3
    iget-object v1, v0, Lru/stalker/anomaly/Legends$FaceView;->faces:Lru/stalker/anomaly/Legends$Faces;

    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    move-object v8, v4

    iget-object v4, v0, Lru/stalker/anomaly/Legends$FaceView;->kind:Ljava/lang/String;

    iget v9, v0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    if-ne v9, v3, :cond_4

    const/16 v10, 0xc8

    goto :goto_3

    :cond_4
    const/16 v10, 0xff

    :goto_3
    if-ne v9, v3, :cond_5

    iget-object v8, v0, Lru/stalker/anomaly/Legends$FaceView;->grey:Landroid/graphics/ColorMatrixColorFilter;

    :cond_5
    move-object v9, v8

    move v8, v10

    move v10, v3

    move-object v3, v2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v9}, Lru/stalker/anomaly/Legends$Faces;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;FFFILandroid/graphics/ColorFilter;)V

    move-object v1, v2

    move v9, v5

    move v8, v6

    .line 220
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 221
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const v3, 0x3d8f5c29    # 0.07f

    mul-float/2addr v3, v7

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 222
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    if-nez v3, :cond_6

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float v17, v17, v3

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    and-int v5, v18, v19

    or-int v18, v3, v5

    :cond_6
    move/from16 v3, v18

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 223
    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v8, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 224
    iget v2, v0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    if-ne v2, v10, :cond_7

    mul-float v2, v7, v16

    .line 226
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 227
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const v4, -0x33005296

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v5, v9, v2

    sub-float v3, v8, v2

    add-float v4, v9, v2

    add-float v6, v8, v2

    move v2, v5

    move v5, v6

    .line 228
    iget-object v6, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 229
    iget-object v6, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    move v1, v5

    move v5, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 231
    :cond_7
    iget v2, v0, Lru/stalker/anomaly/Legends$FaceView;->victims:I

    if-lez v2, :cond_9

    const/high16 v2, 0x40e00000    # 7.0f

    mul-float/2addr v2, v15

    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v7

    .line 232
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v7

    add-float v5, v9, v3

    const v3, 0x3f3d70a4    # 0.74f

    mul-float/2addr v7, v3

    sub-float v6, v8, v7

    .line 233
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 234
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const v4, -0x47dce4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 235
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 236
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 237
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v15}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 238
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const v4, -0xedf7f8

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 240
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 241
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const/16 v4, -0xd20

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 242
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 243
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 244
    iget-object v3, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    const v4, 0x3f933333    # 1.15f

    mul-float/2addr v4, v2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 245
    iget v3, v0, Lru/stalker/anomaly/Legends$FaceView;->victims:I

    const/16 v4, 0x63

    if-le v3, v4, :cond_8

    const-string v3, "99+"

    goto :goto_4

    :cond_8
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_4
    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v4

    add-float/2addr v6, v2

    iget-object v2, v0, Lru/stalker/anomaly/Legends$FaceView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 247
    :cond_9
    iget v1, v0, Lru/stalker/anomaly/Legends$FaceView;->state:I

    if-nez v1, :cond_a

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/Legends$FaceView;->postInvalidateDelayed(J)V

    :cond_a
    return-void
.end method
