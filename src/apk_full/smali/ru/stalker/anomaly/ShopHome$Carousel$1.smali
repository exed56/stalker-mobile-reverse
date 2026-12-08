.class Lru/stalker/anomaly/ShopHome$Carousel$1;
.super Ljava/lang/Object;
.source "ShopHome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopHome$Carousel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lru/stalker/anomaly/ShopHome$Carousel;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopHome$Carousel;)V
    .locals 0

    .line 1265
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome$Carousel$1;->this$1:Lru/stalker/anomaly/ShopHome$Carousel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1269
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel$1;->this$1:Lru/stalker/anomaly/ShopHome$Carousel;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Carousel;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1270
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel$1;->this$1:Lru/stalker/anomaly/ShopHome$Carousel;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome$Carousel;->-$$Nest$fgetdragging(Lru/stalker/anomaly/ShopHome$Carousel;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel$1;->this$1:Lru/stalker/anomaly/ShopHome$Carousel;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Carousel;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel$1;->this$1:Lru/stalker/anomaly/ShopHome$Carousel;

    iget v1, v0, Lru/stalker/anomaly/ShopHome$Carousel;->pos:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopHome$Carousel;->-$$Nest$mgo(Lru/stalker/anomaly/ShopHome$Carousel;I)V

    .line 1271
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome$Carousel$1;->this$1:Lru/stalker/anomaly/ShopHome$Carousel;

    iget-object v0, v0, Lru/stalker/anomaly/ShopHome$Carousel;->this$0:Lru/stalker/anomaly/ShopHome;

    invoke-static {v0}, Lru/stalker/anomaly/ShopHome;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopHome;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1770

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
