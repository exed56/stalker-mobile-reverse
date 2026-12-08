.class final Lru/stalker/anomaly/SocialPage$Scrim;
.super Landroid/graphics/drawable/Drawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Scrim"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method private constructor <init>(Lru/stalker/anomaly/SocialPage;)V
    .locals 1

    .line 10725
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 10726
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->p:Landroid/graphics/Paint;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Lru/stalker/anomaly/SocialPage-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/SocialPage$Scrim;-><init>(Lru/stalker/anomaly/SocialPage;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 10729
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$Scrim;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 10730
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->p:Landroid/graphics/Paint;

    const v2, -0x47fbfafc

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 10731
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 10732
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v5, v6

    const/4 v6, 0x0

    const/high16 v7, -0x34000000    # -3.3554432E7f

    filled-new-array {v6, v6, v7}, [I

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10734
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 10735
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$Scrim;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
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
