.class Lru/stalker/soc/TouchControls$10;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/soc/TouchControls;)V
    .locals 0

    .line 4186
    iput-object p1, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 4190
    iget-object v0, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v0}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetholdRefire(Lru/stalker/soc/TouchControls;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v0}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/soc/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v0}, Lru/stalker/soc/TouchControls;->-$$Nest$mfireHeld(Lru/stalker/soc/TouchControls;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 4191
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 4192
    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgethudAmmo(Lru/stalker/soc/TouchControls;)I

    move-result v2

    iget-object v3, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v3}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetrefireAmmo(Lru/stalker/soc/TouchControls;)I

    move-result v3

    if-eq v2, v3, :cond_1

    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgethudAmmo(Lru/stalker/soc/TouchControls;)I

    move-result v3

    invoke-static {v2, v3}, Lru/stalker/soc/TouchControls;->-$$Nest$fputrefireAmmo(Lru/stalker/soc/TouchControls;I)V

    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2, v0, v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fputrefireShotT(Lru/stalker/soc/TouchControls;J)V

    .line 4194
    :cond_1
    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgethudAmmo(Lru/stalker/soc/TouchControls;)I

    move-result v2

    if-lez v2, :cond_3

    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/soc/TouchControls;)I

    move-result v2

    if-gtz v2, :cond_3

    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgethudSlot(Lru/stalker/soc/TouchControls;)I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgethudSlot(Lru/stalker/soc/TouchControls;)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3

    :cond_2
    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetrefireShotT(Lru/stalker/soc/TouchControls;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x104

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetrefirePressT(Lru/stalker/soc/TouchControls;)J

    move-result-wide v2

    sub-long v2, v0, v2

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    .line 4195
    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lru/stalker/soc/TouchControls;->-$$Nest$mmouseUp(Lru/stalker/soc/TouchControls;I)V

    .line 4196
    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2, v3}, Lru/stalker/soc/TouchControls;->-$$Nest$mmouseDown(Lru/stalker/soc/TouchControls;I)V

    .line 4197
    iget-object v2, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2, v0, v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fputrefirePressT(Lru/stalker/soc/TouchControls;J)V

    .line 4199
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/TouchControls$10;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v0}, Lru/stalker/soc/TouchControls;->-$$Nest$fgeth(Lru/stalker/soc/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_0
    return-void
.end method
