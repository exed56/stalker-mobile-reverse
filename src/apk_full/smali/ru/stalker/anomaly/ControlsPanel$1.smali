.class Lru/stalker/anomaly/ControlsPanel$1;
.super Landroid/view/ViewOutlineProvider;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ControlsPanel;->rounded(Landroid/view/View;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ControlsPanel;

.field final synthetic val$r:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ControlsPanel;I)V
    .locals 0

    .line 687
    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel$1;->this$0:Lru/stalker/anomaly/ControlsPanel;

    iput p2, p0, Lru/stalker/anomaly/ControlsPanel$1;->val$r:I

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 688
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget p1, p0, Lru/stalker/anomaly/ControlsPanel$1;->val$r:I

    int-to-float v5, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
