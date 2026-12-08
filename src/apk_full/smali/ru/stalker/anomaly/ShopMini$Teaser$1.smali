.class Lru/stalker/anomaly/ShopMini$Teaser$1;
.super Ljava/lang/Object;
.source "ShopMini.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopMini$Teaser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ShopMini$Teaser;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopMini$Teaser;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 221
    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-static {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->-$$Nest$fgetrunning(Lru/stalker/anomaly/ShopMini$Teaser;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 222
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-static {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->-$$Nest$mrefresh(Lru/stalker/anomaly/ShopMini$Teaser;)V

    .line 223
    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-static {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->-$$Nest$fgetpicks(Lru/stalker/anomaly/ShopMini$Teaser;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-static {v2}, Lru/stalker/anomaly/ShopMini$Teaser;->-$$Nest$fgetshownAt(Lru/stalker/anomaly/ShopMini$Teaser;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xfa0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-static {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->-$$Nest$mnext(Lru/stalker/anomaly/ShopMini$Teaser;)V

    .line 224
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ShopMini$Teaser$1;->this$0:Lru/stalker/anomaly/ShopMini$Teaser;

    invoke-static {v0}, Lru/stalker/anomaly/ShopMini$Teaser;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopMini$Teaser;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
