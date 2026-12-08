.class Lru/stalker/cs/TouchControls$8;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/cs/TouchControls;)V
    .locals 0

    .line 2941
    iput-object p1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x1

    .line 2944
    :try_start_0
    invoke-static {}, Lru/stalker/cs/GameActivity;->nativeCursorVisible()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    .line 2945
    :goto_0
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/cs/TouchControls;)Z

    move-result v2

    if-eq v1, v2, :cond_0

    .line 2946
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->releaseAll()V

    .line 2947
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fputuiMode(Lru/stalker/cs/TouchControls;Z)V

    .line 2948
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->closePopup()V

    .line 2949
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->invalidate()V

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_3

    .line 2952
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetediting(Lru/stalker/cs/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 2954
    :try_start_1
    invoke-static {}, Lru/stalker/cs/GameActivity;->nativeMenuState()I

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

    .line 2957
    :goto_3
    iget-object v6, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v6}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetmpVote(Lru/stalker/cs/TouchControls;)Z

    move-result v6

    if-eq v4, v6, :cond_4

    iget-object v6, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v6, v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fputmpVote(Lru/stalker/cs/TouchControls;Z)V

    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cs/TouchControls;->invalidate()V

    goto :goto_4

    :cond_3
    move v5, v3

    .line 2959
    :cond_4
    :goto_4
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetloading(Lru/stalker/cs/TouchControls;)Z

    move-result v4

    if-eq v5, v4, :cond_5

    .line 2960
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cs/TouchControls;->releaseAll()V

    .line 2961
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4, v5}, Lru/stalker/cs/TouchControls;->-$$Nest$fputloading(Lru/stalker/cs/TouchControls;Z)V

    .line 2962
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cs/TouchControls;->closePopup()V

    .line 2963
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cs/TouchControls;->invalidate()V

    .line 2965
    :cond_5
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetlistsSent(Lru/stalker/cs/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$msendItemLists(Lru/stalker/cs/TouchControls;)V

    .line 2966
    :cond_6
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetassistSent(Lru/stalker/cs/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_7

    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v4}, Lru/stalker/cs/TouchControls;->applyAimSettings()V

    :cond_7
    if-eqz v1, :cond_9

    .line 2970
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetediting(Lru/stalker/cs/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 2972
    :try_start_2
    invoke-static {}, Lru/stalker/cs/GameActivity;->nativeMenuState()I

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

    .line 2975
    :goto_6
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetuiMainMenu(Lru/stalker/cs/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_a

    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fputuiMainMenu(Lru/stalker/cs/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->invalidate()V

    .line 2977
    :cond_a
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetfirstLoadDone(Lru/stalker/cs/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_c

    const/4 v2, 0x3

    .line 2979
    :try_start_3
    invoke-static {}, Lru/stalker/cs/GameActivity;->nativeMenuState()I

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

    .line 2980
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetfirstLoadAt(Lru/stalker/cs/TouchControls;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x3a980

    cmp-long v2, v4, v6

    if-lez v2, :cond_c

    :cond_b
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2, v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fputfirstLoadDone(Lru/stalker/cs/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->invalidate()V

    :cond_c
    if-nez v1, :cond_e

    .line 2982
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$mupdateCounts(Lru/stalker/cs/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/cs/TouchControls;)Lru/stalker/cs/TouchControls$Btn;

    move-result-object v2

    if-eqz v2, :cond_d

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/cs/TouchControls;)V

    :cond_d
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->invalidate()V

    :cond_e
    if-nez v1, :cond_f

    .line 2983
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$mupdateSlots(Lru/stalker/cs/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v2}, Lru/stalker/cs/TouchControls;->invalidate()V

    :cond_f
    if-nez v1, :cond_13

    .line 2986
    :try_start_4
    invoke-static {}, Lru/stalker/cs/GameActivity;->nativeWeaponGL()I

    move-result v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_8

    :catchall_4
    move v1, v3

    .line 2987
    :goto_8
    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/cs/TouchControls;)I

    move-result v2

    if-eq v1, v2, :cond_12

    iget-object v2, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fputweaponGL(Lru/stalker/cs/TouchControls;I)V

    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetpopup(Lru/stalker/cs/TouchControls;)Lru/stalker/cs/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_10

    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$mlayoutPopup(Lru/stalker/cs/TouchControls;)V

    :cond_10
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/cs/TouchControls;)Lru/stalker/cs/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/cs/TouchControls;)V

    :cond_11
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v1}, Lru/stalker/cs/TouchControls;->invalidate()V

    .line 2988
    :cond_12
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$msyncAim(Lru/stalker/cs/TouchControls;)V

    .line 2989
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$msyncSprint(Lru/stalker/cs/TouchControls;)V

    .line 2990
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$msyncFly(Lru/stalker/cs/TouchControls;)V

    .line 2991
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$mupdateHud(Lru/stalker/cs/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgettac(Lru/stalker/cs/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v1}, Lru/stalker/cs/TouchControls;->invalidate()V

    .line 2993
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 2994
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetpadCheck(Lru/stalker/cs/TouchControls;)J

    move-result-wide v4

    cmp-long v4, v1, v4

    if-lez v4, :cond_17

    .line 2995
    iget-object v4, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    const-wide/16 v5, 0x3e8

    add-long/2addr v1, v5

    invoke-static {v4, v1, v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fputpadCheck(Lru/stalker/cs/TouchControls;J)V

    .line 2996
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetpadForce(Lru/stalker/cs/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_15

    invoke-static {}, Lru/stalker/cs/TouchControls;->gamepadConnected()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_9

    :cond_14
    move v0, v3

    .line 2997
    :cond_15
    :goto_9
    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetpadConnected(Lru/stalker/cs/TouchControls;)Z

    move-result v1

    if-eq v0, v1, :cond_17

    iget-object v1, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1, v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fputpadConnected(Lru/stalker/cs/TouchControls;Z)V

    if-eqz v0, :cond_16

    iget-object v0, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cs/TouchControls;->releaseAll()V

    :cond_16
    iget-object v0, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cs/TouchControls;->invalidate()V

    .line 2999
    :cond_17
    iget-object v0, p0, Lru/stalker/cs/TouchControls$8;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fgeth(Lru/stalker/cs/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
