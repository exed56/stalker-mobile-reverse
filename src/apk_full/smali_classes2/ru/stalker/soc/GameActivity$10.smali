.class Lru/stalker/soc/GameActivity$10;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/soc/HelpCall$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/GameActivity;->makeHelp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 876
    iput-object p1, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$quickSave$0()V
    .locals 1

    const/16 v0, 0x88

    .line 914
    invoke-static {v0}, Lru/stalker/soc/KeyBinds;->up(I)I

    move-result v0

    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    return-void
.end method


# virtual methods
.method public allowed()Z
    .locals 3

    .line 900
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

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

    .line 890
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_role"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 892
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v1}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "coop_mode"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/CoopApi;->mpMode(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v0, 0x3

    return v0

    .line 893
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

    .line 918
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    const-class v2, Lru/stalker/soc/LauncherActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x34000000

    .line 919
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 920
    const-string v1, "help_room"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 921
    iget-object p1, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {p1, v0}, Lru/stalker/soc/GameActivity;->startActivity(Landroid/content/Intent;)V

    .line 922
    iget-object p1, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {p1}, Lru/stalker/soc/GameActivity;->finish()V

    return-void
.end method

.method public guests()I
    .locals 1

    .line 896
    sget v0, Lru/stalker/soc/GameActivity;->coopGuests:I

    return v0
.end method

.method public level()Ljava/lang/String;
    .locals 1

    .line 907
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetperfFile(Lru/stalker/soc/GameActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$smlevelFromPerf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public openSquad(Lorg/json/JSONObject;)V
    .locals 1

    .line 909
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/GameActivity;->-$$Nest$mopenSquadLive(Lru/stalker/soc/GameActivity;Lorg/json/JSONObject;)V

    return-void
.end method

.method public quickSave()V
    .locals 4

    const/16 v0, 0x88

    .line 912
    invoke-static {v0}, Lru/stalker/soc/KeyBinds;->down(I)I

    move-result v0

    invoke-static {v0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    .line 913
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lru/stalker/soc/GameActivity$10$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lru/stalker/soc/GameActivity$10$$ExternalSyntheticLambda0;-><init>()V

    const-wide/16 v2, 0x5a

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public roomId()Ljava/lang/String;
    .locals 2

    .line 898
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "coop_room"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public squadMode()Ljava/lang/String;
    .locals 2

    .line 903
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-virtual {v0}, Lru/stalker/soc/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "help_mode"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 904
    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public visibleNow()Z
    .locals 3

    .line 878
    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/GameActivity$10;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isUiMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 882
    :cond_0
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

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
