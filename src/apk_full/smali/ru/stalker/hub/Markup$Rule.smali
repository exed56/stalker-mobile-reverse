.class final Lru/stalker/hub/Markup$Rule;
.super Ljava/lang/Object;
.source "Markup.java"

# interfaces
.implements Landroid/text/style/LineBackgroundSpan;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/Markup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Rule"
.end annotation


# instance fields
.field private final color:I

.field private final h:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lru/stalker/hub/Markup$Rule;->color:I

    iput p2, p0, Lru/stalker/hub/Markup$Rule;->h:I

    return-void
.end method


# virtual methods
.method public drawBackground(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;III)V
    .locals 6

    .line 174
    invoke-virtual {p2}, Landroid/graphics/Paint;->getColor()I

    move-result p6

    .line 175
    iget p8, p0, Lru/stalker/hub/Markup$Rule;->color:I

    invoke-virtual {p2, p8}, Landroid/graphics/Paint;->setColor(I)V

    add-int/2addr p5, p7

    .line 176
    div-int/lit8 p5, p5, 0x2

    int-to-float v1, p3

    int-to-float p3, p5

    .line 177
    iget p5, p0, Lru/stalker/hub/Markup$Rule;->h:I

    int-to-float p7, p5

    const/high16 p8, 0x40000000    # 2.0f

    div-float/2addr p7, p8

    sub-float v2, p3, p7

    int-to-float v3, p4

    add-int/lit8 p5, p5, 0x1

    int-to-float p4, p5

    div-float/2addr p4, p8

    add-float v4, p3, p4

    move-object v0, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 178
    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method
