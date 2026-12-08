.class Lru/stalker/soc/LauncherActivity$10;
.super Landroid/view/ViewOutlineProvider;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/LauncherActivity;->donateButton()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/LauncherActivity;

.field final synthetic val$radius:I


# direct methods
.method constructor <init>(Lru/stalker/soc/LauncherActivity;I)V
    .locals 0

    .line 1868
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$10;->this$0:Lru/stalker/soc/LauncherActivity;

    iput p2, p0, Lru/stalker/soc/LauncherActivity$10;->val$radius:I

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 1870
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget p1, p0, Lru/stalker/soc/LauncherActivity$10;->val$radius:I

    int-to-float v5, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
