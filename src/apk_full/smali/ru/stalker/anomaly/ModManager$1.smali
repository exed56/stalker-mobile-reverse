.class Lru/stalker/anomaly/ModManager$1;
.super Landroid/widget/ImageView;
.source "ModManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModManager;->coverOf(Lru/stalker/anomaly/ModLibrary$Mod;FI)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModManager;

.field final synthetic val$base:Lru/stalker/anomaly/ModArt$CoverView;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModManager;Landroid/content/Context;Lru/stalker/anomaly/ModArt$CoverView;)V
    .locals 0

    .line 537
    iput-object p1, p0, Lru/stalker/anomaly/ModManager$1;->this$0:Lru/stalker/anomaly/ModManager;

    iput-object p3, p0, Lru/stalker/anomaly/ModManager$1;->val$base:Lru/stalker/anomaly/ModArt$CoverView;

    invoke-direct {p0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 540
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$1;->val$base:Lru/stalker/anomaly/ModArt$CoverView;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ModArt$CoverView;->set(Landroid/graphics/Bitmap;)V

    return-void
.end method
