.class Lru/stalker/ts/TouchControls$9;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ts/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/ts/TouchControls;)V
    .locals 0

    .line 3215
    iput-object p1, p0, Lru/stalker/ts/TouchControls$9;->this$0:Lru/stalker/ts/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3217
    iget-object v0, p0, Lru/stalker/ts/TouchControls$9;->this$0:Lru/stalker/ts/TouchControls;

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->invalidate()V

    .line 3218
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/ts/TouchControls$9;->this$0:Lru/stalker/ts/TouchControls;

    invoke-static {v2}, Lru/stalker/ts/TouchControls;->-$$Nest$fgethudActionT(Lru/stalker/ts/TouchControls;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xdc

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/TouchControls$9;->this$0:Lru/stalker/ts/TouchControls;

    invoke-static {v0}, Lru/stalker/ts/TouchControls;->-$$Nest$fgeth(Lru/stalker/ts/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x10

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
