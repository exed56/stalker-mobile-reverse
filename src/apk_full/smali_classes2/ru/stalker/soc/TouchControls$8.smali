.class Lru/stalker/soc/TouchControls$8;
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

    .line 3052
    iput-object p1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x1

    .line 3055
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeCursorVisible()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    .line 3056
    :goto_0
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-eq v1, v2, :cond_0

    .line 3057
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 3058
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fputuiMode(Lru/stalker/soc/TouchControls;Z)V

    .line 3059
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->closePopup()V

    .line 3060
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 3065
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetediting(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 3067
    :try_start_1
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move v4, v2

    :goto_1
    and-int/2addr v4, v2

    if-nez v4, :cond_1

    move v4, v0

    goto :goto_2

    :cond_1
    move v4, v3

    .line 3070
    :goto_2
    iget-object v5, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v5}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetloading(Lru/stalker/soc/TouchControls;)Z

    move-result v5

    if-eq v4, v5, :cond_2

    .line 3071
    iget-object v5, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v5}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 3072
    iget-object v5, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v5, v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fputloading(Lru/stalker/soc/TouchControls;Z)V

    .line 3073
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v4}, Lru/stalker/soc/TouchControls;->closePopup()V

    .line 3074
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v4}, Lru/stalker/soc/TouchControls;->invalidate()V

    .line 3076
    :cond_2
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetlistsSent(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$msendItemLists(Lru/stalker/soc/TouchControls;)V

    .line 3077
    :cond_3
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetassistSent(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v4}, Lru/stalker/soc/TouchControls;->applyAimSettings()V

    :cond_4
    if-eqz v1, :cond_6

    .line 3081
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetediting(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 3083
    :try_start_2
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move v4, v0

    :goto_3
    and-int/lit8 v5, v4, 0x1

    if-nez v5, :cond_5

    and-int/2addr v2, v4

    if-nez v2, :cond_6

    :cond_5
    move v2, v0

    goto :goto_4

    :cond_6
    move v2, v3

    .line 3086
    :goto_4
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetuiMainMenu(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_7

    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fputuiMainMenu(Lru/stalker/soc/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    .line 3088
    :cond_7
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetfirstLoadDone(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_9

    const/4 v2, 0x3

    .line 3090
    :try_start_3
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_5

    :catchall_3
    move v4, v2

    :goto_5
    if-nez v1, :cond_8

    and-int/2addr v2, v4

    if-nez v2, :cond_8

    .line 3091
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetfirstLoadAt(Lru/stalker/soc/TouchControls;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x3a980

    cmp-long v2, v4, v6

    if-lez v2, :cond_9

    :cond_8
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2, v0}, Lru/stalker/soc/TouchControls;->-$$Nest$fputfirstLoadDone(Lru/stalker/soc/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    :cond_9
    if-eqz v1, :cond_a

    .line 3096
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetediting(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 3098
    :try_start_4
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_6

    :catchall_4
    move v2, v3

    :goto_6
    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_a

    move v2, v0

    goto :goto_7

    :cond_a
    move v2, v3

    .line 3101
    :goto_7
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetbackLeft(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_b

    .line 3102
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fputbackLeft(Lru/stalker/soc/TouchControls;Z)V

    .line 3103
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$mplaceBack(Lru/stalker/soc/TouchControls;)V

    .line 3104
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    .line 3106
    :cond_b
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetmp(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_d

    if-nez v1, :cond_d

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetediting(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 3108
    :try_start_5
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_8

    :catchall_5
    move v2, v3

    :goto_8
    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_c

    move v2, v0

    goto :goto_9

    :cond_c
    move v2, v3

    .line 3110
    :goto_9
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetmpVote(Lru/stalker/soc/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_d

    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fputmpVote(Lru/stalker/soc/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    :cond_d
    if-nez v1, :cond_f

    .line 3112
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$mupdateCounts(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/soc/TouchControls;)Lru/stalker/soc/TouchControls$Btn;

    move-result-object v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/soc/TouchControls;)V

    :cond_e
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    :cond_f
    if-nez v1, :cond_10

    .line 3113
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$mupdateSlots(Lru/stalker/soc/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v2}, Lru/stalker/soc/TouchControls;->invalidate()V

    :cond_10
    if-nez v1, :cond_14

    .line 3116
    :try_start_6
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeWeaponGL()I

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_a

    :catchall_6
    move v1, v3

    .line 3117
    :goto_a
    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/soc/TouchControls;)I

    move-result v2

    if-eq v1, v2, :cond_13

    iget-object v2, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fputweaponGL(Lru/stalker/soc/TouchControls;I)V

    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetpopup(Lru/stalker/soc/TouchControls;)Lru/stalker/soc/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$mlayoutPopup(Lru/stalker/soc/TouchControls;)V

    :cond_11
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/soc/TouchControls;)Lru/stalker/soc/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_12

    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/soc/TouchControls;)V

    :cond_12
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v1}, Lru/stalker/soc/TouchControls;->invalidate()V

    .line 3118
    :cond_13
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$msyncAim(Lru/stalker/soc/TouchControls;)V

    .line 3119
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$msyncSprint(Lru/stalker/soc/TouchControls;)V

    .line 3120
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$msyncFly(Lru/stalker/soc/TouchControls;)V

    .line 3121
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$mupdateHud(Lru/stalker/soc/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fgettac(Lru/stalker/soc/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v1}, Lru/stalker/soc/TouchControls;->invalidate()V

    .line 3123
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 3124
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v4}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetpadCheck(Lru/stalker/soc/TouchControls;)J

    move-result-wide v4

    cmp-long v4, v1, v4

    if-lez v4, :cond_18

    .line 3125
    iget-object v4, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    const-wide/16 v5, 0x3e8

    add-long/2addr v1, v5

    invoke-static {v4, v1, v2}, Lru/stalker/soc/TouchControls;->-$$Nest$fputpadCheck(Lru/stalker/soc/TouchControls;J)V

    .line 3126
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetpadForce(Lru/stalker/soc/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-static {}, Lru/stalker/soc/TouchControls;->gamepadConnected()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_b

    :cond_15
    move v0, v3

    .line 3127
    :cond_16
    :goto_b
    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1}, Lru/stalker/soc/TouchControls;->-$$Nest$fgetpadConnected(Lru/stalker/soc/TouchControls;)Z

    move-result v1

    if-eq v0, v1, :cond_18

    iget-object v1, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v1, v0}, Lru/stalker/soc/TouchControls;->-$$Nest$fputpadConnected(Lru/stalker/soc/TouchControls;Z)V

    if-eqz v0, :cond_17

    iget-object v0, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->releaseAll()V

    :cond_17
    iget-object v0, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->invalidate()V

    .line 3129
    :cond_18
    iget-object v0, p0, Lru/stalker/soc/TouchControls$8;->this$0:Lru/stalker/soc/TouchControls;

    invoke-static {v0}, Lru/stalker/soc/TouchControls;->-$$Nest$fgeth(Lru/stalker/soc/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
