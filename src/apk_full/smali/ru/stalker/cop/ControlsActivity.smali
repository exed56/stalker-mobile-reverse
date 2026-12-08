.class public Lru/stalker/cop/ControlsActivity;
.super Landroid/app/Activity;
.source "ControlsActivity.java"


# static fields
.field static final EXTRA_EDIT:Ljava/lang/String; = "edit"

.field static final EXTRA_SHEET:Ljava/lang/String; = "sheet"

.field static final EXTRA_TAB:Ljava/lang/String; = "tab"

.field private static final GAME_TITLE:Ljava/lang/String; = "\u0417\u041e\u0412 \u041f\u0420\u0418\u041f\u042f\u0422\u0418"


# instance fields
.field private controls:Lru/stalker/cop/TouchControls;

.field private directEdit:Z

.field private panel:Lru/stalker/cop/ControlsPanel;

.field private previewScheme:I

.field private root:Landroid/widget/FrameLayout;


# direct methods
.method static bridge synthetic -$$Nest$mstartEditor(Lru/stalker/cop/ControlsActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/ControlsActivity;->startEditor(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, -0x1

    .line 48
    iput v0, p0, Lru/stalker/cop/ControlsActivity;->previewScheme:I

    return-void
.end method

.method private hideBars()V
    .locals 2

    .line 96
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 97
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 98
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 100
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 101
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$startEditor$4(Lru/stalker/cop/MedalToast;)V
    .locals 5

    .line 88
    const-string v0, "text"

    const-string v1, "title"

    const-string v2, "id"

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "firstblood"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "\u041f\u0435\u0440\u0432\u0430\u044f \u043a\u0440\u043e\u0432\u044c"

    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "\u041f\u0435\u0440\u0432\u043e\u0435 \u0443\u0431\u0438\u0439\u0441\u0442\u0432\u043e \u0432 \u0417\u043e\u043d\u0435"

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p0, v3}, Lru/stalker/cop/MedalToast;->add(Lorg/json/JSONObject;)V

    .line 89
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "hunter"

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "\u041e\u0445\u043e\u0442\u043d\u0438\u043a"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "100 \u0443\u0431\u0438\u0442\u044b\u0445 \u043c\u0443\u0442\u0430\u043d\u0442\u043e\u0432"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cop/MedalToast;->add(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private showPanel(I)V
    .locals 6

    .line 52
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    :cond_0
    if-ltz p1, :cond_1

    .line 53
    const-string v0, "launcher_cop"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/cop/ControlsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ctrl_panel_tab"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 54
    :cond_1
    new-instance v0, Lru/stalker/cop/ControlsPanel;

    new-instance v2, Lru/stalker/cop/ControlsActivity$1;

    invoke-direct {v2, p0}, Lru/stalker/cop/ControlsActivity$1;-><init>(Lru/stalker/cop/ControlsActivity;)V

    const-string v4, "\u0417\u041e\u0412 \u041f\u0420\u0418\u041f\u042f\u0422\u0418"

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/ControlsPanel;-><init>(Landroid/content/Context;Lru/stalker/cop/ControlsPanel$Host;Landroid/graphics/Bitmap;Ljava/lang/String;Z)V

    iput-object v0, v1, Lru/stalker/cop/ControlsActivity;->panel:Lru/stalker/cop/ControlsPanel;

    .line 61
    iget-object p1, v1, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private startEditor(Z)V
    .locals 9

    .line 66
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->panel:Lru/stalker/cop/ControlsPanel;

    if-eqz v0, :cond_0

    iget-object v2, p0, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lru/stalker/cop/ControlsActivity;->panel:Lru/stalker/cop/ControlsPanel;

    .line 67
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 68
    :cond_1
    const-string v0, "launcher_cop"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lru/stalker/cop/ControlsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 69
    iget v2, p0, Lru/stalker/cop/ControlsActivity;->previewScheme:I

    const/16 v3, 0x37

    const-string v4, "btn_alpha"

    const-string v5, "btn_scale"

    const-string v6, "look_sens"

    const/16 v7, 0x64

    const/high16 v8, 0x42c80000    # 100.0f

    if-ltz v2, :cond_2

    .line 70
    new-instance v2, Lru/stalker/cop/TouchControls;

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v8

    invoke-interface {v0, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v8

    .line 71
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v8

    move-object v0, v2

    move v2, v6

    iget v6, p0, Lru/stalker/cop/ControlsActivity;->previewScheme:I

    const/4 v7, 0x0

    move v3, v5

    const/4 v5, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/TouchControls;-><init>(Landroid/content/Context;FFFZIZ)V

    goto :goto_0

    .line 72
    :cond_2
    new-instance v1, Lru/stalker/cop/TouchControls;

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v8

    .line 73
    invoke-interface {v0, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v8

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v8

    move v3, v5

    const/4 v5, 0x0

    move-object v0, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/TouchControls;-><init>(Landroid/content/Context;FFFZ)V

    :goto_0
    move-object v2, v0

    iput-object v2, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    .line 74
    new-instance v0, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/ControlsActivity;)V

    invoke-virtual {v2, v0}, Lru/stalker/cop/TouchControls;->setOnEditEnd(Ljava/lang/Runnable;)V

    .line 75
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    new-instance v2, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/ControlsActivity;)V

    invoke-virtual {v0, v2}, Lru/stalker/cop/TouchControls;->setOnOpenPanel(Ljava/lang/Runnable;)V

    .line 76
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    new-instance v2, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/ControlsActivity;)V

    invoke-virtual {v0, v2}, Lru/stalker/cop/TouchControls;->setOnSchemeChange(Ljava/lang/Runnable;)V

    .line 77
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    invoke-static {p0}, Lru/stalker/cop/ControlsPanel;->gameFrame(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Lru/stalker/cop/TouchControls;->setEditBackdrop(Landroid/graphics/Bitmap;)V

    .line 78
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    new-instance v2, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/ControlsActivity;Z)V

    invoke-virtual {v0, v2}, Lru/stalker/cop/TouchControls;->post(Ljava/lang/Runnable;)Z

    .line 83
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "medal_demo"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 84
    new-instance v0, Lru/stalker/cop/MedalToast;

    invoke-direct {v0, p0}, Lru/stalker/cop/MedalToast;-><init>(Landroid/content/Context;)V

    .line 85
    iget-object v2, p0, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v2, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lru/stalker/cop/ControlsActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/MedalToast;)V

    const-wide/16 v3, 0x5dc

    invoke-virtual {v0, v2, v3, v4}, Lru/stalker/cop/MedalToast;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method


