.class final Lru/stalker/cop/ShopHome$Slide;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Slide"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field desc:Landroid/text/StaticLayout;

.field descW:I

.field final offer:Lru/stalker/cop/ShopHome$Offer;

.field final synthetic this$0:Lru/stalker/cop/ShopHome;


# direct methods
.method constructor <init>(Lru/stalker/cop/ShopHome;Lru/stalker/cop/ShopHome$Offer;)V
    .locals 1

    .line 1244
    iput-object p1, p0, Lru/stalker/cop/ShopHome$Slide;->this$0:Lru/stalker/cop/ShopHome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1242
    iput v0, p0, Lru/stalker/cop/ShopHome$Slide;->descW:I

    .line 1245
    iput-object p2, p0, Lru/stalker/cop/ShopHome$Slide;->offer:Lru/stalker/cop/ShopHome$Offer;

    .line 1246
    invoke-static {p1}, Lru/stalker/cop/ShopHome;->-$$Nest$fgetctx(Lru/stalker/cop/ShopHome;)Landroid/content/Context;

    move-result-object p1

    if-nez p2, :cond_0

    const-string p2, "merc_banner"

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lru/stalker/cop/ShopHome$Offer;->art:Ljava/lang/String;

    :goto_0
    invoke-static {p1, p2}, Lru/stalker/cop/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/ShopHome$Slide;->art:Landroid/graphics/Bitmap;

    return-void
.end method
