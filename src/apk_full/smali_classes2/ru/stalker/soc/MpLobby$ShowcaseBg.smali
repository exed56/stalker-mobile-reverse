.class final Lru/stalker/soc/MpLobby$ShowcaseBg;
.super Landroid/view/View;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ShowcaseBg"
.end annotation


# instance fields
.field private final acc:I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final rank:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 985
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 981
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    .line 982
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    .line 986
    iput p2, p0, Lru/stalker/soc/MpLobby$ShowcaseBg;->acc:I

    .line 987
    iput p3, p0, Lru/stalker/soc/MpLobby$ShowcaseBg;->rank:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 991
    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$ShowcaseBg;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$ShowcaseBg;->getHeight()I

    move-result v3

    int-to-float v11, v3

    const v3, 0x3df5c28f    # 0.12f

    mul-float v12, v11, v3

    .line 992
    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 993
    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    sub-float v5, v2, v12

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v12}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v2, v11}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v12, v11}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    sub-float v5, v11, v12

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 994
    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 995
    iget-object v13, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const v9, -0x1ff9f8f8

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const v8, -0xfefedec

    move v6, v2

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v7, v6

    invoke-virtual {v13, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 996
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 997
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    const v3, 0x3f333333    # 0.7f

    mul-float v14, v11, v3

    const v3, 0x3f1eb852    # 0.62f

    mul-float v15, v11, v3

    const v3, 0x3f8ccccd    # 1.1f

    mul-float v16, v11, v3

    iget v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->acc:I

    const/16 v4, 0x88

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v17

    iget v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->acc:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v18

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 998
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 999
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1000
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1001
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1002
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    const v3, 0xcffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1003
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    const v3, 0x3d4ccccd    # 0.05f

    mul-float/2addr v3, v11

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    neg-float v2, v11

    :goto_0
    cmpg-float v3, v2, v7

    if-gez v3, :cond_0

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v11

    add-float v4, v2, v3

    const/4 v5, 0x0

    .line 1004
    iget-object v6, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    move v3, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v8, v3

    const v3, 0x3e6147ae    # 0.22f

    mul-float v11, v8, v3

    add-float/2addr v2, v11

    move v11, v8

    goto :goto_0

    :cond_0
    move v8, v11

    .line 1005
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1006
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1007
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    const v3, 0x3c03126f    # 0.008f

    mul-float v11, v8, v3

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-static {v3, v11}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1008
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->rank:I

    const/16 v4, 0xaa

    invoke-static {v3, v4}, Lru/stalker/soc/MpLobby;->tint(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1009
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1010
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    const v3, 0x3ca3d70a    # 0.02f

    mul-float v11, v8, v3

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3, v11}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1011
    iget-object v2, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->rank:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x3e23d70a    # 0.16f

    mul-float v11, v8, v2

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v12

    const v3, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v11

    add-float v4, v2, v3

    const/4 v5, 0x0

    .line 1013
    iget-object v6, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v9, v11, v1

    add-float v3, v12, v9

    const v1, 0x3fb33333    # 1.4f

    mul-float/2addr v1, v11

    add-float v5, v12, v1

    .line 1014
    iget-object v6, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    move v4, v7

    move-object/from16 v1, p1

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v1, 0x3fe66666    # 1.8f

    mul-float/2addr v11, v1

    sub-float v1, v2, v11

    sub-float v4, v2, v9

    .line 1015
    iget-object v6, v0, Lru/stalker/soc/MpLobby$ShowcaseBg;->p:Landroid/graphics/Paint;

    move v5, v8

    move v2, v1

    move v3, v8

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
