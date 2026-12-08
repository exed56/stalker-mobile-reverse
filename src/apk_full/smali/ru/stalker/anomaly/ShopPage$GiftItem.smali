.class final Lru/stalker/anomaly/ShopPage$GiftItem;
.super Ljava/lang/Object;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GiftItem"
.end annotation


# instance fields
.field icon:Landroid/graphics/Bitmap;

.field maxQty:I

.field name:Ljava/lang/String;

.field price:I

.field s:Ljava/lang/String;

.field stackable:Z

.field sub:Ljava/lang/String;

.field tier:Ljava/lang/String;

.field tierColor:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 759
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
