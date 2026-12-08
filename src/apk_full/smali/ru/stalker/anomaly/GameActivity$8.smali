.class Lru/stalker/anomaly/GameActivity$8;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$loadHint:Landroid/widget/TextView;

.field final synthetic val$shownAt:J


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;JLandroid/widget/TextView;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 665
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    iput-wide p2, p0, Lru/stalker/anomaly/GameActivity$8;->val$shownAt:J

    iput-object p4, p0, Lru/stalker/anomaly/GameActivity$8;->val$loadHint:Landroid/widget/TextView;

    iput-object p5, p0, Lru/stalker/anomaly/GameActivity$8;->val$h:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 668
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeCursorVisible()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    goto :goto_0

    .line 669
    :catchall_0
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/GameActivity$8;->val$shownAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-lez v0, :cond_6

    .line 670
    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->val$loadHint:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->val$loadHint:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$8;->val$loadHint:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 671
    :catchall_1
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgettalk(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TalkOverlay;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgettalk(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TalkOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->showing()Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetinv(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/InvOverlay;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetinv(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/InvOverlay;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->showing()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputtalkHiddenControls(Lru/stalker/anomaly/GameActivity;I)V

    goto :goto_1

    .line 672
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TouchControls;

    move-result-object v0

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setVisibility(I)V

    goto :goto_1

    .line 674
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$8;->val$h:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1
    return-void
.end method
