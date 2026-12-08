.class Lru/stalker/anomaly/TouchControls$10;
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

    .line 4754
    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 4758
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetholdRefire(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mfireHeld(Lru/stalker/anomaly/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 4759
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 4760
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgethudAmmo(Lru/stalker/anomaly/TouchControls;)I

    move-result v2

    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetrefireAmmo(Lru/stalker/anomaly/TouchControls;)I

    move-result v3

    if-eq v2, v3, :cond_1

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgethudAmmo(Lru/stalker/anomaly/TouchControls;)I

    move-result v3

    invoke-static {v2, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputrefireAmmo(Lru/stalker/anomaly/TouchControls;I)V

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2, v0, v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputrefireShotT(Lru/stalker/anomaly/TouchControls;J)V

    .line 4763
    :cond_1
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetsaw(Lru/stalker/anomaly/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgethudAmmo(Lru/stalker/anomaly/TouchControls;)I

    move-result v2

    if-lez v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/anomaly/TouchControls;)I

    move-result v2

    if-gtz v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgethudSlot(Lru/stalker/anomaly/TouchControls;)I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgethudSlot(Lru/stalker/anomaly/TouchControls;)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3

    :cond_2
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetrefireShotT(Lru/stalker/anomaly/TouchControls;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x104

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetrefirePressT(Lru/stalker/anomaly/TouchControls;)J

    move-result-wide v2

    sub-long v2, v0, v2

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    .line 4764
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mmouseUp(Lru/stalker/anomaly/TouchControls;I)V

    .line 4765
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mmouseDown(Lru/stalker/anomaly/TouchControls;I)V

    .line 4766
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2, v0, v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputrefirePressT(Lru/stalker/anomaly/TouchControls;J)V

    .line 4768
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$10;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgeth(Lru/stalker/anomaly/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_0
    return-void
.end method
