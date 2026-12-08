.class Lru/stalker/ns/TouchControls$8;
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

    .line 3105
    iput-object p1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v0, 0x1

    .line 3108
    :try_start_0
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeCursorVisible()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move v1, v0

    .line 3109
    :goto_0
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetuiMode(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-eq v1, v2, :cond_0

    .line 3110
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->releaseAll()V

    .line 3111
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fputuiMode(Lru/stalker/ns/TouchControls;Z)V

    .line 3112
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->closePopup()V

    .line 3113
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 3118
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetediting(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 3120
    :try_start_1
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeMenuState()I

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

    .line 3123
    :goto_2
    iget-object v5, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v5}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetloading(Lru/stalker/ns/TouchControls;)Z

    move-result v5

    if-eq v4, v5, :cond_2

    .line 3124
    iget-object v5, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v5}, Lru/stalker/ns/TouchControls;->releaseAll()V

    .line 3125
    iget-object v5, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v5, v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fputloading(Lru/stalker/ns/TouchControls;Z)V

    .line 3126
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v4}, Lru/stalker/ns/TouchControls;->closePopup()V

    .line 3127
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v4}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 3129
    :cond_2
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetlistsSent(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$msendItemLists(Lru/stalker/ns/TouchControls;)V

    .line 3130
    :cond_3
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetassistSent(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v4}, Lru/stalker/ns/TouchControls;->applyAimSettings()V

    :cond_4
    if-eqz v1, :cond_6

    .line 3134
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetediting(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 3136
    :try_start_2
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeMenuState()I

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

    .line 3139
    :goto_4
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetuiMainMenu(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_7

    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fputuiMainMenu(Lru/stalker/ns/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 3141
    :cond_7
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetfirstLoadDone(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_9

    const/4 v2, 0x3

    .line 3143
    :try_start_3
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeMenuState()I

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

    .line 3144
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetfirstLoadAt(Lru/stalker/ns/TouchControls;)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x3a980

    cmp-long v2, v4, v6

    if-lez v2, :cond_9

    :cond_8
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2, v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fputfirstLoadDone(Lru/stalker/ns/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    :cond_9
    if-eqz v1, :cond_a

    .line 3149
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetediting(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 3151
    :try_start_4
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeMenuState()I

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

    .line 3154
    :goto_7
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetbackLeft(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_b

    .line 3155
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fputbackLeft(Lru/stalker/ns/TouchControls;Z)V

    .line 3156
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$mplaceBack(Lru/stalker/ns/TouchControls;)V

    .line 3157
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 3159
    :cond_b
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetmp(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_d

    if-nez v1, :cond_d

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetediting(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 3161
    :try_start_5
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeMenuState()I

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

    .line 3163
    :goto_9
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetmpVote(Lru/stalker/ns/TouchControls;)Z

    move-result v4

    if-eq v2, v4, :cond_d

    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4, v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fputmpVote(Lru/stalker/ns/TouchControls;Z)V

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    :cond_d
    if-nez v1, :cond_f

    .line 3165
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$mupdateCounts(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_f

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/ns/TouchControls;)Lru/stalker/ns/TouchControls$Btn;

    move-result-object v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/ns/TouchControls;)V

    :cond_e
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    :cond_f
    if-nez v1, :cond_10

    .line 3166
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$mupdateSlots(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v2}, Lru/stalker/ns/TouchControls;->invalidate()V

    :cond_10
    if-nez v1, :cond_14

    .line 3169
    :try_start_6
    invoke-static {}, Lru/stalker/ns/GameActivity;->nativeWeaponGL()I

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_a

    :catchall_6
    move v1, v3

    .line 3170
    :goto_a
    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetweaponGL(Lru/stalker/ns/TouchControls;)I

    move-result v2

    if-eq v1, v2, :cond_13

    iget-object v2, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2, v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fputweaponGL(Lru/stalker/ns/TouchControls;I)V

    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetpopup(Lru/stalker/ns/TouchControls;)Lru/stalker/ns/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$mlayoutPopup(Lru/stalker/ns/TouchControls;)V

    :cond_11
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetwheel(Lru/stalker/ns/TouchControls;)Lru/stalker/ns/TouchControls$Btn;

    move-result-object v1

    if-eqz v1, :cond_12

    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$mlayoutWheel(Lru/stalker/ns/TouchControls;)V

    :cond_12
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v1}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 3171
    :cond_13
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$msyncAim(Lru/stalker/ns/TouchControls;)V

    .line 3172
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$msyncSprint(Lru/stalker/ns/TouchControls;)V

    .line 3173
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$msyncFly(Lru/stalker/ns/TouchControls;)V

    .line 3174
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$mupdateHud(Lru/stalker/ns/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgettac(Lru/stalker/ns/TouchControls;)Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v1}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 3176
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 3177
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetpadCheck(Lru/stalker/ns/TouchControls;)J

    move-result-wide v4

    cmp-long v4, v1, v4

    if-lez v4, :cond_18

    .line 3178
    iget-object v4, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    const-wide/16 v5, 0x3e8

    add-long/2addr v1, v5

    invoke-static {v4, v1, v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fputpadCheck(Lru/stalker/ns/TouchControls;J)V

    .line 3179
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetpadForce(Lru/stalker/ns/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-static {}, Lru/stalker/ns/TouchControls;->gamepadConnected()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_b

    :cond_15
    move v0, v3

    .line 3180
    :cond_16
    :goto_b
    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetpadConnected(Lru/stalker/ns/TouchControls;)Z

    move-result v1

    if-eq v0, v1, :cond_18

    iget-object v1, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1, v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fputpadConnected(Lru/stalker/ns/TouchControls;Z)V

    if-eqz v0, :cond_17

    iget-object v0, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v0}, Lru/stalker/ns/TouchControls;->releaseAll()V

    :cond_17
    iget-object v0, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-virtual {v0}, Lru/stalker/ns/TouchControls;->invalidate()V

    .line 3182
    :cond_18
    iget-object v0, p0, Lru/stalker/ns/TouchControls$8;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgeth(Lru/stalker/ns/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
