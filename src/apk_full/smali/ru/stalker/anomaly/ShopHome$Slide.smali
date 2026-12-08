.class final Lru/stalker/anomaly/ShopHome$Slide;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Slide"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field desc:Landroid/text/StaticLayout;

.field descW:I

.field final offer:Lru/stalker/anomaly/ShopHome$Offer;

.field final synthetic this$0:Lru/stalker/anomaly/ShopHome;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopHome$Offer;)V
    .locals 1

    .line 1248
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Slide;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1246
    iput v0, p0, Lru/stalker/anomaly/ShopHome$Slide;->descW:I

    .line 1249
    iput-object p2, p0, Lru/stalker/anomaly/ShopHome$Slide;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    .line 1250
    invoke-static {p1}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;

    move-result-object p1

    if-nez p2, :cond_0

    const-string p2, "merc_banner"

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    :goto_0
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Slide;->art:Landroid/graphics/Bitmap;

    return-void
.end method
