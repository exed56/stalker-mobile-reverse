.class public Lru/stalker/anomaly/ControlsActivity;
.super Landroid/app/Activity;
.source "ControlsActivity.java"


# static fields
.field static final EXTRA_EDIT:Ljava/lang/String; = "edit"

.field static final EXTRA_SHEET:Ljava/lang/String; = "sheet"

.field static final EXTRA_TAB:Ljava/lang/String; = "tab"

.field private static final GAME_TITLE:Ljava/lang/String; = "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f"


# instance fields
.field private controls:Lru/stalker/anomaly/TouchControls;

.field private directEdit:Z

.field private panel:Lru/stalker/anomaly/ControlsPanel;

.field private root:Landroid/widget/FrameLayout;


# direct methods
.method static bridge synthetic -$$Nest$mstartEditor(Lru/stalker/anomaly/ControlsActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsActivity;->startEditor(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private hideBars()V
    .locals 2

    .line 81
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 82
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 83
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 85
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 86
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private showPanel(I)V
    .locals 6

    .line 50
    iget-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/ControlsActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    :cond_0
    if-ltz p1, :cond_1

    .line 51
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ControlsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ctrl_panel_tab"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 52
    :cond_1
    new-instance v0, Lru/stalker/anomaly/ControlsPanel;

    new-instance v2, Lru/stalker/anomaly/ControlsActivity$1;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/ControlsActivity$1;-><init>(Lru/stalker/anomaly/ControlsActivity;)V

    const-string v4, "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f"

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ControlsPanel$Host;Landroid/graphics/Bitmap;Ljava/lang/String;Z)V

    iput-object v0, v1, Lru/stalker/anomaly/ControlsActivity;->panel:Lru/stalker/anomaly/ControlsPanel;

    .line 59
    iget-object p1, v1, Lru/stalker/anomaly/ControlsActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private startEditor(Z)V
    .locals 7

    .line 64
    iget-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->panel:Lru/stalker/anomaly/ControlsPanel;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/ControlsActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->panel:Lru/stalker/anomaly/ControlsPanel;

    .line 65
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/ControlsActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 66
    :cond_1
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ControlsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 67
    new-instance v1, Lru/stalker/anomaly/TouchControls;

    const-string v2, "look_sens"

    const/16 v3, 0x64

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    const-string v5, "btn_scale"

    .line 68
    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    const-string v5, "btn_alpha"

    const/16 v6, 0x37

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float v5, v0, v4

    const/4 v6, 0x0

    move v4, v3

    move v3, v2

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/TouchControls;-><init>(Landroid/content/Context;FFFZ)V

    iput-object v1, v2, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    .line 69
    new-instance v0, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ControlsActivity;)V

    invoke-virtual {v1, v0}, Lru/stalker/anomaly/TouchControls;->setOnEditEnd(Ljava/lang/Runnable;)V

    .line 70
    iget-object v0, v2, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v1, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ControlsActivity;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setOnOpenPanel(Ljava/lang/Runnable;)V

    .line 71
    iget-object v0, v2, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v1, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ControlsActivity;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setOnSchemeChange(Ljava/lang/Runnable;)V

    .line 72
    iget-object v0, v2, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-static {p0}, Lru/stalker/anomaly/ControlsPanel;->gameFrame(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->setEditBackdrop(Landroid/graphics/Bitmap;)V

    .line 73
    iget-object v0, v2, Lru/stalker/anomaly/ControlsActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, v2, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    iget-object v0, v2, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    new-instance v1, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ControlsActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/ControlsActivity;Z)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method synthetic lambda$startEditor$0$ru-stalker-anomaly-ControlsActivity()V
    .locals 1

    .line 69
    iget-boolean v0, p0, Lru/stalker/anomaly/ControlsActivity;->directEdit:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->finish()V

    return-void

    :cond_0
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsActivity;->showPanel(I)V

    return-void
.end method

.method synthetic lambda$startEditor$1$ru-stalker-anomaly-ControlsActivity()V
    .locals 1

    .line 0
    const/4 v0, -0x1

    .line 70
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsActivity;->showPanel(I)V

    return-void
.end method

.method synthetic lambda$startEditor$2$ru-stalker-anomaly-ControlsActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsActivity;->startEditor(Z)V

    return-void
.end method

.method synthetic lambda$startEditor$3$ru-stalker-anomaly-ControlsActivity(Z)V
    .locals 1

    .line 75
    iget-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->startEdit()V

    if-eqz p1, :cond_0

    .line 76
    iget-object p1, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/TouchControls;->openSheet(Z)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 99
    iget-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/ControlsActivity;->controls:Lru/stalker/anomaly/TouchControls;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/TouchControls;->endEdit(Z)V

    return-void

    .line 100
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 23
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    const/4 v1, 0x1

    if-lt p1, v0, :cond_1

    .line 24
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    move v0, v1

    .line 27
    :goto_0
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 28
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 30
    :cond_1
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v0, -0xf4f4f6    # -1.8482E38f

    .line 31
    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 32
    iput-object p1, p0, Lru/stalker/anomaly/ControlsActivity;->root:Landroid/widget/FrameLayout;

    .line 33
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ControlsActivity;->setContentView(Landroid/view/View;)V

    .line 34
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->init(Landroid/content/Context;)V

    .line 35
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/Lang;->watch(Landroid/view/View;)V

    .line 36
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsActivity;->hideBars()V

    .line 37
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "sheet"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "edit"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :cond_3
    :goto_1
    iput-boolean v1, p0, Lru/stalker/anomaly/ControlsActivity;->directEdit:Z

    if-eqz v1, :cond_4

    .line 38
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsActivity;->startEditor(Z)V

    return-void

    .line 39
    :cond_4
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "tab"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsActivity;->showPanel(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 93
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 94
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsActivity;->hideBars()V

    :cond_0
    return-void
.end method
