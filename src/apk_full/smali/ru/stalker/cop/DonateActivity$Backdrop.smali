.class final Lru/stalker/cop/DonateActivity$Backdrop;
.super Landroid/view/View;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/DonateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Backdrop"
.end annotation


# instance fields
.field private final dim:Landroid/graphics/ColorMatrixColorFilter;

.field private final left:Landroid/graphics/Bitmap;

.field private final p:Landroid/graphics/Paint;

.field private final right:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 987
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 982
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    const v0, 0x7f010431

    .line 988
    invoke-static {p1, v0}, Lru/stalker/cop/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/DonateActivity$Backdrop;->left:Landroid/graphics/Bitmap;

    const v0, 0x7f010432

    .line 989
    invoke-static {p1, v0}, Lru/stalker/cop/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/DonateActivity$Backdrop;->right:Landroid/graphics/Bitmap;

    .line 991
    new-instance p1, Landroid/graphics/ColorMatrix;

    const/16 v0, 0x14

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-direct {p1, v0}, Landroid/graphics/ColorMatrix;-><init>([F)V

    .line 996
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    iput-object v0, p0, Lru/stalker/cop/DonateActivity$Backdrop;->dim:Landroid/graphics/ColorMatrixColorFilter;

    return-void

    nop

    :array_0
    .array-data 4
        0x3f000000    # 0.5f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3ee147ae    # 0.44f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3eb851ec    # 0.36f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private poster(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V
    .locals 8

    if-nez p2, :cond_0

    return-void

    .line 1001
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 1002
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v1, 0x40000000    # 2.0f

    div-float v2, p5, v1

    add-float/2addr v2, p4

    .line 1003
    invoke-virtual {p1, p6, p3, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1004
    new-instance p6, Landroid/graphics/RectF;

    div-float/2addr v0, v1

    sub-float v1, p3, v0

    add-float/2addr p3, v0

    add-float/2addr p5, p4

    invoke-direct {p6, v1, p4, p3, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1005
    iget-object p3, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    iget-object p4, p0, Lru/stalker/cop/DonateActivity$Backdrop;->dim:Landroid/graphics/ColorMatrixColorFilter;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1006
    iget-object p3, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p4, p6, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1007
    iget-object p2, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1009
    iget-object p2, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    iget v2, p6, Landroid/graphics/RectF;->top:F

    iget v4, p6, Landroid/graphics/RectF;->bottom:F

    const/4 p3, 0x0

    const/high16 p5, -0x80000000

    const v1, 0x2affc070

    filled-new-array {v1, p3, p5}, [I

    move-result-object v5

    const/4 p3, 0x3

    new-array v6, p3, [F

    fill-array-data v6, :array_0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1011
    iget-object p2, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p6, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1012
    iget-object p2, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1013
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 1017
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity$Backdrop;->getWidth()I

    move-result v1

    int-to-float v7, v1

    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity$Backdrop;->getHeight()I

    move-result v1

    int-to-float v10, v1

    .line 1019
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$Backdrop;->left:Landroid/graphics/Bitmap;

    const v1, 0x3d7df3b6    # 0.062f

    mul-float v3, v7, v1

    const v1, 0x3e051eb8    # 0.13f

    mul-float v4, v10, v1

    const v1, 0x3ea8f5c3    # 0.33f

    mul-float v5, v10, v1

    const/high16 v6, -0x3fc00000    # -3.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/DonateActivity$Backdrop;->poster(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    .line 1020
    iget-object v2, p0, Lru/stalker/cop/DonateActivity$Backdrop;->right:Landroid/graphics/Bitmap;

    const v1, 0x3f0d4fdf    # 0.552f

    mul-float v3, v7, v1

    const v1, 0x3df5c28f    # 0.12f

    mul-float v4, v10, v1

    const/high16 v6, 0x40200000    # 2.5f

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/DonateActivity$Backdrop;->poster(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFF)V

    .line 1021
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    const/high16 v3, 0x1a000000

    const/high16 v4, 0x55000000

    const/high16 v5, -0x78000000

    const/high16 v6, 0x44000000    # 512.0f

    filled-new-array {v5, v6, v3, v4}, [I

    move-result-object v3

    const/4 v4, 0x4

    new-array v8, v4, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v5, v7

    move-object v7, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1023
    iget-object v7, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    move-object v2, p1

    move v6, v10

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1024
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RadialGradient;

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v8, v5, v2

    const v2, 0x3ee66666    # 0.45f

    mul-float v9, v6, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float v10, v2, v3

    const/high16 v12, -0x56000000

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1025
    iget-object v7, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1026
    iget-object v1, p0, Lru/stalker/cop/DonateActivity$Backdrop;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method
