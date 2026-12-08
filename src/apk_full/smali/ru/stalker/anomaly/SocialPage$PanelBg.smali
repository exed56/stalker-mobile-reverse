.class final Lru/stalker/anomaly/SocialPage$PanelBg;
.super Landroid/graphics/drawable/Drawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PanelBg"
.end annotation


# instance fields
.field private final c0:I

.field private final c1:I

.field private final p:Landroid/graphics/Paint;

.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;)V
    .locals 2

    const v0, -0x19f3f3f6

    const v1, -0xff8f8fa

    .line 10691
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/anomaly/SocialPage$PanelBg;-><init>(Lru/stalker/anomaly/SocialPage;II)V

    return-void
.end method

.method constructor <init>(Lru/stalker/anomaly/SocialPage;II)V
    .locals 1

    .line 10692
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 10688
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->p:Landroid/graphics/Paint;

    .line 10692
    iput p2, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->c0:I

    iput p3, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->c1:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 10695
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialPage$PanelBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 10696
    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v1, v2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v1

    int-to-float v1, v1

    .line 10697
    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v4

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v7, v4

    iget v8, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->c0:I

    iget v9, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->c1:I

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 10698
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float v4, v2, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    add-float v5, v2, v1

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float v6, v2, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    sub-float v7, v0, v1

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->this$0:Lru/stalker/anomaly/SocialPage;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v8, v0

    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$mpx(Lru/stalker/anomaly/SocialPage;F)I

    move-result v0

    int-to-float v9, v0

    iget-object v10, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->p:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 10699
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$PanelBg;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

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
