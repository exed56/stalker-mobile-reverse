.class final Lru/stalker/ns/ShopHome$Slide;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/ShopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Slide"
.end annotation


# instance fields
.field final art:Landroid/graphics/Bitmap;

.field desc:Landroid/text/StaticLayout;

.field descW:I

.field final offer:Lru/stalker/ns/ShopHome$Offer;

.field final synthetic this$0:Lru/stalker/ns/ShopHome;


# direct methods
.method constructor <init>(Lru/stalker/ns/ShopHome;Lru/stalker/ns/ShopHome$Offer;)V
    .locals 1

    .line 1244
    iput-object p1, p0, Lru/stalker/ns/ShopHome$Slide;->this$0:Lru/stalker/ns/ShopHome;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1242
    iput v0, p0, Lru/stalker/ns/ShopHome$Slide;->descW:I

    .line 1245
    iput-object p2, p0, Lru/stalker/ns/ShopHome$Slide;->offer:Lru/stalker/ns/ShopHome$Offer;

    .line 1246
    invoke-static {p1}, Lru/stalker/ns/ShopHome;->-$$Nest$fgetctx(Lru/stalker/ns/ShopHome;)Landroid/content/Context;

    move-result-object p1

    if-nez p2, :cond_0

    const-string p2, "merc_banner"

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lru/stalker/ns/ShopHome$Offer;->art:Ljava/lang/String;

    :goto_0
    invoke-static {p1, p2}, Lru/stalker/ns/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/ns/ShopHome$Slide;->art:Landroid/graphics/Bitmap;

    return-void
.end method
