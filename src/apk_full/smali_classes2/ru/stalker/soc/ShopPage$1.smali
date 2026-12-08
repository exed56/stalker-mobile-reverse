.class Lru/stalker/soc/ShopPage$1;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/ShopPage;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lru/stalker/soc/ShopPage$1;->this$0:Lru/stalker/soc/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 401
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/soc/ShopPage$1;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v2}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetawaitTopupUntil(Lru/stalker/soc/ShopPage;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/ShopPage$1;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetroot(Lru/stalker/soc/ShopPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 402
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$1;->this$0:Lru/stalker/soc/ShopPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->-$$Nest$mrefreshWallet(Lru/stalker/soc/ShopPage;Z)V

    .line 403
    iget-object v0, p0, Lru/stalker/soc/ShopPage$1;->this$0:Lru/stalker/soc/ShopPage;

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->-$$Nest$fgetui(Lru/stalker/soc/ShopPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
