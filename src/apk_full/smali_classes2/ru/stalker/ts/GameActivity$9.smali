.class Lru/stalker/ts/GameActivity$9;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/ts/HelpCall$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/GameActivity;->makeHelp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/ts/GameActivity;)V
    .locals 0

    .line 802
    iput-object p1, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$quickSave$0()V
    .locals 1

    const/16 v0, 0x88

    .line 840
    invoke-static {v0}, Lru/stalker/ts/KeyBinds;->up(I)I

    move-result v0

    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    return-void
.end method


# virtual methods
.method public allowed()Z
    .locals 3

    .line 826
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {v0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "help_off"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public coopMode()I
    .locals 3

    .line 816
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {v0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 818
    :cond_0
    iget-object v1, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {v1}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ts/CoopApi;->mpMode(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v0, 0x3

    return v0

    .line 819
    :cond_1
    const-string v1, "host"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x2

    return v0
.end method

.method public goHelp(Lorg/json/JSONObject;)V
    .locals 3

    .line 844
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    const-class v2, Lru/stalker/ts/LauncherActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x34000000

    .line 845
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 846
    const-string v1, "help_room"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 847
    iget-object p1, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {p1, v0}, Lru/stalker/ts/GameActivity;->startActivity(Landroid/content/Intent;)V

    .line 848
    iget-object p1, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {p1}, Lru/stalker/ts/GameActivity;->finish()V

    return-void
.end method

.method public guests()I
    .locals 1

    .line 822
    sget v0, Lru/stalker/ts/GameActivity;->coopGuests:I

    return v0
.end method

.method public level()Ljava/lang/String;
    .locals 1

    .line 833
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetperfFile(Lru/stalker/ts/GameActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$smlevelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public openSquad(Lorg/json/JSONObject;)V
    .locals 1

    .line 835
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0, p1}, Lru/stalker/ts/GameActivity;->-$$Nest$mopenSquadLive(Lru/stalker/ts/GameActivity;Lorg/json/JSONObject;)V

    return-void
.end method

.method public quickSave()V
    .locals 4

    const/16 v0, 0x88

    .line 838
    invoke-static {v0}, Lru/stalker/ts/KeyBinds;->down(I)I

    move-result v0

    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    .line 839
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lru/stalker/ts/GameActivity$9$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lru/stalker/ts/GameActivity$9$$ExternalSyntheticLambda0;-><init>()V

    const-wide/16 v2, 0x5a

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public roomId()Ljava/lang/String;
    .locals 2

    .line 824
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {v0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_room"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public squadMode()Ljava/lang/String;
    .locals 2

    .line 829
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-virtual {v0}, Lru/stalker/ts/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "help_mode"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 830
    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public visibleNow()Z
    .locals 3

    .line 804
    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TouchControls;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/ts/GameActivity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isCutscene()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/GameActivity$9;->this$0:Lru/stalker/ts/GameActivity;

    invoke-static {v0}, Lru/stalker/ts/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/ts/GameActivity;)Lru/stalker/ts/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->isUiMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 808
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/ts/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_1

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_1
    :goto_0
    return v1
.end method