# virtual methods
.method synthetic lambda$startEditor$0$ru-stalker-cop-ControlsActivity()V
    .locals 1

    .line 74
    iget-boolean v0, p0, Lru/stalker/cop/ControlsActivity;->directEdit:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->finish()V

    return-void

    :cond_0
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lru/stalker/cop/ControlsActivity;->showPanel(I)V

    return-void
.end method

.method synthetic lambda$startEditor$1$ru-stalker-cop-ControlsActivity()V
    .locals 1

    .line 0
    const/4 v0, -0x1

    .line 75
    invoke-direct {p0, v0}, Lru/stalker/cop/ControlsActivity;->showPanel(I)V

    return-void
.end method

.method synthetic lambda$startEditor$2$ru-stalker-cop-ControlsActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 76
    invoke-direct {p0, v0}, Lru/stalker/cop/ControlsActivity;->startEditor(Z)V

    return-void
.end method

.method synthetic lambda$startEditor$3$ru-stalker-cop-ControlsActivity(Z)V
    .locals 1

    .line 80
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->startEdit()V

    if-eqz p1, :cond_0

    .line 81
    iget-object p1, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lru/stalker/cop/TouchControls;->openSheet(Z)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 114
    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/ControlsActivity;->controls:Lru/stalker/cop/TouchControls;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/cop/TouchControls;->endEdit(Z)V

    return-void

    .line 115
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 20
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 23
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    const/4 v1, 0x1

    if-lt p1, v0, :cond_1

    .line 24
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getWindow()Landroid/view/Window;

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
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getWindow()Landroid/view/Window;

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
    iput-object p1, p0, Lru/stalker/cop/ControlsActivity;->root:Landroid/widget/FrameLayout;

    .line 33
    invoke-virtual {p0, p1}, Lru/stalker/cop/ControlsActivity;->setContentView(Landroid/view/View;)V

    .line 34
    invoke-direct {p0}, Lru/stalker/cop/ControlsActivity;->hideBars()V

    .line 36
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "mp_preview"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Lru/stalker/cop/TouchControls;->mpPreview:Z

    .line 37
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "scheme_preview"

    const/4 v3, -0x1

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/cop/ControlsActivity;->previewScheme:I

    .line 38
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "sheet"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v4, "edit"

    invoke-virtual {p1, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :cond_3
    :goto_1
    iput-boolean v1, p0, Lru/stalker/cop/ControlsActivity;->directEdit:Z

    if-eqz v1, :cond_4

    .line 39
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/cop/ControlsActivity;->startEditor(Z)V

    return-void

    .line 40
    :cond_4
    invoke-virtual {p0}, Lru/stalker/cop/ControlsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "tab"

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/cop/ControlsActivity;->showPanel(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 108
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 109
    invoke-direct {p0}, Lru/stalker/cop/ControlsActivity;->hideBars()V

    :cond_0
    return-void
.end method
