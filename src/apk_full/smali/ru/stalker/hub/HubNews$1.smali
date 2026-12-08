.class Lru/stalker/hub/HubNews$1;
.super Landroid/view/ViewOutlineProvider;
.source "HubNews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/HubNews;->show(Landroid/app/Activity;Lru/stalker/hub/HubNews$Item;IFLru/stalker/hub/HubNews$Actions;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$unit:F


# direct methods
.method constructor <init>(F)V
    .locals 0

    .line 294
    iput p1, p0, Lru/stalker/hub/HubNews$1;->val$unit:F

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 295
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget p1, p0, Lru/stalker/hub/HubNews$1;->val$unit:F

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p1, v0}, Lru/stalker/hub/HubNews;->-$$Nest$smpx(FF)I

    move-result p1

    int-to-float v5, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
