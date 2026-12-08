.class Lru/stalker/cop/TouchControls$8;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/cop/TouchControls;)V
    .locals 0

    .line 3071
    iput-object p1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x1

    .line 3074
    :try_start_0
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeCursorVisible()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    .line 3075
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/cop/TouchControls;)Z

    move-result v2

    if-eq v1, v2, :cond_0

    .line 3076
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->releaseAll()V

    .line 3077
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fputuiMode(Lru/stalker/cop/TouchControls;Z)V

    .line 3078
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->closePopup()V

    .line 3079
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->invalidate()V

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_3

    .line 3082
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetediting(Lru/stalker/cop/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 3084
    :try_start_1
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move v4, v2

    :goto_1
    and-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_1

    move v5, v0

    goto :goto_2

    :cond_1
    move v5, v3

    :goto_2
    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_2

    move v4, v0

    goto :goto_3

    :cond_2
    move v4, v3

    .line 3087
    :goto_3
    iget-object v6, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v6}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetmpVote(Lru/stalker/cop/TouchControls;)Z

    move-result v6

    if-eq v4, v6, :cond_4

    iget-object v6, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v6, v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fputmpVote(Lru/stalker/cop/TouchControls;Z)V

    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cop/TouchControls;->invalidate()V

    goto :goto_4

    :cond_3
    move v5, v3

    .line 3089
    :cond_4
    :goto_4
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetloading(Lru/stalker/cop/TouchControls;)Z

    move-result v4

    if-eq v5, v4, :cond_5

    .line 3090
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cop/TouchControls;->releaseAll()V

    .line 3091
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4, v5}, Lru/stalker/cop/TouchControls;->-$$Nest$fputloading(Lru/stalker/cop/TouchControls;Z)V

    .line 3092
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cop/TouchControls;->closePopup()V

    .line 3093
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cop/TouchControls;->invalidate()V

    .line 3095
    :cond_5
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetlistsSent(Lru/stalker/cop/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$msendItemLists(Lru/stalker/cop/TouchControls;)V

    .line 3096
    :cond_6
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetassistSent(Lru/stalker/cop/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_7

    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cop/TouchControls;->applyAimSettings()V

    :cond_7
    if-eqz v1, :cond_9

    .line 3100
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetediting(Lru/stalker/cop/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 3102
    :try_start_2
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_2
    move v4, v0

    :goto_5
    and-int/lit8 v5, v4, 0x1

    if-nez v5, :cond_8

    and-int/2addr v2, v4

    if-nez v2, :cond_9

    :cond_8
    move v2, v0

    goto :goto_6

    :cond_9
    move v2, v3

    .line 3105
    :goto_6
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetuiMainMenu(Lru/stalker/cop/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_a

    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fputuiMainMenu(Lru/stalker/cop/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->invalidate()V

    .line 3107
    :cond_a
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetfirstLoadDone(Lru/stalker/cop/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_c

    const/4 v2, 0x3

    .line 3109
    :try_start_3
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_7

    :catchall_3
    move v4, v2

    :goto_7
    if-nez v1, :cond_b

    and-int/2addr v2, v4

    if-nez v2, :cond_b

    .line 3110
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetfirstLoadAt(Lru/stalker/cop/TouchControls;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x3a980

    cmp-long v2, v4, v6

    if-lez v2, :cond_c

    :cond_b
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2, v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fputfirstLoadDone(Lru/stalker/cop/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->invalidate()V

    :cond_c
    if-nez v1, :cond_e

    .line 3112
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$mupdateCounts(Lru/stalker/cop/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/cop/TouchControls;)Lru/stalker/cop/TouchControls$Btn;

    move-result-object v2

    if-eqz v2, :cond_d

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/cop/TouchControls;)V

    :cond_d
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->invalidate()V

    :cond_e
    if-nez v1, :cond_f

    .line 3113
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$mupdateSlots(Lru/stalker/cop/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cop/TouchControls;->invalidate()V

    :cond_f
    if-nez v1, :cond_14

    .line 3116
    :try_start_4
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeWeaponGL()I

    move-result v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_8

    :catchall_4
    move v1, v3

    .line 3117
    :goto_8
    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/cop/TouchControls;)I

    move-result v2

    if-eq v1, v2, :cond_12

    iget-object v2, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fputweaponGL(Lru/stalker/cop/TouchControls;I)V

    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetpopup(Lru/stalker/cop/TouchControls;)Lru/stalker/cop/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_10

    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$mlayoutPopup(Lru/stalker/cop/TouchControls;)V

    :cond_10
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/cop/TouchControls;)Lru/stalker/cop/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/cop/TouchControls;)V

    :cond_11
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v1}, Lru/stalker/cop/TouchControls;->invalidate()V

    .line 3118
    :cond_12
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$msyncAim(Lru/stalker/cop/TouchControls;)V

    .line 3119
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$msyncSprint(Lru/stalker/cop/TouchControls;)V

    .line 3120
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$msyncFly(Lru/stalker/cop/TouchControls;)V

    .line 3121
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$mupdateHud(Lru/stalker/cop/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fgettac(Lru/stalker/cop/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetgs(Lru/stalker/cop/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v1}, Lru/stalker/cop/TouchControls;->invalidate()V

    .line 3123
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 3124
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v4}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetpadCheck(Lru/stalker/cop/TouchControls;)J

    move-result-wide v4

    cmp-long v4, v1, v4

    if-lez v4, :cond_18

    .line 3125
    iget-object v4, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    const-wide/16 v5, 0x3e8

    add-long/2addr v1, v5

    invoke-static {v4, v1, v2}, Lru/stalker/cop/TouchControls;->-$$Nest$fputpadCheck(Lru/stalker/cop/TouchControls;J)V

    .line 3126
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetpadForce(Lru/stalker/cop/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-static {}, Lru/stalker/cop/TouchControls;->gamepadConnected()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_9

    :cond_15
    move v0, v3

    .line 3127
    :cond_16
    :goto_9
    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1}, Lru/stalker/cop/TouchControls;->-$$Nest$fgetpadConnected(Lru/stalker/cop/TouchControls;)Z

    move-result v1

    if-eq v0, v1, :cond_18

    iget-object v1, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v1, v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fputpadConnected(Lru/stalker/cop/TouchControls;Z)V

    if-eqz v0, :cond_17

    iget-object v0, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->releaseAll()V

    :cond_17
    iget-object v0, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->invalidate()V

    .line 3129
    :cond_18
    iget-object v0, p0, Lru/stalker/cop/TouchControls$8;->this$0:Lru/stalker/cop/TouchControls;

    invoke-static {v0}, Lru/stalker/cop/TouchControls;->-$$Nest$fgeth(Lru/stalker/cop/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
