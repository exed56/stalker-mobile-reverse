.class Lru/stalker/anomaly/ShopPage$1;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;)V
    .locals 0

    .line 517
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$1;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 519
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$1;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetawaitTopupUntil(Lru/stalker/anomaly/ShopPage;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$1;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetroot(Lru/stalker/anomaly/ShopPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 520
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$1;->this$0:Lru/stalker/anomaly/ShopPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopPage;->-$$Nest$mrefreshWallet(Lru/stalker/anomaly/ShopPage;Z)V

    .line 521
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$1;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
