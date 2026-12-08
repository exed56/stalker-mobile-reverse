.class final Lru/stalker/cop/SavesActivity$Shade;
.super Landroid/view/View;
.source "SavesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SavesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shade"
.end annotation


# instance fields
.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 630
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 628
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SavesActivity$Shade;->p:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 633
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$Shade;->p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Shade;->getWidth()I

    move-result v2

    int-to-float v4, v2

    const v2, -0x65fafbfd

    const v3, 0x70050403

    const v5, -0x2ffafbfd

    filled-new-array {v5, v2, v3}, [I

    move-result-object v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 634
    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Shade;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Shade;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lru/stalker/cop/SavesActivity$Shade;->p:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 635
    iget-object p1, p0, Lru/stalker/cop/SavesActivity$Shade;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Shade;->getHeight()I

    move-result v0

    int-to-float v6, v0

    const/4 v0, 0x0

    const/high16 v3, -0x60000000

    const/high16 v4, -0x70000000

    filled-new-array {v4, v0, v0, v3}, [I

    move-result-object v7

    const/4 v0, 0x4

    new-array v8, v0, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 637
    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Shade;->getWidth()I

    move-result p1

    int-to-float v10, p1

    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Shade;->getHeight()I

    move-result p1

    int-to-float v11, p1

    iget-object v12, p0, Lru/stalker/cop/SavesActivity$Shade;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 638
    iget-object p1, p0, Lru/stalker/cop/SavesActivity$Shade;->p:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    :array_0
    .array-data 4
        0x0
        0x3e6147ae    # 0.22f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method
