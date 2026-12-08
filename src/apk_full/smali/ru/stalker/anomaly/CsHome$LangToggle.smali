.class final Lru/stalker/anomaly/CsHome$LangToggle;
.super Landroid/view/View;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LangToggle"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/CsHome$LangToggle$Listener;
    }
.end annotation


# instance fields
.field private lang:Ljava/lang/String;

.field private listener:Lru/stalker/anomaly/CsHome$LangToggle$Listener;

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1227
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1221
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    .line 1222
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    .line 1223
    const-string v1, "rus"

    iput-object v1, p0, Lru/stalker/anomaly/CsHome$LangToggle;->lang:Ljava/lang/String;

    .line 1228
    sget-object v1, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1229
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v1, 0x3df5c28f    # 0.12f

    .line 1230
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1231
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CsHome$LangToggle;->setClickable(Z)V

    .line 1232
    const-string p1, "\u042f\u0437\u044b\u043a \u0438\u0433\u0440\u044b"

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CsHome$LangToggle;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1257
    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$LangToggle;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$LangToggle;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$LangToggle;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v3, v5

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v2

    const/high16 v8, 0x40a00000    # 5.0f

    mul-float/2addr v8, v2

    .line 1258
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    sub-float v10, v3, v2

    sub-float v11, v4, v2

    invoke-virtual {v9, v2, v2, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1259
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1260
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1261
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const v13, -0xdeff7e8

    invoke-virtual {v9, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1262
    iget-object v9, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    iget-object v13, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v8, v8, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1263
    const-string v9, "rus"

    iget-object v13, v0, Lru/stalker/anomaly/CsHome$LangToggle;->lang:Ljava/lang/String;

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 1264
    iget-object v13, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    const/high16 v14, 0x3f000000    # 0.5f

    if-eqz v9, :cond_0

    move v15, v7

    goto :goto_0

    :cond_0
    mul-float v15, v2, v14

    add-float/2addr v15, v6

    :goto_0
    if-eqz v9, :cond_1

    mul-float v3, v2, v14

    sub-float v3, v6, v3

    goto :goto_1

    :cond_1
    sub-float/2addr v3, v7

    :goto_1
    move/from16 v16, v5

    sub-float v5, v4, v7

    invoke-virtual {v13, v15, v7, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1265
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    iget-object v5, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    const v23, -0x1f83d5

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v22, -0x3058

    move/from16 v19, v5

    move/from16 v21, v7

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v17

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1266
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v8

    iget-object v7, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1267
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1268
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1269
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const v5, 0x3fcccccd    # 1.6f

    mul-float/2addr v5, v2

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1270
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const/16 v5, -0x4985

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1271
    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v2, v2, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1272
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v8, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1273
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1274
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    mul-float/2addr v14, v4

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1275
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    div-float v4, v4, v16

    .line 1276
    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v2

    div-float v3, v3, v16

    sub-float/2addr v4, v3

    .line 1277
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const v3, -0xe0eefa

    const v5, -0xd1708

    if-eqz v9, :cond_2

    move v7, v3

    goto :goto_2

    :cond_2
    move v7, v5

    :goto_2
    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    div-float v2, v6, v16

    .line 1278
    iget-object v7, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const-string v8, "RU"

    invoke-virtual {v1, v8, v2, v4, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1279
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    if-eqz v9, :cond_3

    move v3, v5

    :cond_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v6, v2

    .line 1280
    iget-object v2, v0, Lru/stalker/anomaly/CsHome$LangToggle;->p:Landroid/graphics/Paint;

    const-string v3, "EN"

    invoke-virtual {v1, v3, v6, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1243
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 1244
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$LangToggle;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    const-string p1, "rus"

    goto :goto_0

    :cond_0
    const-string p1, "eng"

    .line 1245
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$LangToggle;->lang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1246
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/CsHome$LangToggle;->setLang(Ljava/lang/String;)V

    .line 1247
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$LangToggle;->listener:Lru/stalker/anomaly/CsHome$LangToggle$Listener;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lru/stalker/anomaly/CsHome$LangToggle$Listener;->pick(Ljava/lang/String;)V

    .line 1249
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$LangToggle;->performClick()Z

    :cond_2
    return v1
.end method

.method public performClick()Z
    .locals 1

    .line 1254
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method setLang(Ljava/lang/String;)V
    .locals 1

    .line 1238
    const-string v0, "eng"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "rus"

    :goto_0
    iput-object v0, p0, Lru/stalker/anomaly/CsHome$LangToggle;->lang:Ljava/lang/String;

    .line 1239
    invoke-virtual {p0}, Lru/stalker/anomaly/CsHome$LangToggle;->invalidate()V

    return-void
.end method

.method setListener(Lru/stalker/anomaly/CsHome$LangToggle$Listener;)V
    .locals 0

    .line 1235
    iput-object p1, p0, Lru/stalker/anomaly/CsHome$LangToggle;->listener:Lru/stalker/anomaly/CsHome$LangToggle$Listener;

    return-void
.end method
