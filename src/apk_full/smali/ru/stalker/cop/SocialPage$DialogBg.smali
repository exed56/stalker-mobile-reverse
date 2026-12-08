.class final Lru/stalker/cop/SocialPage$DialogBg;
.super Landroid/graphics/drawable/Drawable;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DialogBg"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field final synthetic this$0:Lru/stalker/cop/SocialPage;


# direct methods
.method private constructor <init>(Lru/stalker/cop/SocialPage;)V
    .locals 1

    .line 10983
    iput-object p1, p0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 10984
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$DialogBg;->p:Landroid/graphics/Paint;

    .line 10985
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialPage-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/SocialPage$DialogBg;-><init>(Lru/stalker/cop/SocialPage;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 10988
    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage$DialogBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 10989
    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->p:Landroid/graphics/Paint;

    const v2, -0xaf2f3f6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 10990
    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v2, v3}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float v5, v1, v2

    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v2, v3}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    add-float v6, v1, v2

    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, v0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v2, v3}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v7, v1, v2

    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v2, v3}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v2

    int-to-float v2, v2

    sub-float v8, v1, v2

    iget-object v9, v0, Lru/stalker/cop/SocialPage$DialogBg;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 10991
    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 10992
    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    invoke-static {v1}, Lru/stalker/cop/SocialPage;->-$$Nest$fgetctx(Lru/stalker/cop/SocialPage;)Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lru/stalker/cop/SocialArt;->WINDOW:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-static {v1, v2}, Lru/stalker/cop/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v11

    sget-object v12, Lru/stalker/cop/SocialArt;->WINDOW:[I

    iget-object v13, v0, Lru/stalker/cop/SocialPage$DialogBg;->r:Landroid/graphics/RectF;

    iget-object v1, v0, Lru/stalker/cop/SocialPage$DialogBg;->this$0:Lru/stalker/cop/SocialPage;

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v2}, Lru/stalker/cop/SocialPage;->-$$Nest$mpx(Lru/stalker/cop/SocialPage;F)I

    move-result v1

    int-to-float v14, v1

    iget-object v15, v0, Lru/stalker/cop/SocialPage$DialogBg;->p:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-static/range {v10 .. v15}, Lru/stalker/cop/SocialArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V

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
