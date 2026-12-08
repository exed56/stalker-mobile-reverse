.class Lru/stalker/cop/GameActivity$5;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Lru/stalker/cop/ControlsPanel$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$editLayout$0(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 406
    invoke-static {p0}, Lru/stalker/cop/GameActivity;->-$$Nest$mopenControlsPanel(Lru/stalker/cop/GameActivity;)V

    return-void
.end method


# virtual methods
.method public close(Z)V
    .locals 1

    .line 411
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$mcloseControlsPanel(Lru/stalker/cop/GameActivity;)V

    if-eqz p1, :cond_0

    .line 412
    iget-object p1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {p1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {p1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object p1

    invoke-virtual {p1}, Lru/stalker/cop/TouchControls;->tapEscape()V

    :cond_0
    return-void
.end method

.method public editLayout(Z)V
    .locals 3

    .line 403
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$mcloseControlsPanel(Lru/stalker/cop/GameActivity;)V

    .line 404
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 405
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlastFrame(Lru/stalker/cop/GameActivity;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cop/TouchControls;->setEditBackdrop(Landroid/graphics/Bitmap;)V

    .line 406
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    new-instance v2, Lru/stalker/cop/GameActivity$5$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lru/stalker/cop/GameActivity$5$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/GameActivity;)V

    invoke-virtual {v0, v2}, Lru/stalker/cop/TouchControls;->setOnEditEnd(Ljava/lang/Runnable;)V

    .line 407
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->startEdit()V

    if-eqz p1, :cond_1

    .line 408
    iget-object p1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {p1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lru/stalker/cop/TouchControls;->openSheet(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public gamepad()V
    .locals 4

    .line 420
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    const-class v3, Lru/stalker/cop/GamepadActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/GameActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public hideUi()V
    .locals 4

    const/4 v0, 0x1

    .line 415
    invoke-virtual {p0, v0}, Lru/stalker/cop/GameActivity$5;->close(Z)V

    .line 416
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetstartShot(Lru/stalker/cop/GameActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 417
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetstartShot(Lru/stalker/cop/GameActivity;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public schemeChanged()V
    .locals 1

    .line 390
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$mmakeControls(Lru/stalker/cop/GameActivity;)V

    return-void
.end method

.method public settingsChanged()V
    .locals 6

    .line 393
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    const-string v1, "launcher_cop"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/GameActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 394
    iget-object v1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-virtual {v1}, Lru/stalker/cop/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 395
    const-string v2, "look_sens"

    const/16 v3, 0x64

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 396
    const-string v2, "btn_scale"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v5

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    const/16 v2, 0x37

    .line 397
    const-string v3, "btn_alpha"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v5

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 398
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->lookSmooth(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v5

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v2

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->nativeSetLookSmooth(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 399
    :catchall_0
    :try_start_1
    const-string v1, "third_person"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->nativeSetView(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 400
    :catchall_1
    iget-object v0, p0, Lru/stalker/cop/GameActivity$5;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$mmakeControls(Lru/stalker/cop/GameActivity;)V

    return-void
.end method
