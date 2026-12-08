.class Lru/stalker/anomaly/TouchControls$8;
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

    .line 3612
    iput-object p1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x1

    .line 3615
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeCursorVisible()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    .line 3616
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/anomaly/TouchControls;)Z

    move-result v2

    if-eq v1, v2, :cond_0

    .line 3617
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v2}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 3618
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputuiMode(Lru/stalker/anomaly/TouchControls;Z)V

    .line 3619
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v2}, Lru/stalker/anomaly/TouchControls;->closePopup()V

    .line 3620
    iget-object v2, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v2}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    :cond_0
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 3623
    :try_start_1
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeCursorRelative()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    :cond_1
    move v3, v2

    .line 3624
    :goto_1
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetuiRelative(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-eq v3, v4, :cond_2

    .line 3625
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v4}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 3626
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputuiRelative(Lru/stalker/anomaly/TouchControls;Z)V

    :cond_2
    const/4 v3, 0x2

    if-nez v1, :cond_3

    .line 3629
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetediting(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 3631
    :try_start_2
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move v4, v3

    :goto_2
    and-int/2addr v4, v3

    if-nez v4, :cond_3

    move v4, v0

    goto :goto_3

    :cond_3
    move v4, v2

    .line 3634
    :goto_3
    iget-object v5, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v5}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetloading(Lru/stalker/anomaly/TouchControls;)Z

    move-result v5

    if-eq v4, v5, :cond_4

    .line 3635
    iget-object v5, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v5}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    .line 3636
    iget-object v5, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v5, v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputloading(Lru/stalker/anomaly/TouchControls;Z)V

    .line 3637
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v4}, Lru/stalker/anomaly/TouchControls;->closePopup()V

    .line 3638
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v4}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3640
    :cond_4
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetlistsSent(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$msendItemLists(Lru/stalker/anomaly/TouchControls;)V

    .line 3641
    :cond_5
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetassistSent(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v4}, Lru/stalker/anomaly/TouchControls;->applyAimSettings()V

    :cond_6
    if-eqz v1, :cond_8

    .line 3645
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetediting(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 3647
    :try_start_3
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move v4, v0

    :goto_4
    and-int/lit8 v5, v4, 0x1

    if-nez v5, :cond_7

    and-int/2addr v3, v4

    if-nez v3, :cond_8

    :cond_7
    move v3, v0

    goto :goto_5

    :cond_8
    move v3, v2

    .line 3650
    :goto_5
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetuiMainMenu(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-eq v3, v4, :cond_9

    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputuiMainMenu(Lru/stalker/anomaly/TouchControls;Z)V

    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3652
    :cond_9
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetfirstLoadDone(Lru/stalker/anomaly/TouchControls;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 3654
    :try_start_4
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v3
    :try_end_4
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_6

    :catch_0
    move v3, v2

    :goto_6
    and-int/lit8 v3, v3, 0x3

    if-nez v3, :cond_b

    .line 3655
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-object v5, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v5}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetfirstLoadAt(Lru/stalker/anomaly/TouchControls;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x3a980

    cmp-long v3, v3, v5

    if-lez v3, :cond_a

    goto :goto_8

    .line 3660
    :cond_a
    :try_start_5
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeStartupStage()I

    move-result v3
    :try_end_5
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_7

    :catch_1
    move v3, v2

    .line 3661
    :goto_7
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetfirstLoadStage(Lru/stalker/anomaly/TouchControls;)I

    move-result v4

    if-eq v3, v4, :cond_c

    .line 3662
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputfirstLoadStage(Lru/stalker/anomaly/TouchControls;I)V

    .line 3663
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    goto :goto_9

    .line 3656
    :cond_b
    :goto_8
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3, v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputfirstLoadDone(Lru/stalker/anomaly/TouchControls;Z)V

    .line 3657
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    :cond_c
    :goto_9
    if-nez v1, :cond_e

    .line 3667
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mupdateCounts(Lru/stalker/anomaly/TouchControls;)Z

    move-result v3

    if-eqz v3, :cond_e

    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/anomaly/TouchControls;)Lru/stalker/anomaly/TouchControls$Btn;

    move-result-object v3

    if-eqz v3, :cond_d

    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/anomaly/TouchControls;)V

    :cond_d
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    :cond_e
    if-nez v1, :cond_f

    .line 3668
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mupdateSlots(Lru/stalker/anomaly/TouchControls;)Z

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    :cond_f
    if-nez v1, :cond_19

    .line 3671
    :try_start_6
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeWeaponGL()I

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_a

    :catchall_4
    move v1, v2

    :goto_a
    and-int/lit8 v3, v1, 0x3

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_10

    move v1, v0

    goto :goto_b

    :cond_10
    move v1, v2

    .line 3674
    :goto_b
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/anomaly/TouchControls;)I

    move-result v4

    if-ne v3, v4, :cond_11

    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetweaponAltSight(Lru/stalker/anomaly/TouchControls;)Z

    move-result v4

    if-eq v1, v4, :cond_16

    .line 3675
    :cond_11
    iget-object v4, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v4, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputweaponGL(Lru/stalker/anomaly/TouchControls;I)V

    .line 3676
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3, v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputweaponAltSight(Lru/stalker/anomaly/TouchControls;Z)V

    .line 3677
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    const-string v3, "wpn_func"

    invoke-static {v1, v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mbyId(Lru/stalker/anomaly/TouchControls;Ljava/lang/String;)Lru/stalker/anomaly/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 3679
    iget-object v3, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetweaponAltSight(Lru/stalker/anomaly/TouchControls;)Z

    move-result v3

    if-eqz v3, :cond_12

    const-string v3, "\u041f\u0420\u0418\u0426\u0415\u041b 2"

    goto :goto_c

    :cond_12
    const-string v3, "\u041f\u041e\u0414\u0421\u0422\u0412\u041e\u041b"

    :goto_c
    iput-object v3, v1, Lru/stalker/anomaly/TouchControls$Btn;->label:Ljava/lang/String;

    .line 3680
    :cond_13
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetpopup(Lru/stalker/anomaly/TouchControls;)Lru/stalker/anomaly/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mlayoutPopup(Lru/stalker/anomaly/TouchControls;)V

    .line 3681
    :cond_14
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/anomaly/TouchControls;)Lru/stalker/anomaly/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_15

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/anomaly/TouchControls;)V

    .line 3682
    :cond_15
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3684
    :cond_16
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$msyncAim(Lru/stalker/anomaly/TouchControls;)V

    .line 3685
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$msyncSprint(Lru/stalker/anomaly/TouchControls;)V

    .line 3686
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$msyncFly(Lru/stalker/anomaly/TouchControls;)V

    .line 3687
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mupdateHud(Lru/stalker/anomaly/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgettac(Lru/stalker/anomaly/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3688
    :cond_17
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mupdateSaw(Lru/stalker/anomaly/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3689
    :cond_18
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetsaw(Lru/stalker/anomaly/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_19

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$mfuelPct(Lru/stalker/anomaly/TouchControls;)I

    move-result v1

    const/16 v3, 0x14

    if-gt v1, v3, :cond_19

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v1}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3691
    :cond_19
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 3692
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetpadCheck(Lru/stalker/anomaly/TouchControls;)J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-lez v1, :cond_1d

    .line 3693
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    const-wide/16 v5, 0x3e8

    add-long/2addr v3, v5

    invoke-static {v1, v3, v4}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputpadCheck(Lru/stalker/anomaly/TouchControls;J)V

    .line 3694
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetpadForce(Lru/stalker/anomaly/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_1b

    invoke-static {}, Lru/stalker/anomaly/TouchControls;->gamepadConnected()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_d

    :cond_1a
    move v0, v2

    .line 3695
    :cond_1b
    :goto_d
    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgetpadConnected(Lru/stalker/anomaly/TouchControls;)Z

    move-result v1

    if-eq v0, v1, :cond_1d

    iget-object v1, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v1, v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fputpadConnected(Lru/stalker/anomaly/TouchControls;Z)V

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->releaseAll()V

    :cond_1c
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->invalidate()V

    .line 3697
    :cond_1d
    iget-object v0, p0, Lru/stalker/anomaly/TouchControls$8;->this$0:Lru/stalker/anomaly/TouchControls;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->-$$Nest$fgeth(Lru/stalker/anomaly/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
