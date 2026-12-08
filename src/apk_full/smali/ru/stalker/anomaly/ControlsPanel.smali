.class final Lru/stalker/anomaly/ControlsPanel;
.super Landroid/widget/FrameLayout;
.source "ControlsPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ControlsPanel$Host;,
        Lru/stalker/anomaly/ControlsPanel$AspectFrame;,
        Lru/stalker/anomaly/ControlsPanel$MoveIcon;,
        Lru/stalker/anomaly/ControlsPanel$IntCb;,
        Lru/stalker/anomaly/ControlsPanel$SwitchV;,
        Lru/stalker/anomaly/ControlsPanel$BoolCb;,
        Lru/stalker/anomaly/ControlsPanel$SliderV;,
        Lru/stalker/anomaly/ControlsPanel$SlideCb;,
        Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;
    }
.end annotation


# static fields
.field private static final ACC:I = -0x267fc9

.field private static final CAP:I = -0x464e66

.field private static final CARD:I = -0x29efeff2

.field private static final COND:Landroid/graphics/Typeface;

.field private static final DIM:I = -0x565c6f

.field static final FRAME_FILE:Ljava/lang/String; = "ctrl_frame.jpg"

.field private static final INK:I = -0xeaecf5

.field private static final LINE:I = 0x24ece7da

.field private static final MONO:Landroid/graphics/Typeface;

.field private static final MUTE:I = -0x707586

.field static final PREVIEW_ART:Ljava/lang/String; = "ctrl_frame"

.field static final RESET_KEYS:[Ljava/lang/String;

.field private static final TEXT:I = -0x131826


# instance fields
.field private final aspect:F

.field private final body:Landroid/widget/FrameLayout;

.field private final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/LinearLayout;",
            ">;"
        }
    .end annotation
.end field

.field private final frame:Landroid/graphics/Bitmap;

.field private final hdp:F

.field private final host:Lru/stalker/anomaly/ControlsPanel$Host;

.field private final inGame:Z

.field private final prefs:Landroid/content/SharedPreferences;

.field private previewBox:Landroid/widget/FrameLayout;

.field private schemeView:Landroid/view/View;

.field private tab:I

.field private final tabScheme:Landroid/widget/TextView;

.field private final tabTune:Landroid/widget/TextView;

.field private tunePreview:Landroid/widget/FrameLayout;

.field private tuneView:Landroid/view/View;

.field private final wdp:F


