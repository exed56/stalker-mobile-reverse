.class Lru/stalker/ns/TouchControls$4;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/ns/TouchControls;)V
    .locals 0

    .line 1394
    iput-object p1, p0, Lru/stalker/ns/TouchControls$4;->this$0:Lru/stalker/ns/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1396
    iget-object v0, p0, Lru/stalker/ns/TouchControls$4;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v0}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 1397
    iget-object v0, p0, Lru/stalker/ns/TouchControls$4;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetpopup(Lru/stalker/ns/TouchControls;)Lru/stalker/ns/TouchControls$Btn;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/ns/TouchControls$4;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetpopupT0(Lru/stalker/ns/TouchControls;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1c2

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/TouchControls$4;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgeth(Lru/stalker/ns/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
