.class Lru/stalker/anomaly/TouchControls$5;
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

    .line 2076
    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$5;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2078
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$5;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 2079
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$5;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/anomaly/TouchControls;)Lru/stalker/anomaly/TouchControls$Btn;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$5;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetwheelT0(Lru/stalker/anomaly/TouchControls;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xc8

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$5;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgeth(Lru/stalker/anomaly/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
