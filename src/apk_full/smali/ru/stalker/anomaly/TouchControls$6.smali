.class Lru/stalker/anomaly/TouchControls$6;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/TouchControls;)V
    .locals 0

    .line 3254
    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 3256
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3257
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetlastActivity(Lru/stalker/anomaly/TouchControls;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetsch(Lru/stalker/anomaly/TouchControls;)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetfFade(Lru/stalker/anomaly/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v2, 0xbb8

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0xfa0

    :goto_0
    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    .line 3258
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgeth(Lru/stalker/anomaly/TouchControls;)Landroid/os/Handler;

    move-result-object v4

    sub-long/2addr v2, v0

    invoke-virtual {v4, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    const-wide/16 v4, 0x1f4

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    .line 3259
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$6;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgeth(Lru/stalker/anomaly/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