# direct methods
.method public static synthetic $r8$lambda$cv0MTV4dLiy9tUyDVtwBtf1VQ70(Lru/stalker/anomaly/ControlsPanel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ControlsPanel;->resetSettings()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 32

    .line 51
    const-string v0, "sans-serif-condensed"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ControlsPanel;->COND:Landroid/graphics/Typeface;

    .line 52
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    .line 436
    const-string v30, "f_strelok_walk"

    const-string v31, "f_strelok_gyro"

    const-string v1, "look_sens"

    const-string v2, "look_smooth"

    const-string v3, "fire_look"

    const-string v4, "gyro_on"

    const-string v5, "gyro_mode"

    const-string v6, "gyro_sens"

    const-string v7, "gyro_inv_y"

    const-string v8, "assist_on"

    const-string v9, "assist_str"

    const-string v10, "btn_scale"

    const-string v11, "btn_alpha"

    const-string v12, "joy_static"

    const-string v13, "action_always"

    const-string v14, "vibro"

    const-string v15, "hold_refire"

    const-string v16, "edge_sprint"

    const-string v17, "run_lock_icon"

    const-string v18, "edge_sprint_len"

    const-string v19, "lean_toggle"

    const-string v20, "aim_hold"

    const-string v21, "third_person"

    const-string v22, "f_shturm_target"

    const-string v23, "f_shturm_return"

    const-string v24, "f_shturm_card"

    const-string v25, "f_prizrak_tilt"

    const-string v26, "f_prizrak_fade"

    const-string v27, "f_prizrak_curtain"

    const-string v28, "f_strelok_release"

    const-string v29, "f_strelok_range"

    filled-new-array/range {v1 .. v31}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ControlsPanel;->RESET_KEYS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/ControlsPanel$Host;Landroid/graphics/Bitmap;Ljava/lang/String;Z)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v8, p5

    .line 91
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 87
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->cards:Ljava/util/List;

    .line 92
    iput-object v7, v0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    .line 93
    iput-boolean v8, v0, Lru/stalker/anomaly/ControlsPanel;->inGame:Z

    if-eqz p3, :cond_0

    move-object/from16 v1, p3

    goto :goto_0

    .line 94
    :cond_0
    invoke-static {v6}, Lru/stalker/anomaly/ControlsPanel;->gameFrame(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    :goto_0
    iput-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->frame:Landroid/graphics/Bitmap;

    .line 95
    const-string v1, "launcher_anomaly"

    const/4 v2, 0x4

    invoke-virtual {v6, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    .line 96
    invoke-virtual {v0}, Lru/stalker/anomaly/ControlsPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 97
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v4, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v2, v2

    int-to-float v3, v3

    div-float v4, v2, v3

    .line 98
    iput v4, v0, Lru/stalker/anomaly/ControlsPanel;->aspect:F

    .line 99
    iget v4, v1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v2, v4

    iput v2, v0, Lru/stalker/anomaly/ControlsPanel;->wdp:F

    .line 100
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v3, v1

    iput v3, v0, Lru/stalker/anomaly/ControlsPanel;->hdp:F

    const/4 v10, 0x1

    .line 101
    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ControlsPanel;->setClickable(Z)V

    const v1, -0xf4f4f6    # -1.8482E38f

    .line 102
    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->setBackgroundColor(I)V

    .line 103
    invoke-direct {v0, v10}, Lru/stalker/anomaly/ControlsPanel;->backdrop(Z)Landroid/view/View;

    move-result-object v1

    const/4 v11, -0x1

    if-eqz v1, :cond_1

    .line 104
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    :cond_1
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x48000000

    .line 106
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 107
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 111
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    invoke-virtual {v12, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v12, v1}, Lru/stalker/anomaly/ControlsPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    .line 115
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 116
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 117
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 119
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 120
    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->COND:Landroid/graphics/Typeface;

    const v4, -0x131826

    const v5, 0x3e4ccccd    # 0.2f

    move-object v3, v1

    const-string v1, "\u0423\u041f\u0420\u0410\u0412\u041b\u0415\u041d\u0418\u0415"

    move-object/from16 v16, v3

    const/high16 v3, 0x41a00000    # 20.0f

    move-object/from16 v13, v16

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v4, -0x707586

    const v5, 0x3e23d70a    # 0.16f

    const/high16 v3, 0x41180000    # 9.5f

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41200000    # 10.0f

    .line 122
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-virtual {v1, v3, v15, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 123
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41f00000    # 30.0f

    .line 125
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 126
    invoke-virtual {v14, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    const-string v1, "\u0421\u0425\u0415\u041c\u0410"

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->tab(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->tabScheme:Landroid/widget/TextView;

    .line 128
    const-string v4, "\u0422\u041e\u041d\u041a\u0410\u042f \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0410"

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ControlsPanel;->tab(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/ControlsPanel;->tabTune:Landroid/widget/TextView;

    .line 129
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda7;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda8;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41b00000    # 22.0f

    .line 133
    invoke-direct {v0, v5}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 134
    invoke-virtual {v14, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v15, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v8, :cond_2

    .line 137
    const-string v1, "\u0412 \u041c\u0415\u041d\u042e"

    invoke-direct {v0, v1, v15}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 138
    new-instance v4, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda9;

    invoke-direct {v4, v7}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/ControlsPanel$Host;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    const-string v1, "\u0418\u0413\u0420\u0410\u0422\u042c"

    invoke-direct {v0, v1, v10}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 141
    new-instance v4, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda10;

    invoke-direct {v4, v7}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/ControlsPanel$Host;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42100000    # 36.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v7

    invoke-direct {v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    iput v2, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 144
    invoke-virtual {v14, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 146
    :cond_2
    const-string v1, "\u0413\u041e\u0422\u041e\u0412\u041e"

    invoke-direct {v0, v1, v10}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 147
    new-instance v2, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda11;

    invoke-direct {v2, v7}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/ControlsPanel$Host;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    :goto_1
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-direct {v1, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->body:Landroid/widget/FrameLayout;

    .line 153
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 154
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 155
    invoke-virtual {v12, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    const-string v1, "ctrl_panel_tab"

    invoke-interface {v9, v1, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->showTab(I)V

    return-void
.end method

.method private backdrop(Z)Landroid/view/View;
    .locals 3

    .line 161
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 162
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 163
    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel;->frame:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    if-eqz p1, :cond_1

    .line 165
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt p1, v1, :cond_1

    const/high16 p1, 0x41100000    # 9.0f

    .line 166
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p1

    int-to-float p1, p1

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v1, p1, v2}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setRenderEffect(Landroid/graphics/RenderEffect;)V

    :cond_1
    return-object v0

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private buildSchemeTab()Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 190
    invoke-virtual {v0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 191
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 192
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 194
    invoke-virtual {v1, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 195
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 196
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    iget-object v4, v0, Lru/stalker/anomaly/ControlsPanel;->cards:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 198
    iget v4, v0, Lru/stalker/anomaly/ControlsPanel;->hdp:F

    const/high16 v5, 0x42380000    # 46.0f

    sub-float/2addr v4, v5

    const/high16 v5, 0x41000000    # 8.0f

    sub-float/2addr v4, v5

    const/high16 v9, 0x41a00000    # 20.0f

    sub-float/2addr v4, v9

    const/high16 v9, 0x41c00000    # 24.0f

    sub-float/2addr v4, v9

    const/high16 v9, 0x40a00000    # 5.0f

    div-float/2addr v4, v9

    const/high16 v9, 0x42980000    # 76.0f

    .line 199
    invoke-static {v9, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v9, 0x42480000    # 50.0f

    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 200
    invoke-static {v6}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v9

    move v10, v8

    .line 201
    :goto_0
    sget-object v11, Lru/stalker/anomaly/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    array-length v11, v11

    const/high16 v12, 0x40c00000    # 6.0f

    const/4 v13, -0x1

    if-ge v10, v11, :cond_2

    .line 202
    invoke-direct {v0, v10, v4}, Lru/stalker/anomaly/ControlsPanel;->card(II)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 203
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v15, v4

    invoke-direct {v0, v15}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v15

    invoke-direct {v14, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v10, :cond_0

    .line 204
    invoke-direct {v0, v12}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v12

    iput v12, v14, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 205
    :cond_0
    invoke-virtual {v2, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    iget-object v12, v0, Lru/stalker/anomaly/ControlsPanel;->cards:Ljava/util/List;

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-ne v10, v9, :cond_1

    move v11, v3

    goto :goto_1

    :cond_1
    move v11, v8

    .line 207
    :goto_1
    invoke-direct {v0, v10, v11}, Lru/stalker/anomaly/ControlsPanel;->styleCard(IZ)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 209
    :cond_2
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 210
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->cardWidth()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v2, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 213
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    new-instance v1, Lru/stalker/anomaly/ControlsPanel$AspectFrame;

    iget v2, v0, Lru/stalker/anomaly/ControlsPanel;->aspect:F

    invoke-direct {v1, v6, v2}, Lru/stalker/anomaly/ControlsPanel$AspectFrame;-><init>(Landroid/content/Context;F)V

    iput-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->previewBox:Landroid/widget/FrameLayout;

    .line 215
    invoke-direct {v0, v5}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    const v4, 0x38ece7da

    invoke-direct {v0, v1, v2, v4}, Lru/stalker/anomaly/ControlsPanel;->rounded(Landroid/view/View;II)V

    .line 216
    iget-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->previewBox:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 218
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 219
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 220
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 221
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 222
    iget-boolean v1, v0, Lru/stalker/anomaly/ControlsPanel;->inGame:Z

    if-eqz v1, :cond_3

    const-string v1, "\u041f\u0420\u0418\u041c\u0415\u0420\u041a\u0410 \u041d\u0410 \u0412\u0410\u0428\u0415\u0419 \u041a\u0410\u0420\u0422\u0418\u041d\u041a\u0415 \u00b7 \u0418\u0413\u0420\u0410 \u041d\u0410 \u041f\u0410\u0423\u0417\u0415"

    goto :goto_2

    :cond_3
    const-string v1, "\u041f\u0420\u0418\u041c\u0415\u0420\u041a\u0410 \u0421\u0425\u0415\u041c\u042b"

    :goto_2
    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v4, -0x464e66

    const v5, 0x3df5c28f    # 0.12f

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0x707586

    .line 223
    const-string v1, "\u0421\u0412\u041e\u042f \u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0410 \u0423 \u041a\u0410\u0416\u0414\u041e\u0419 \u0421\u0425\u0415\u041c\u042b \u2014 \u041d\u0415 \u041f\u041e\u0422\u0415\u0420\u042f\u0415\u0422\u0421\u042f"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x40800000    # 4.0f

    .line 224
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v8, v2, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 225
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v8, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    const-string v1, "\u0421\u0411\u0420\u041e\u0421\u0418\u0422\u042c"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    const v3, -0x464e66

    .line 228
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    new-instance v3, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/ControlsPanel;Landroid/widget/TextView;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    const-string v1, "\u041d\u0410\u0421\u0422\u0420\u041e\u0418\u0422\u042c \u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0423"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 239
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 240
    invoke-direct {v0, v12}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, -0x4cefeff2

    .line 241
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 242
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    const v5, -0x267fc9

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 243
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    new-instance v3, Lru/stalker/anomaly/ControlsPanel$MoveIcon;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v5

    invoke-direct {v3, v5}, Lru/stalker/anomaly/ControlsPanel$MoveIcon;-><init>(I)V

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41100000    # 9.0f

    .line 245
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 246
    new-instance v3, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v5

    invoke-direct {v3, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 248
    invoke-direct {v0, v5}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v12

    iput v12, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 249
    invoke-virtual {v11, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 251
    invoke-direct {v0, v5}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 252
    invoke-virtual {v9, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 254
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 255
    invoke-virtual {v7, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    iget-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->previewBox:Landroid/widget/FrameLayout;

    invoke-static {v6}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->fillPreview(Landroid/widget/FrameLayout;I)V

    return-object v7
.end method

.method private buildTuneTab()Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    .line 339
    invoke-virtual {v0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 340
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 341
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 342
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 343
    invoke-virtual {v1, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 344
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 345
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 346
    iget v3, v0, Lru/stalker/anomaly/ControlsPanel;->wdp:F

    const/high16 v4, 0x44750000    # 980.0f

    cmpl-float v3, v3, v4

    const/4 v4, 0x3

    if-ltz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    .line 347
    :goto_0
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 348
    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->groupLook()Landroid/view/View;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 349
    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->groupGyro()Landroid/view/View;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->groupAssist()Landroid/view/View;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 351
    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->groupButtons()Landroid/view/View;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 352
    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->groupMove()Landroid/view/View;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    invoke-direct {v0}, Lru/stalker/anomaly/ControlsPanel;->groupFeatures()Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_1

    .line 354
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 355
    :cond_1
    new-array v10, v3, [Landroid/widget/LinearLayout;

    move v11, v8

    :goto_1
    const/high16 v12, 0x41200000    # 10.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v15, 0x1

    if-ge v11, v3, :cond_3

    const/16 v16, 0x2

    .line 357
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    aput-object v5, v10, v11

    .line 358
    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 359
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v11, :cond_2

    .line 360
    invoke-direct {v0, v12}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v12

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 361
    :cond_2
    aget-object v12, v10, v11

    invoke-virtual {v2, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_3
    const/16 v16, 0x2

    const/4 v11, 0x4

    const/16 v17, 0x5

    const/4 v5, 0x6

    if-ne v3, v4, :cond_4

    .line 363
    new-array v3, v5, [I

    aput v8, v3, v8

    aput v8, v3, v15

    aput v15, v3, v16

    aput v15, v3, v4

    aput v16, v3, v11

    aput v16, v3, v17

    goto :goto_2

    :cond_4
    new-array v3, v5, [I

    aput v8, v3, v8

    aput v8, v3, v15

    aput v8, v3, v16

    aput v15, v3, v4

    aput v15, v3, v11

    aput v15, v3, v17

    :goto_2
    move v4, v8

    .line 364
    :goto_3
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v5

    const/4 v11, -0x1

    if-ge v4, v5, :cond_6

    .line 365
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 366
    array-length v11, v3

    sub-int/2addr v11, v15

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    aget v11, v3, v11

    aget-object v11, v10, v11

    .line 367
    invoke-virtual {v11}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v16

    if-lez v16, :cond_5

    invoke-direct {v0, v12}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v14

    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 368
    :cond_5
    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    invoke-virtual {v11, v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    const/4 v14, -0x2

    goto :goto_3

    .line 370
    :cond_6
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 371
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 374
    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 375
    new-instance v1, Lru/stalker/anomaly/ControlsPanel$AspectFrame;

    iget v2, v0, Lru/stalker/anomaly/ControlsPanel;->aspect:F

    invoke-direct {v1, v6, v2}, Lru/stalker/anomaly/ControlsPanel$AspectFrame;-><init>(Landroid/content/Context;F)V

    iput-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->tunePreview:Landroid/widget/FrameLayout;

    const/high16 v10, 0x41000000    # 8.0f

    .line 376
    invoke-direct {v0, v10}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    const v3, 0x38ece7da

    invoke-direct {v0, v1, v2, v3}, Lru/stalker/anomaly/ControlsPanel;->rounded(Landroid/view/View;II)V

    .line 377
    iget-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->tunePreview:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 378
    iget-boolean v1, v0, Lru/stalker/anomaly/ControlsPanel;->inGame:Z

    if-eqz v1, :cond_7

    const-string v1, " \u0418 \u0412 \u0418\u0413\u0420\u0415"

    goto :goto_4

    :cond_7
    const-string v1, ""

    :goto_4
    const-string v2, "\u041c\u0415\u041d\u042f\u0415\u0422\u0421\u042f \u0421\u0420\u0410\u0417\u0423 \u2014 \u0412\u0418\u0414\u041d\u041e \u041d\u0410 \u041f\u0420\u0418\u041c\u0415\u0420\u041a\u0415"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v4, -0x464e66

    const v5, 0x3df5c28f    # 0.12f

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v3, 0x40e00000    # 7.0f

    .line 379
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-direct {v0, v10}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    invoke-virtual {v1, v8, v3, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 380
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 381
    const-string v1, "\u0415\u0429\u0401"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 383
    iget-boolean v1, v0, Lru/stalker/anomaly/ControlsPanel;->inGame:Z

    const/16 v3, 0x24

    const/16 v4, 0x10

    if-eqz v1, :cond_8

    .line 384
    const-string v1, "\u0421\u041d\u0418\u041c\u041e\u041a \u0411\u0415\u0417 \u041a\u041d\u041e\u041f\u041e\u041a"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 385
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    const v5, -0x267fc9

    .line 386
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 387
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda17;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 388
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    :cond_8
    const-string v1, "\u0413\u0415\u0419\u041c\u041f\u0410\u0414 \u0418 \u041a\u041b\u0410\u0412\u0418\u0428\u0418"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 391
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 392
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda18;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 393
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 394
    const-string v1, "\u041a\u041d\u041e\u041f\u041a\u0418 \u041d\u0410 \u042d\u041a\u0420\u0410\u041d\u0415"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 395
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 396
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda19;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 397
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    const-string v1, "\u0421\u0411\u0420\u041e\u0421\u0418\u0422\u042c \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 399
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    const v5, -0x565c6f

    .line 400
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda20;

    invoke-direct {v5, v0, v1}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/ControlsPanel;Landroid/widget/TextView;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 402
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    const-string v1, "\u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0423 \u2014 \u0412 \u0424\u0410\u0419\u041b"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 405
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 406
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda21;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 407
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v10, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    const-string v1, "\u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0423 \u2014 \u0418\u0417 \u0424\u0410\u0419\u041b\u0410"

    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/ControlsPanel;->button(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 409
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 410
    new-instance v4, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda22;

    invoke-direct {v4, v0, v1}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda22;-><init>(Lru/stalker/anomaly/ControlsPanel;Landroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->rowLp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v10, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v4, -0x707586

    const v5, 0x3dcccccd    # 0.1f

    .line 422
    const-string v1, "\u041e\u0414\u0418\u041d \u0424\u0410\u0419\u041b \u041d\u0410 \u0412\u0421\u0415 \u0418\u0413\u0420\u042b: \u0421\u041e\u0425\u0420\u0410\u041d\u0418\u0422\u0415 \u0412 \u041e\u0414\u041d\u041e\u0419 \u2014 \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u0415 \u0412 \u0414\u0420\u0423\u0413\u041e\u0419"

    const/high16 v3, 0x41080000    # 8.5f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x40c00000    # 6.0f

    .line 423
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v8, v2, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 424
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 425
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 427
    invoke-virtual {v1, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 428
    invoke-virtual {v1, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 429
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, v0, Lru/stalker/anomaly/ControlsPanel;->wdp:F

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    const/high16 v4, 0x43660000    # 230.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x43960000    # 300.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-direct {v2, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 430
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 431
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    iget-object v1, v0, Lru/stalker/anomaly/ControlsPanel;->tunePreview:Landroid/widget/FrameLayout;

    invoke-static {v6}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->fillPreview(Landroid/widget/FrameLayout;I)V

    return-object v7
.end method

.method private button(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 6

    .line 649
    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->COND:Landroid/graphics/Typeface;

    if-eqz p2, :cond_0

    const v0, -0xeaecf5

    goto :goto_0

    :cond_0
    const v0, -0x131826

    :goto_0
    move v4, v0

    const v5, 0x3e23d70a    # 0.16f

    const/high16 v3, 0x41480000    # 12.5f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object p1

    const/16 v1, 0x11

    .line 650
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v2, 0x41800000    # 16.0f

    if-eqz p2, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 651
    :goto_1
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v3, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v1, 0x42100000    # 36.0f

    .line 652
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 653
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 654
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_3

    const v2, -0x267fc9

    goto :goto_3

    :cond_3
    const v2, -0x66efeff2

    .line 655
    :goto_3
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-nez p2, :cond_4

    const/high16 p2, 0x3f800000    # 1.0f

    .line 656
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p2

    const v2, 0x4dece7da    # 4.968272E8f

    invoke-virtual {v1, p2, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 657
    :cond_4
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    .line 658
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setClickable(Z)V

    return-object p1
.end method

.method private card(II)Landroid/widget/LinearLayout;
    .locals 16

    move-object/from16 v0, p0

    .line 262
    invoke-virtual {v0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 263
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 264
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 265
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 266
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-virtual {v9, v1, v10, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v12, 0x1

    .line 267
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setClickable(Z)V

    add-int/lit8 v1, p2, -0x12

    const/16 v3, 0x22

    .line 268
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v13, v1

    iget v1, v0, Lru/stalker/anomaly/ControlsPanel;->aspect:F

    mul-float/2addr v1, v13

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 269
    new-instance v15, Landroid/widget/FrameLayout;

    invoke-direct {v15, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 270
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    const v3, 0x47ece7da

    invoke-direct {v0, v15, v1, v3}, Lru/stalker/anomaly/ControlsPanel;->rounded(Landroid/view/View;II)V

    const v1, 0x8ffffff

    .line 271
    invoke-virtual {v15, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 272
    new-instance v1, Lru/stalker/anomaly/TouchControls;

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f733333    # 0.95f

    move/from16 v7, p1

    invoke-direct/range {v1 .. v8}, Lru/stalker/anomaly/TouchControls;-><init>(Landroid/content/Context;FFFZIZ)V

    move-object v6, v2

    .line 273
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v2, v14

    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-direct {v0, v13}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 276
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 277
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    invoke-virtual {v8, v1, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 278
    sget-object v1, Lru/stalker/anomaly/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    aget-object v1, v1, v7

    new-instance v2, Ljava/util/Locale;

    const-string v3, "ru"

    invoke-direct {v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->COND:Landroid/graphics/Typeface;

    const v4, -0x131826

    const v5, 0x3e0f5c29    # 0.14f

    const/high16 v3, 0x41780000    # 15.5f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v13

    .line 279
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 280
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 281
    invoke-virtual {v14, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 282
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ne v7, v12, :cond_0

    .line 284
    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v4, -0x267fc9

    const v5, 0x3dcccccd    # 0.1f

    const-string v1, "\u041f\u041e \u0423\u041c\u041e\u041b\u0427."

    const/high16 v3, 0x41000000    # 8.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41000000    # 8.0f

    .line 285
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v10, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 286
    invoke-virtual {v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    move-object/from16 v0, p0

    .line 288
    :goto_0
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    sget-object v1, Lru/stalker/anomaly/TouchControls;->SCHEME_NOTES:[Ljava/lang/String;

    aget-object v1, v1, v7

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const v4, -0x565c6f

    const/4 v5, 0x0

    const/high16 v3, 0x41380000    # 11.5f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x2

    .line 290
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 291
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v2, 0x40400000    # 3.0f

    .line 292
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-virtual {v1, v10, v2, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 293
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 294
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v10, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 296
    new-instance v1, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, v7}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/ControlsPanel;I)V

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v9
.end method

.method private cardWidth()F
    .locals 4

    const/high16 v0, 0x43700000    # 240.0f

    .line 187
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v0

    const/high16 v1, 0x43a50000    # 330.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    iget v2, p0, Lru/stalker/anomaly/ControlsPanel;->wdp:F

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method private changed(Z)V
    .locals 1

    .line 453
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ControlsPanel$Host;->settingsChanged()V

    if-eqz p1, :cond_0

    .line 454
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsPanel;->refreshPreviews()V

    :cond_0
    return-void
.end method

.method private confirm(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 675
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 676
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 677
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 678
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    return-void

    .line 681
    :cond_0
    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 682
    const-string p3, "\u0422\u041e\u0427\u041d\u041e? \u0415\u0429\u0401 \u0420\u0410\u0417"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 683
    new-instance p3, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda16;

    invoke-direct {p3, p1, p2}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda16;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V

    const-wide/16 v0, 0xbb8

    invoke-virtual {p1, p3, v0, v1}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private dp(F)I
    .locals 2

    .line 709
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private fillPreview(Landroid/widget/FrameLayout;I)V
    .locals 11

    .line 328
    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 329
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->backdrop(Z)Landroid/view/View;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 330
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    :cond_0
    new-instance v3, Lru/stalker/anomaly/TouchControls;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "btn_scale"

    const/16 v5, 0x64

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v6, v0, v2

    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "btn_alpha"

    const/16 v7, 0x37

    .line 332
    invoke-interface {v0, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    move v9, p2

    invoke-direct/range {v3 .. v10}, Lru/stalker/anomaly/TouchControls;-><init>(Landroid/content/Context;FFFZIZ)V

    .line 333
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static frameFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    const/4 v0, 0x0

    .line 59
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 60
    new-instance v1, Ljava/io/File;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "files_anomaly"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    :goto_0
    const-string p0, "ctrl_frame.jpg"

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method static gameFrame(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 4

    .line 65
    invoke-static {p0}, Lru/stalker/anomaly/ControlsPanel;->frameFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    return-object v0

    .line 72
    :catchall_0
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    const-string v2, "ru.stalker.soc"

    const-string v3, "anomaly__ctrl_frame"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 74
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    return-object v1
.end method

.method private group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 11

    .line 531
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 532
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 533
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 534
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41000000    # 8.0f

    .line 535
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v2, -0x29efeff2

    .line 536
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 537
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    const v4, 0x1fece7da

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 538
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 539
    sget-object v7, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v9, -0x464e66

    const v10, 0x3e4ccccd    # 0.2f

    const/high16 v8, 0x41180000    # 9.5f

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object p1

    if-nez p2, :cond_0

    .line 541
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0

    .line 545
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 546
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 547
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 548
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v3, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    new-instance p1, Lru/stalker/anomaly/ControlsPanel$SwitchV;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v4, v5, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, p2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-direct {p1, v2, v3}, Lru/stalker/anomaly/ControlsPanel$SwitchV;-><init>(Landroid/content/Context;Z)V

    .line 550
    new-instance v2, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p2}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ControlsPanel;Ljava/lang/String;)V

    iput-object v2, p1, Lru/stalker/anomaly/ControlsPanel$SwitchV;->listener:Lru/stalker/anomaly/ControlsPanel$BoolCb;

    .line 551
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private groupAssist()Landroid/view/View;
    .locals 9

    .line 478
    const-string v0, "\u041f\u041e\u041c\u041e\u0429\u042c \u0412 \u041d\u0410\u0412\u0415\u0414\u0415\u041d\u0418\u0418"

    const-string v1, "assist_on"

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 479
    const-string v7, "%"

    const/4 v8, 0x0

    const-string v2, "\u0421\u0438\u043b\u0430"

    const-string v3, "assist_str"

    const/16 v4, 0xa

    const/16 v5, 0x64

    const/16 v6, 0x3c

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private groupButtons()Landroid/view/View;
    .locals 11

    .line 484
    const-string v0, "\u041a\u041d\u041e\u041f\u041a\u0418"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 485
    const-string v7, "%"

    const/4 v8, 0x1

    const-string v2, "\u0420\u0430\u0437\u043c\u0435\u0440"

    const-string v3, "btn_scale"

    const/16 v4, 0x3c

    const/16 v5, 0xa0

    const/16 v6, 0x64

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    const-string v9, "%"

    const/4 v10, 0x1

    const-string v4, "\u041d\u0435\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c"

    const-string v5, "btn_alpha"

    const/16 v6, 0xf

    const/16 v7, 0x64

    const/16 v8, 0x37

    move-object v3, p0

    invoke-direct/range {v3 .. v10}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 487
    const-string v1, "\u0414\u0436\u043e\u0439\u0441\u0442\u0438\u043a \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    const-string v2, "joy_static"

    const/4 v4, 0x0

    invoke-direct {p0, v1, v2, v4}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 488
    const-string v1, "\u00ab\u0414\u0435\u0439\u0441\u0442\u0432\u0438\u0435\u00bb \u0432\u0441\u0435\u0433\u0434\u0430 \u0432\u0438\u0434\u043d\u043e"

    const-string v2, "action_always"

    invoke-direct {p0, v1, v2, v4}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 489
    const-string v1, "\u041e\u0442\u043a\u043b\u0438\u043a \u0432\u0438\u0431\u0440\u0430\u0446\u0438\u0435\u0439"

    const-string v2, "vibro"

    invoke-direct {p0, v1, v2, v4}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private groupFeatures()Landroid/view/View;
    .locals 9

    .line 507
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ne v0, v5, :cond_0

    .line 509
    new-array v2, v2, [[Ljava/lang/String;

    const-string v6, "\u041e\u0433\u043e\u043d\u044c \u0437\u043d\u0430\u0435\u0442 \u0446\u0435\u043b\u044c"

    const-string v7, "f_shturm_target"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v4

    const-string v6, "\u0421\u0442\u0432\u043e\u043b \u043d\u0430\u0437\u0430\u0434 \u043f\u043e\u0441\u043b\u0435 \u0433\u0440\u0430\u043d\u0430\u0442\u044b"

    const-string v7, "f_shturm_return"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v3

    const-string v6, "\u041f\u0435\u0440\u0435\u0437\u0430\u0440\u044f\u0434\u043a\u0430 \u043f\u043e \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0435"

    const-string v7, "f_shturm_card"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v5

    goto :goto_0

    :cond_0
    if-ne v0, v2, :cond_1

    .line 512
    new-array v2, v2, [[Ljava/lang/String;

    const-string v6, "\u0422\u0430\u0435\u0442 \u0432 \u043f\u043e\u043a\u043e\u0435"

    const-string v7, "f_prizrak_fade"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v4

    const-string v6, "\u041d\u0430\u043a\u043b\u043e\u043d \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u043e\u043c"

    const-string v7, "f_prizrak_tilt"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v3

    const-string v6, "\u0428\u0442\u043e\u0440\u043a\u0430 \u0441\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u044f"

    const-string v7, "f_prizrak_curtain"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    aput-object v6, v2, v5

    goto :goto_0

    :cond_1
    const/4 v6, 0x4

    if-ne v0, v6, :cond_3

    .line 515
    new-array v6, v6, [[Ljava/lang/String;

    const-string v7, "\u0412\u044b\u0441\u0442\u0440\u0435\u043b \u043d\u0430 \u043e\u0442\u043f\u0443\u0441\u043a\u0430\u043d\u0438\u0435"

    const-string v8, "f_strelok_release"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    const-string v7, "\u0414\u0430\u043b\u044c\u043d\u043e\u043c\u0435\u0440"

    const-string v8, "f_strelok_range"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v3

    const-string v7, "\u0422\u0438\u0445\u0438\u0439 \u0448\u0430\u0433 \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435"

    const-string v8, "f_strelok_walk"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    const-string v5, "\u0413\u0438\u0440\u043e\u0441\u043a\u043e\u043f \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435"

    const-string v7, "f_strelok_gyro"

    filled-new-array {v5, v7}, [Ljava/lang/String;

    move-result-object v5

    aput-object v5, v6, v2

    move-object v2, v6

    .line 519
    :goto_0
    sget-object v5, Lru/stalker/anomaly/TouchControls;->SCHEME_COLORS:[I

    aget v5, v5, v0

    .line 520
    sget-object v6, Lru/stalker/anomaly/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    aget-object v0, v6, v0

    new-instance v6, Ljava/util/Locale;

    const-string v7, "ru"

    invoke-direct {v6, v7}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0424\u0418\u0428\u041a\u0418 \u00ab"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 521
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    const/high16 v6, 0x3f800000    # 1.0f

    .line 522
    invoke-direct {p0, v6}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v6

    const v7, 0xffffff

    and-int/2addr v7, v5

    const/high16 v8, -0x74000000

    or-int/2addr v7, v8

    invoke-virtual {v1, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 523
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v5}, Lru/stalker/anomaly/ControlsPanel;->lighten(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 524
    array-length v1, v2

    move v5, v4

    :goto_1
    if-ge v5, v1, :cond_2

    aget-object v6, v2, v5

    aget-object v7, v6, v4

    aget-object v6, v6, v3

    invoke-direct {p0, v7, v6, v3}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    return-object v0

    :cond_3
    return-object v1
.end method

.method private groupGyro()Landroid/view/View;
    .locals 11

    .line 466
    const-string v0, "\u0413\u0418\u0420\u041e\u0421\u041a\u041e\u041f"

    const-string v1, "gyro_on"

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 468
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/AimSettings;->hasGyro(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 469
    sget-object v4, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v6, -0x707586

    const v7, 0x3dcccccd    # 0.1f

    const-string v3, "\u0412 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415 \u041d\u0415\u0422 \u0414\u0410\u0422\u0427\u0418\u041a\u0410 \u0413\u0418\u0420\u041e\u0421\u041a\u041e\u041f\u0410 \u2014 \u041f\u041e\u0412\u041e\u0420\u041e\u0422 \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u041e\u041c \u041d\u0415 \u0421\u0420\u0410\u0411\u041e\u0422\u0410\u0415\u0422"

    const/high16 v5, 0x41080000    # 8.5f

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    move-object v2, p0

    .line 470
    :goto_0
    const-string v1, "\u0412 \u041f\u0420\u0418\u0426\u0415\u041b\u0415"

    const-string v3, "\u0412\u0421\u0415\u0413\u0414\u0410"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    iget-object v3, v2, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gyro_mode"

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x2

    const/4 v10, 0x0

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    move v5, v10

    :goto_1
    new-instance v3, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    invoke-direct {p0, v1, v5, v3}, Lru/stalker/anomaly/ControlsPanel;->segment([Ljava/lang/String;ILru/stalker/anomaly/ControlsPanel$IntCb;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 472
    const-string v8, "%"

    const/4 v9, 0x0

    const-string v3, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    const-string v4, "gyro_sens"

    const/16 v5, 0xa

    const/16 v6, 0x12c

    const/16 v7, 0x64

    invoke-direct/range {v2 .. v9}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 473
    const-string v1, "\u0418\u043d\u0432\u0435\u0440\u0441\u0438\u044f \u043f\u043e \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u0438"

    const-string v3, "gyro_inv_y"

    invoke-direct {p0, v1, v3, v10}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private groupLook()Landroid/view/View;
    .locals 11

    .line 458
    const-string v0, "\u041e\u0411\u0417\u041e\u0420"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 459
    const-string v7, "%"

    const/4 v8, 0x0

    const-string v2, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    const-string v3, "look_sens"

    const/16 v4, 0xa

    const/16 v5, 0x12c

    const/16 v6, 0x64

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 460
    const-string v9, "%"

    const/4 v10, 0x0

    const-string v4, "\u041f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u044c"

    const-string v5, "look_smooth"

    const/4 v6, 0x0

    const/16 v7, 0x64

    const/16 v8, 0x32

    move-object v3, p0

    invoke-direct/range {v3 .. v10}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 461
    const-string v1, "fire_look"

    const/4 v2, 0x1

    const-string v4, "\u041e\u0433\u043e\u043d\u044c \u043f\u043e\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442 \u043a\u0430\u043c\u0435\u0440\u0443"

    invoke-direct {p0, v4, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private groupMove()Landroid/view/View;
    .locals 10

    .line 494
    const-string v0, "\u0421\u0422\u0420\u0415\u041b\u042c\u0411\u0410 \u0418 \u0414\u0412\u0418\u0416\u0415\u041d\u0418\u0415"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/ControlsPanel;->group(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 495
    const-string v1, "\u0421\u0442\u0440\u0435\u043b\u044c\u0431\u0430 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435\u043c"

    const-string v2, "hold_refire"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 496
    const-string v1, "\u0411\u0435\u0433 \u043e\u0442 \u043a\u0440\u0430\u044f \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a\u0430"

    const-string v2, "edge_sprint"

    invoke-direct {p0, v1, v2, v3}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 497
    const-string v1, "\u0417\u043d\u0430\u0447\u043e\u043a \u0431\u0435\u0433\u0430 \u043d\u0430\u0434 \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a\u043e\u043c"

    const-string v2, "run_lock_icon"

    invoke-direct {p0, v1, v2, v3}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 498
    const-string v8, "%"

    const/4 v9, 0x0

    const-string v3, "\u0414\u043b\u0438\u043d\u0430 \u043e\u0442\u0442\u044f\u0436\u043a\u0438 \u0434\u043b\u044f \u0431\u0435\u0433\u0430"

    const-string v4, "edge_sprint_len"

    const/16 v5, 0x6e

    const/16 v6, 0xdc

    const/16 v7, 0x91

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lru/stalker/anomaly/ControlsPanel;->slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 499
    const-string v1, "\u041d\u0430\u043a\u043b\u043e\u043d\u044b \u0431\u0435\u0437 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u044f"

    const-string v3, "lean_toggle"

    const/4 v4, 0x0

    invoke-direct {p0, v1, v3, v4}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 500
    const-string v1, "\u041f\u0440\u0438\u0446\u0435\u043b \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435\u043c"

    const-string v3, "aim_hold"

    invoke-direct {p0, v1, v3, v4}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    const-string v1, "\u0412\u0438\u0434 \u043e\u0442 \u0442\u0440\u0435\u0442\u044c\u0435\u0433\u043e \u043b\u0438\u0446\u0430"

    const-string v3, "third_person"

    invoke-direct {p0, v1, v3, v4}, Lru/stalker/anomaly/ControlsPanel;->switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static synthetic lambda$confirm$22(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 683
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$new$2(Lru/stalker/anomaly/ControlsPanel$Host;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 138
    invoke-interface {p0, p1}, Lru/stalker/anomaly/ControlsPanel$Host;->close(Z)V

    return-void
.end method

.method static synthetic lambda$new$3(Lru/stalker/anomaly/ControlsPanel$Host;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 141
    invoke-interface {p0, p1}, Lru/stalker/anomaly/ControlsPanel$Host;->close(Z)V

    return-void
.end method

.method static synthetic lambda$new$4(Lru/stalker/anomaly/ControlsPanel$Host;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 147
    invoke-interface {p0, p1}, Lru/stalker/anomaly/ControlsPanel$Host;->close(Z)V

    return-void
.end method

.method static synthetic lambda$switchRow$19(Lru/stalker/anomaly/ControlsPanel$SwitchV;Landroid/view/View;)V
    .locals 0

    .line 565
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel$SwitchV;->toggle()V

    return-void
.end method

.method private static lighten(I)I
    .locals 4

    shr-int/lit8 v0, p0, 0x10

    const/16 v1, 0xff

    and-int/2addr v0, v1

    shr-int/lit8 v2, p0, 0x8

    and-int/2addr v2, v1

    and-int/2addr p0, v1

    rsub-int v3, v0, 0xff

    .line 705
    div-int/lit8 v3, v3, 0x5

    add-int/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v3, -0x1000000

    or-int/2addr v0, v3

    rsub-int v3, v2, 0xff

    div-int/lit8 v3, v3, 0x5

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v0, v2

    rsub-int v2, p0, 0xff

    div-int/lit8 v2, v2, 0x5

    add-int/2addr p0, v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method private refreshPreviews()V
    .locals 2

    .line 321
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v0

    .line 322
    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel;->previewBox:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_0

    invoke-direct {p0, v1, v0}, Lru/stalker/anomaly/ControlsPanel;->fillPreview(Landroid/widget/FrameLayout;I)V

    .line 323
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ControlsPanel;->tunePreview:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    invoke-direct {p0, v1, v0}, Lru/stalker/anomaly/ControlsPanel;->fillPreview(Landroid/widget/FrameLayout;I)V

    :cond_1
    return-void
.end method

.method private resetSettings()V
    .locals 5

    .line 443
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 444
    sget-object v1, Lru/stalker/anomaly/ControlsPanel;->RESET_KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 445
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 v0, 0x0

    .line 446
    iput-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->tuneView:Landroid/view/View;

    const/4 v0, 0x1

    .line 447
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->showTab(I)V

    .line 448
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->changed(Z)V

    return-void
.end method

.method private rounded(Landroid/view/View;II)V
    .locals 1

    .line 687
    new-instance v0, Lru/stalker/anomaly/ControlsPanel$1;

    invoke-direct {v0, p0, p2}, Lru/stalker/anomaly/ControlsPanel$1;-><init>(Lru/stalker/anomaly/ControlsPanel;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 v0, 0x1

    .line 690
    invoke-virtual {p1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 691
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    int-to-float p2, p2

    .line 692
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 693
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p2

    invoke-virtual {v0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 694
    invoke-virtual {p1, v0}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private rowLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 663
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p1, p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p1

    const/4 v1, -0x1

    invoke-direct {v0, v1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 664
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private say(Ljava/lang/String;)V
    .locals 2

    .line 670
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private segment([Ljava/lang/String;ILru/stalker/anomaly/ControlsPanel$IntCb;)Landroid/view/View;
    .locals 12

    .line 594
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 595
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 596
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 597
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 598
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    const v5, 0x3dece7da

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 599
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 600
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 601
    array-length v2, p1

    new-array v2, v2, [Landroid/widget/TextView;

    move v4, v1

    .line 602
    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_1

    .line 604
    aget-object v7, p1, v4

    sget-object v8, Lru/stalker/anomaly/ControlsPanel;->COND:Landroid/graphics/Typeface;

    const v10, -0x565c6f

    const v11, 0x3df5c28f    # 0.12f

    const/high16 v9, 0x41380000    # 11.5f

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v5

    const/16 v7, 0x11

    .line 605
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 606
    aput-object v5, v2, v4

    .line 607
    new-instance v7, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v2, v4, p3}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ControlsPanel;[Landroid/widget/TextView;ILru/stalker/anomaly/ControlsPanel$IntCb;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 611
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v8

    invoke-direct {v7, v1, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-ne v4, p2, :cond_0

    const/4 v7, 0x1

    goto :goto_1

    :cond_0
    move v7, v1

    .line 612
    :goto_1
    invoke-direct {p0, v5, v7}, Lru/stalker/anomaly/ControlsPanel;->styleSeg(Landroid/widget/TextView;Z)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move-object v6, p0

    .line 614
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 615
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 616
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private selectScheme(I)V
    .locals 3

    .line 312
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 313
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/TouchControls;->setScheme(Landroid/content/Context;I)V

    const/4 v0, 0x0

    move v1, v0

    .line 314
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/ControlsPanel;->cards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    if-ne v1, p1, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    invoke-direct {p0, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->styleCard(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 315
    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->tuneView:Landroid/view/View;

    .line 316
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsPanel;->refreshPreviews()V

    .line 317
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ControlsPanel$Host;->schemeChanged()V

    return-void
.end method

.method private showTab(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    move p1, v1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 171
    :goto_0
    iput p1, p0, Lru/stalker/anomaly/ControlsPanel;->tab:I

    .line 172
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "ctrl_panel_tab"

    iget v3, p0, Lru/stalker/anomaly/ControlsPanel;->tab:I

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 173
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->tabScheme:Landroid/widget/TextView;

    iget v2, p0, Lru/stalker/anomaly/ControlsPanel;->tab:I

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    invoke-direct {p0, p1, v2}, Lru/stalker/anomaly/ControlsPanel;->styleTab(Landroid/widget/TextView;Z)V

    .line 174
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->tabTune:Landroid/widget/TextView;

    iget v2, p0, Lru/stalker/anomaly/ControlsPanel;->tab:I

    if-ne v2, v1, :cond_2

    move v0, v1

    :cond_2
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/ControlsPanel;->styleTab(Landroid/widget/TextView;Z)V

    .line 175
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->body:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 176
    iget p1, p0, Lru/stalker/anomaly/ControlsPanel;->tab:I

    if-nez p1, :cond_4

    .line 177
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->schemeView:Landroid/view/View;

    if-nez p1, :cond_3

    invoke-direct {p0}, Lru/stalker/anomaly/ControlsPanel;->buildSchemeTab()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->schemeView:Landroid/view/View;

    .line 178
    :cond_3
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->body:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->schemeView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void

    .line 180
    :cond_4
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->tuneView:Landroid/view/View;

    if-nez p1, :cond_5

    invoke-direct {p0}, Lru/stalker/anomaly/ControlsPanel;->buildTuneTab()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->tuneView:Landroid/view/View;

    .line 181
    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->body:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->tuneView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private slider(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Z)Landroid/view/View;
    .locals 12

    move/from16 v1, p4

    .line 570
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 571
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x40e00000    # 7.0f

    .line 572
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 573
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 574
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 575
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const v10, -0x131826

    const/4 v11, 0x0

    const/high16 v9, 0x41580000    # 13.5f

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object p1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    move/from16 v4, p5

    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 577
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v11, p6

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v7, Lru/stalker/anomaly/ControlsPanel;->MONO:Landroid/graphics/Typeface;

    const v9, -0x267fc9

    const/4 v10, 0x0

    const/high16 v8, 0x41380000    # 11.5f

    move-object v5, p0

    move-object v6, v4

    invoke-direct/range {v5 .. v10}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object v7

    .line 578
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 579
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    new-instance v3, Lru/stalker/anomaly/ControlsPanel$SliderV;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, p3, v1, p1}, Lru/stalker/anomaly/ControlsPanel$SliderV;-><init>(Landroid/content/Context;III)V

    .line 581
    new-instance v5, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda15;

    move-object v6, p0

    move-object v9, p2

    move/from16 v10, p7

    move-object v8, v11

    invoke-direct/range {v5 .. v10}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/ControlsPanel;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Z)V

    iput-object v5, v3, Lru/stalker/anomaly/ControlsPanel$SliderV;->listener:Lru/stalker/anomaly/ControlsPanel$SlideCb;

    .line 587
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x41c00000    # 24.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p2

    const/4 v0, -0x1

    invoke-direct {p1, v0, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private styleCard(IZ)V
    .locals 4

    .line 301
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->cards:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 302
    sget-object v1, Lru/stalker/anomaly/TouchControls;->SCHEME_COLORS:[I

    aget p1, v1, p1

    .line 303
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41000000    # 8.0f

    .line 304
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    .line 305
    invoke-static {p1}, Lru/stalker/anomaly/ControlsPanel;->tint(I)I

    move-result v2

    goto :goto_0

    :cond_0
    const v2, -0x29efeff2

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p2, :cond_1

    const/high16 v2, 0x3fc00000    # 1.5f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    .line 306
    :goto_1
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    if-eqz p2, :cond_2

    move v3, p1

    goto :goto_2

    :cond_2
    const v3, 0x24ece7da

    :goto_2
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 307
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 308
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p2, :cond_3

    invoke-static {p1}, Lru/stalker/anomaly/ControlsPanel;->lighten(I)I

    move-result p1

    goto :goto_3

    :cond_3
    const p1, -0x131826

    :goto_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private styleSeg(Landroid/widget/TextView;Z)V
    .locals 3

    if-eqz p2, :cond_0

    const v0, -0x131826

    goto :goto_0

    :cond_0
    const v0, -0x565c6f

    .line 621
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_1

    .line 622
    new-instance p2, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v0

    const v1, 0x2ed98037

    const v2, -0x267fc9

    invoke-direct {p2, v1, v2, v0}, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;-><init>(III)V

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private styleTab(Landroid/widget/TextView;Z)V
    .locals 3

    if-eqz p2, :cond_0

    const v0, -0x131826

    goto :goto_0

    :cond_0
    const v0, -0x707586

    .line 644
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_1

    .line 645
    new-instance p2, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v0

    const/4 v1, 0x0

    const v2, -0x267fc9

    invoke-direct {p2, v1, v2, v0}, Lru/stalker/anomaly/ControlsPanel$UnderlineDrawable;-><init>(III)V

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private switchRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
    .locals 9

    .line 557
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 558
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 559
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40e00000    # 7.0f

    .line 560
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 561
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const v7, -0x131826

    const/4 v8, 0x0

    const/high16 v6, 0x41580000    # 13.5f

    move-object v3, p0

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 562
    new-instance p1, Lru/stalker/anomaly/ControlsPanel$SwitchV;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    invoke-direct {p1, v1, p3}, Lru/stalker/anomaly/ControlsPanel$SwitchV;-><init>(Landroid/content/Context;Z)V

    .line 563
    new-instance p3, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda12;

    invoke-direct {p3, p0, p2}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/ControlsPanel;Ljava/lang/String;)V

    iput-object p3, p1, Lru/stalker/anomaly/ControlsPanel$SwitchV;->listener:Lru/stalker/anomaly/ControlsPanel$BoolCb;

    .line 564
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42180000    # 38.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result p3

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    new-instance p2, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda13;

    invoke-direct {p2, p1}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/ControlsPanel$SwitchV;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private tab(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 637
    sget-object v2, Lru/stalker/anomaly/ControlsPanel;->COND:Landroid/graphics/Typeface;

    const v4, -0x707586

    const v5, 0x3e3851ec    # 0.18f

    const/high16 v3, 0x41580000    # 13.5f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ControlsPanel;->text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x40000000    # 2.0f

    .line 638
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsPanel;->dp(F)I

    move-result v3

    invoke-virtual {p1, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v1, 0x1

    .line 639
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setClickable(Z)V

    return-object p1
.end method

.method private text(Ljava/lang/String;Landroid/graphics/Typeface;FIF)Landroid/widget/TextView;
    .locals 2

    .line 626
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 627
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 628
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 629
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 630
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 631
    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 p1, 0x0

    .line 632
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private static tint(I)I
    .locals 5

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    add-int/lit8 v0, v0, -0xe

    int-to-float v0, v0

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v0, v2

    const/high16 v3, 0x41600000    # 14.0f

    add-float/2addr v0, v3

    .line 700
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v4, -0x28000000

    or-int/2addr v0, v4

    add-int/lit8 v1, v1, -0xe

    int-to-float v1, v1

    mul-float/2addr v1, v2

    add-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p0, p0, -0xc

    int-to-float p0, p0

    mul-float/2addr p0, v2

    const/high16 v1, 0x41400000    # 12.0f

    add-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method synthetic lambda$buildSchemeTab$5$ru-stalker-anomaly-ControlsPanel()V
    .locals 5

    .line 0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_3

    .line 231
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    goto :goto_1

    :cond_0
    move v4, v0

    :goto_1
    invoke-static {v2, v3, v4}, Lru/stalker/anomaly/TouchControls;->layoutFile(Landroid/content/Context;IZ)Landroid/util/AtomicFile;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v2

    if-eqz v1, :cond_1

    .line 232
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "_gs.txt"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 234
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsPanel;->refreshPreviews()V

    .line 235
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ControlsPanel$Host;->schemeChanged()V

    return-void
.end method

.method synthetic lambda$buildSchemeTab$6$ru-stalker-anomaly-ControlsPanel(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 229
    new-instance p2, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda23;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda23;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    const-string v0, "\u0421\u0411\u0420\u041e\u0421\u0418\u0422\u042c"

    invoke-direct {p0, p1, v0, p2}, Lru/stalker/anomaly/ControlsPanel;->confirm(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$buildSchemeTab$7$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 1

    .line 246
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ControlsPanel$Host;->editLayout(Z)V

    return-void
.end method

.method synthetic lambda$buildTuneTab$10$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 0

    .line 392
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ControlsPanel$Host;->gamepad()V

    return-void
.end method

.method synthetic lambda$buildTuneTab$11$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 1

    .line 396
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ControlsPanel$Host;->editLayout(Z)V

    return-void
.end method

.method synthetic lambda$buildTuneTab$12$ru-stalker-anomaly-ControlsPanel(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 401
    new-instance p2, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    const-string v0, "\u0421\u0411\u0420\u041e\u0421\u0418\u0422\u042c \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    invoke-direct {p0, p1, v0, p2}, Lru/stalker/anomaly/ControlsPanel;->confirm(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$buildTuneTab$13$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 0

    .line 406
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/LayoutFile;->save(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->say(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildTuneTab$14$ru-stalker-anomaly-ControlsPanel()V
    .locals 1

    .line 413
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/LayoutFile;->load(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->say(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 414
    iput-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->schemeView:Landroid/view/View;

    .line 415
    iput-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->tuneView:Landroid/view/View;

    const/4 v0, 0x1

    .line 416
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ControlsPanel;->showTab(I)V

    .line 417
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ControlsPanel$Host;->settingsChanged()V

    .line 418
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ControlsPanel$Host;->schemeChanged()V

    return-void
.end method

.method synthetic lambda$buildTuneTab$15$ru-stalker-anomaly-ControlsPanel(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 411
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/anomaly/LayoutFile;->exists(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsPanel;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/LayoutFile;->load(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->say(Ljava/lang/String;)V

    return-void

    .line 412
    :cond_0
    new-instance p2, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ControlsPanel$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/ControlsPanel;)V

    const-string v0, "\u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0423 \u2014 \u0418\u0417 \u0424\u0410\u0419\u041b\u0410"

    invoke-direct {p0, p1, v0, p2}, Lru/stalker/anomaly/ControlsPanel;->confirm(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$buildTuneTab$9$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 0

    .line 387
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->host:Lru/stalker/anomaly/ControlsPanel$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ControlsPanel$Host;->hideUi()V

    return-void
.end method

.method synthetic lambda$card$8$ru-stalker-anomaly-ControlsPanel(ILandroid/view/View;)V
    .locals 0

    .line 296
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->selectScheme(I)V

    return-void
.end method

.method synthetic lambda$group$17$ru-stalker-anomaly-ControlsPanel(Ljava/lang/String;Z)V
    .locals 1

    .line 550
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->changed(Z)V

    return-void
.end method

.method synthetic lambda$groupGyro$16$ru-stalker-anomaly-ControlsPanel(I)V
    .locals 2

    .line 471
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/4 v1, 0x2

    :cond_0
    const-string p1, "gyro_mode"

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->changed(Z)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 129
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->showTab(I)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-ControlsPanel(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 130
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->showTab(I)V

    return-void
.end method

.method synthetic lambda$segment$21$ru-stalker-anomaly-ControlsPanel([Landroid/widget/TextView;ILru/stalker/anomaly/ControlsPanel$IntCb;Landroid/view/View;)V
    .locals 3

    .line 0
    const/4 p4, 0x0

    move v0, p4

    .line 608
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    aget-object v1, p1, v0

    if-ne v0, p2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    move v2, p4

    :goto_1
    invoke-direct {p0, v1, v2}, Lru/stalker/anomaly/ControlsPanel;->styleSeg(Landroid/widget/TextView;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 609
    :cond_1
    invoke-interface {p3, p2}, Lru/stalker/anomaly/ControlsPanel$IntCb;->on(I)V

    return-void
.end method

.method synthetic lambda$slider$20$ru-stalker-anomaly-ControlsPanel(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;ZIZ)V
    .locals 1

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p6, :cond_0

    return-void

    .line 584
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p3, p5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 585
    invoke-direct {p0, p4}, Lru/stalker/anomaly/ControlsPanel;->changed(Z)V

    return-void
.end method

.method synthetic lambda$switchRow$18$ru-stalker-anomaly-ControlsPanel(Ljava/lang/String;Z)V
    .locals 1

    .line 563
    iget-object v0, p0, Lru/stalker/anomaly/ControlsPanel;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsPanel;->changed(Z)V

    return-void
.end method
