.class Lru/stalker/cop/ShopPage$1;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/ShopPage;


# direct methods
.method constructor <init>(Lru/stalker/cop/ShopPage;)V
    .locals 0

    .line 416
    iput-object p1, p0, Lru/stalker/cop/ShopPage$1;->this$0:Lru/stalker/cop/ShopPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 418
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/cop/ShopPage$1;->this$0:Lru/stalker/cop/ShopPage;

    invoke-static {v2}, Lru/stalker/cop/ShopPage;->-$$Nest$fgetawaitTopupUntil(Lru/stalker/cop/ShopPage;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/ShopPage$1;->this$0:Lru/stalker/cop/ShopPage;

    invoke-static {v0}, Lru/stalker/cop/ShopPage;->-$$Nest$fgetroot(Lru/stalker/cop/ShopPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 419
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$1;->this$0:Lru/stalker/cop/ShopPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/cop/ShopPage;->-$$Nest$mrefreshWallet(Lru/stalker/cop/ShopPage;Z)V

    .line 420
    iget-object v0, p0, Lru/stalker/cop/ShopPage$1;->this$0:Lru/stalker/cop/ShopPage;

    invoke-static {v0}, Lru/stalker/cop/ShopPage;->-$$Nest$fgetui(Lru/stalker/cop/ShopPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
