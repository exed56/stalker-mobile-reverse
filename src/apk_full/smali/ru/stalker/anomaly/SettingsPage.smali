.class final Lru/stalker/anomaly/SettingsPage;
.super Ljava/lang/Object;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SettingsPage$Host;,
        Lru/stalker/anomaly/SettingsPage$Bound;
    }
.end annotation


# static fields
.field private static final ICONS:[I

.field private static final LAYOUT:[[Ljava/lang/String;

.field private static final PREF_TAB:Ljava/lang/String; = "settings_tab"

.field private static final RESET_ALL_KEYS:[Ljava/lang/String;

.field private static final SUBTITLES:[Ljava/lang/String;

.field private static final TABS:[Ljava/lang/String;


# instance fields
.field private audioSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

.field private final badge:Landroid/widget/TextView;

.field private final bodies:[Landroid/view/View;

.field private final bodyFrame:Landroid/widget/FrameLayout;

.field private final bound:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SettingsPage$Bound;",
            ">;"
        }
    .end annotation
.end field

.field private final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SettingsWidgets$PresetCard;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field final dirText:Landroid/widget/TextView;

.field private fpsSeg:Lru/stalker/anomaly/SettingsWidgets$SegView;

.field private glSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

.field private final host:Lru/stalker/anomaly/SettingsPage$Host;

.field private introSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final meter:Lru/stalker/anomaly/SettingsWidgets$LoadMeter;

.field private p2pStatus:Landroid/widget/TextView;

.field private final p2pTick:Ljava/lang/Runnable;

.field private p2pTotal:Landroid/widget/TextView;

.field private final p2pUi:Landroid/os/Handler;

.field private final prefs:Landroid/content/SharedPreferences;

.field private reportsSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

.field private resHeights:[I

.field private resNote:Landroid/widget/TextView;

.field private resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

.field private resValue:Landroid/widget/TextView;

.field private final root:Landroid/view/View;

.field private final subtitle:Landroid/widget/TextView;

.field private tab:I

.field private final tabs:[Lru/stalker/anomaly/SettingsWidgets$TabView;

.field private final texFloor:I

.field private final title:Landroid/widget/TextView;

.field private values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$FTJYcytZ3mZUoLiNLJsteeHdE_U(Lru/stalker/anomaly/SettingsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->showFaq()V

    return-void
.end method

.method public static synthetic $r8$lambda$f7k5BylDHW7nXf5MU7Vovfawrbk(Lru/stalker/anomaly/SettingsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->askResetAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/anomaly/SettingsPage;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pStatus(Lru/stalker/anomaly/SettingsPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SettingsPage;->p2pStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pTick(Lru/stalker/anomaly/SettingsPage;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pTotal(Lru/stalker/anomaly/SettingsPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SettingsPage;->p2pTotal:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pUi(Lru/stalker/anomaly/SettingsPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SettingsPage;->p2pUi:Landroid/os/Handler;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 31

    .line 58
    const-string v4, "\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    const-string v5, "\u041f\u0440\u043e\u0447\u0435\u0435"

    const-string v0, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430"

    const-string v1, "\u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438"

    const-string v2, "\u042d\u0444\u0444\u0435\u043a\u0442\u044b"

    const-string v3, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SettingsPage;->TABS:[Ljava/lang/String;

    const/4 v0, 0x6

    .line 59
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/anomaly/SettingsPage;->ICONS:[I

    .line 60
    const-string v5, "\u0421\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438, \u043e\u0431\u0437\u043e\u0440, \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f \u0438 \u0433\u0435\u0439\u043c\u043f\u0430\u0434"

    const-string v6, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u044f\u0437\u044b\u043a \u0438 \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0438"

    const-string v1, "\u041d\u0430\u0431\u043e\u0440 \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u0438\u043b\u0438 \u043a\u0430\u0436\u0434\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e"

    const-string v2, "\u0421\u0430\u043c\u043e\u0435 \u0442\u044f\u0436\u0451\u043b\u043e\u0435 \u2014 \u0441\u043e\u043b\u043d\u0446\u0435, \u0435\u0433\u043e \u0442\u0435\u043d\u0438 \u0438 \u0437\u0430\u0442\u0435\u043d\u0435\u043d\u0438\u0435"

    const-string v3, "\u041a\u0430\u0436\u0434\u044b\u0439 \u044d\u0444\u0444\u0435\u043a\u0442 \u2014 \u0435\u0449\u0451 \u043e\u0434\u0438\u043d \u043f\u0440\u043e\u0445\u043e\u0434 \u043f\u043e \u043a\u0430\u0434\u0440\u0443"

    const-string v4, "\u041f\u043e\u0447\u0442\u0438 \u0431\u0435\u0437 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SettingsPage;->SUBTITLES:[Ljava/lang/String;

    .line 69
    const-string v11, "r__optimize_shadow_geom"

    const-string v12, "r__detail_height"

    const-string v1, "#res"

    const-string v2, "#fps"

    const-string v3, "rs_vis_distance"

    const-string v4, "r__geometry_lod"

    const-string v5, "r__detail_density"

    const-string v6, "r__detail_radius"

    const-string v7, "texture_lod"

    const-string v8, "r__tf_aniso"

    const-string v9, "r__optimize_static_geom"

    const-string v10, "r__optimize_dynamic_geom"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    const-string v12, "ai_use_torch_dynamic_lights"

    const-string v13, "r2_slight_fade"

    const-string v1, "renderer"

    const-string v2, "r2_sun"

    const-string v3, "r2_sun_details"

    const-string v4, "r2_sun_quality"

    const-string v5, "rs_sun_shadows_auto"

    const-string v6, "r2_smap_size"

    const-string v7, "r2_ssao"

    const-string v8, "r2_sun_shafts"

    const-string v9, "r2_sunshafts_mode"

    const-string v10, "r2_volumetric_lights"

    const-string v11, "r__lens_flares"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    const-string v9, "r__rain_drops"

    const-string v10, "g_3d_scopes"

    const-string v2, "r3_water_refl"

    const-string v3, "r2_ls_squality"

    const-string v4, "r2_dof_enable"

    const-string v5, "r2_steep_parallax"

    const-string v6, "r2_soft_particles"

    const-string v7, "r2_soft_water"

    const-string v8, "r2_ls_bloom_fast"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    const-string v13, "rs_fps"

    const-string v14, "mouse_invert"

    const-string v3, "rs_c_brightness"

    const-string v4, "rs_c_contrast"

    const-string v5, "rs_c_gamma"

    const-string v6, "r__exposure"

    const-string v7, "r__saturation"

    const-string v8, "r__gamma"

    const-string v9, "ui_text_scale"

    const-string v10, "hud_crosshair_style"

    const-string v11, "fov"

    const-string v12, "hud_fov"

    filled-new-array/range {v3 .. v14}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SettingsPage;->LAYOUT:[[Ljava/lang/String;

    .line 940
    const-string v29, "pad_force"

    const-string v30, "ctrl_panel_tab"

    const-string v1, "render_height"

    const-string v2, "fps_idx"

    const-string v3, "nointro"

    const-string v4, "vibro"

    const-string v5, "pause_shop"

    const-string v6, "audio_safe"

    const-string v7, "keep_gfx"

    const-string v8, "gl_strict"

    const-string v9, "look_sens"

    const-string v10, "btn_scale"

    const-string v11, "btn_alpha"

    const-string v12, "joy_static"

    const-string v13, "third_person"

    const-string v14, "hold_refire"

    const-string v15, "lean_toggle"

    const-string v16, "aim_hold"

    const-string v17, "squad_hud"

    const-string v18, "help_call"

    const-string v19, "help_call_x"

    const-string v20, "help_call_y"

    const-string v21, "legend_plaques"

    const-string v22, "quiet_play"

    const-string v23, "plaque_scale"

    const-string v24, "touch_windows_on"

    const-string v25, "ctrl_scheme"

    const-string v26, "ctl_snap"

    const-string v27, "pad_hide"

    const-string v28, "pad_hide_joy"

    filled-new-array/range {v1 .. v30}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SettingsPage;->RESET_ALL_KEYS:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/SettingsPage$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 114
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 82
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/SettingsPage;->io:Ljava/util/concurrent/ExecutorService;

    .line 84
    sget-object v3, Lru/stalker/anomaly/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v4, v3

    new-array v4, v4, [Lru/stalker/anomaly/SettingsWidgets$TabView;

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage;->tabs:[Lru/stalker/anomaly/SettingsWidgets$TabView;

    .line 85
    array-length v3, v3

    new-array v3, v3, [Landroid/view/View;

    iput-object v3, v0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    .line 89
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/SettingsPage;->bound:Ljava/util/List;

    .line 90
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/SettingsPage;->cards:Ljava/util/List;

    .line 91
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    const/4 v3, -0x1

    .line 92
    iput v3, v0, Lru/stalker/anomaly/SettingsPage;->tab:I

    const/4 v4, 0x0

    .line 93
    new-array v5, v4, [I

    iput-object v5, v0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    .line 1000
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v5, v0, Lru/stalker/anomaly/SettingsPage;->p2pUi:Landroid/os/Handler;

    .line 1001
    new-instance v5, Lru/stalker/anomaly/SettingsPage$1;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/SettingsPage$1;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    iput-object v5, v0, Lru/stalker/anomaly/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    .line 115
    iput-object v1, v0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    .line 116
    iput-object v2, v0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    .line 117
    invoke-interface {v2}, Lru/stalker/anomaly/SettingsPage$Host;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    .line 118
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lru/stalker/anomaly/GameFiles;->textureFloor(J)I

    move-result v5

    iput v5, v0, Lru/stalker/anomaly/SettingsPage;->texFloor:I

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x231b19

    .line 119
    const-string v7, ""

    invoke-direct {v0, v7, v5, v6, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    .line 121
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 124
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 125
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x3ff4f4f8

    const v11, -0xff4f4f8

    const v12, 0xb0b08

    filled-new-array {v12, v10, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42080000    # 34.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v9

    invoke-direct {v8, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 129
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 130
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x29f2f3f7

    const v11, -0x19f7f7fa

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 135
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 136
    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    invoke-virtual {v8, v4, v12, v4, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 137
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v14, -0xf6f6f9

    const v15, -0xf1f2f6

    filled-new-array {v14, v15}, [I

    move-result-object v14

    invoke-direct {v12, v13, v14}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 138
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 140
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x41600000    # 14.0f

    .line 141
    invoke-direct {v0, v14}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v14

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v15

    invoke-virtual {v12, v14, v4, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 142
    new-instance v14, Landroid/widget/ImageView;

    invoke-direct {v14, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v15, 0x7f010076

    .line 143
    invoke-virtual {v14, v15}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 144
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41f00000    # 30.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v15, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    const-string v11, "\u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    const/high16 v13, 0x41800000    # 16.0f

    const v14, -0x161d13

    invoke-direct {v0, v11, v13, v14, v10}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const v15, 0x3e23d70a    # 0.16f

    .line 146
    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 147
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v15, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    .line 148
    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    iput v4, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 149
    invoke-virtual {v12, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v15

    invoke-direct {v4, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 152
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v15, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v13, 0xd98037

    const v11, -0x55267fc9

    filled-new-array {v13, v11, v13}, [I

    move-result-object v13

    invoke-direct {v12, v15, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v12, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 154
    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v15

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v9

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v3

    invoke-virtual {v12, v15, v11, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 155
    invoke-virtual {v8, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v4, 0x0

    .line 158
    :goto_0
    sget-object v9, Lru/stalker/anomaly/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v11, v9

    if-ge v4, v11, :cond_0

    .line 159
    new-instance v11, Lru/stalker/anomaly/SettingsWidgets$TabView;

    sget-object v12, Lru/stalker/anomaly/SettingsPage;->ICONS:[I

    aget v12, v12, v4

    aget-object v9, v9, v4

    invoke-direct {v11, v1, v12, v9}, Lru/stalker/anomaly/SettingsWidgets$TabView;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 161
    new-instance v9, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda2;

    invoke-direct {v9, v0, v4}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/SettingsPage;I)V

    invoke-virtual {v11, v9}, Lru/stalker/anomaly/SettingsWidgets$TabView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v9, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iget-object v9, v0, Lru/stalker/anomaly/SettingsPage;->tabs:[Lru/stalker/anomaly/SettingsWidgets$TabView;

    aput-object v11, v9, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 165
    :cond_0
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 166
    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 167
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 168
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v3, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    const-string v3, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v4, 0x42200000    # 40.0f

    invoke-interface {v2, v3, v9, v4}, Lru/stalker/anomaly/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x41700000    # 15.0f

    .line 170
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 171
    new-instance v4, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda3;

    invoke-direct {v4, v2}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 173
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v15

    invoke-virtual {v2, v11, v13, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 174
    invoke-virtual {v8, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x432c0000    # 172.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v3

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v3, -0xdbdde6

    .line 177
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 178
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    invoke-direct {v3, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 182
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 183
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v8

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    const/4 v9, 0x0

    invoke-virtual {v2, v3, v8, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 184
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 186
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 187
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 188
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 189
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 191
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41a80000    # 21.0f

    const v9, -0x161d13

    .line 192
    invoke-direct {v0, v7, v4, v9, v10}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage;->title:Landroid/widget/TextView;

    const v9, 0x3df5c28f    # 0.12f

    .line 193
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 194
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 195
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v4, 0x41300000    # 11.0f

    const v12, -0x267fc9

    .line 196
    const-string v13, "\u0421\u0412\u041e\u0418 \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    invoke-direct {v0, v13, v4, v12, v10}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage;->badge:Landroid/widget/TextView;

    .line 197
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 198
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v12, 0x41200000    # 10.0f

    .line 199
    invoke-direct {v0, v12}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    int-to-float v12, v13

    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v12, 0x3f800000    # 1.0f

    .line 200
    invoke-direct {v0, v12}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    const v12, -0x55267fc9

    invoke-virtual {v9, v13, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const v12, 0x22d98037

    .line 201
    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 202
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x41100000    # 9.0f

    .line 203
    invoke-direct {v0, v9}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v9

    const/high16 v15, 0x40400000    # 3.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v15

    invoke-virtual {v4, v12, v13, v9, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 204
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41200000    # 10.0f

    .line 205
    invoke-direct {v0, v12}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 206
    invoke-virtual {v11, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0x72655f

    const/4 v9, 0x0

    const/high16 v11, 0x41400000    # 12.0f

    .line 208
    invoke-direct {v0, v7, v11, v4, v9}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage;->subtitle:Landroid/widget/TextView;

    .line 209
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 210
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 211
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    new-instance v4, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;

    invoke-direct {v4, v1}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage;->meter:Lru/stalker/anomaly/SettingsWidgets$LoadMeter;

    .line 214
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41400000    # 12.0f

    .line 215
    invoke-direct {v0, v11}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 216
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    .line 219
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v1, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 220
    invoke-direct {v0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 221
    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    iput-object v5, v0, Lru/stalker/anomaly/SettingsPage;->root:Landroid/view/View;

    const/4 v9, 0x0

    .line 225
    :goto_1
    sget-object v1, Lru/stalker/anomaly/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v9, v2, :cond_1

    .line 226
    iget-object v1, v0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SettingsPage;->buildTab(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/SettingsPage;->scroll(Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v2

    aput-object v2, v1, v9

    .line 227
    iget-object v1, v0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v1, v1, v9

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 228
    iget-object v1, v0, Lru/stalker/anomaly/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v2, v2, v9

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v3, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 230
    :cond_1
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsPage;->reload()V

    .line 231
    array-length v1, v1

    sub-int/2addr v1, v10

    iget-object v2, v0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "settings_tab"

    const/4 v9, 0x0

    invoke-interface {v2, v3, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1, v9}, Lru/stalker/anomaly/SettingsPage;->showTab(IZ)V

    return-void
.end method

.method private actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 8

    .line 727
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 728
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 729
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 730
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 731
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 732
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41680000    # 14.5f

    const v7, -0x161d13

    .line 733
    invoke-direct {p0, p1, v6, v7, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v6, -0x72655f

    .line 734
    invoke-direct {p0, p2, p1, v6, v2}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v4, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, p2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41d00000    # 26.0f

    const p2, -0x1361a2

    .line 736
    const-string v2, "\u203a"

    invoke-direct {p0, v2, p1, p2, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 737
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 738
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 739
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 740
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 741
    new-instance p1, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0, p3}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/SettingsPage;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private applyPreset(I)V
    .locals 3

    .line 361
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->busy()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 362
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->preset(I)Ljava/util/Map;

    move-result-object v0

    .line 363
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 364
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->save(Ljava/util/Map;)V

    .line 366
    sget-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_RES:[I

    aget p1, v0, p1

    .line 367
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->renderHeight()I

    move-result v0

    const/4 v1, 0x1

    if-lez p1, :cond_2

    if-eqz v0, :cond_1

    if-le v0, p1, :cond_2

    .line 368
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->screenSize()[I

    move-result-object v0

    aget v0, v0, v1

    if-ge p1, v0, :cond_2

    .line 369
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "render_height"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 370
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v2, v2

    if-le v2, v1, :cond_2

    .line 371
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SettingsPage;->resIndex(I)I

    move-result p1

    int-to-float p1, p1

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v2, v2

    sub-int/2addr v2, v1

    int-to-float v2, v2

    div-float/2addr p1, v2

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setValue(F)V

    .line 372
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateRes()V

    .line 375
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SettingsPage$Bound;

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/SettingsPage;->bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V

    goto :goto_0

    .line 376
    :cond_3
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->updateDerived(Z)V

    .line 377
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateHeader()V

    return-void
.end method

.method private askResetAll()V
    .locals 3

    .line 947
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const v2, 0x10302d1

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438?"

    .line 948
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u043a\u043d\u043e\u043f\u043e\u043a \u0432\u0441\u0435\u0445 \u0441\u0445\u0435\u043c \u0438 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u044d\u0442\u043e\u0439 \u0438\u0433\u0440\u044b \u0441\u0442\u0430\u043d\u0443\u0442 \u043a\u0430\u043a \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438. \u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u043c\u043e\u0434\u044b, \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0438 \u043f\u043e\u043a\u0443\u043f\u043a\u0438 \u043d\u0435 \u0442\u0440\u043e\u0433\u0430\u044e\u0442\u0441\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u0437\u0430\u0440\u0430\u043d\u0435\u0435 \u043c\u043e\u0436\u043d\u043e \u0432 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0438\u00bb \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u2014 \u0432 \u0444\u0430\u0439\u043b\u00bb."

    .line 949
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    .line 952
    const-string v2, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 953
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 954
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V
    .locals 6

    .line 447
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    iget-object v1, v1, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 448
    iget-object v1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v2, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    invoke-virtual {v2, v0}, Lru/stalker/anomaly/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    iget-object v5, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    iget-boolean v5, v5, Lru/stalker/anomaly/GameSettings$Opt;->cheapWhenOn:Z

    if-eq v2, v5, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-virtual {v1, v3, p2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 449
    :cond_2
    iget-object v1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    iget-object v2, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    invoke-virtual {v2, v0}, Lru/stalker/anomaly/GameSettings$Opt;->index(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2, p2}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 450
    :cond_3
    iget-object p2, p1, Lru/stalker/anomaly/SettingsPage$Bound;->sl:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    if-eqz p2, :cond_4

    iget-object p2, p1, Lru/stalker/anomaly/SettingsPage$Bound;->sl:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    iget-object v1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    invoke-virtual {v1, v0}, Lru/stalker/anomaly/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {p2, v1}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setValue(F)V

    .line 451
    :cond_4
    iget-object p2, p1, Lru/stalker/anomaly/SettingsPage$Bound;->value:Landroid/widget/TextView;

    if-eqz p2, :cond_5

    iget-object p2, p1, Lru/stalker/anomaly/SettingsPage$Bound;->value:Landroid/widget/TextView;

    iget-object p1, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/GameSettings$Opt;->display(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    return-void
.end method

.method private buildControls(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 628
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 630
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda21;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u0421\u0445\u0435\u043c\u0430 \u0438 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430"

    const-string v3, "\u041f\u044f\u0442\u044c \u0441\u0445\u0435\u043c \u0441 \u043f\u0440\u0438\u043c\u0435\u0440\u043a\u043e\u0439, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043a\u043d\u043e\u043f\u043e\u043a, \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-direct {p0, v1, v3, v2}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 631
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda26;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda26;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u0413\u0435\u0439\u043c\u043f\u0430\u0434"

    const-string v3, "\u041d\u0430\u0437\u043d\u0430\u0447\u0438\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0438 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u0430"

    invoke-direct {p0, v1, v3, v2}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v7, 0x12c

    const/16 v8, 0x64

    .line 632
    const-string v3, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043e\u0431\u0437\u043e\u0440\u0430"

    const-string v4, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u0430 \u043a\u0430\u043c\u0435\u0440\u044b \u043f\u0430\u043b\u044c\u0446\u0435\u043c"

    const-string v5, "look_sens"

    const/16 v6, 0xa

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lru/stalker/anomaly/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v7, 0x64

    const/16 v8, 0x32

    .line 633
    const-string v3, "\u041f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u044c \u043e\u0431\u0437\u043e\u0440\u0430"

    const-string v4, "\u0421\u0433\u043b\u0430\u0436\u0438\u0432\u0430\u0435\u0442 \u043f\u043e\u0432\u043e\u0440\u043e\u0442 \u043f\u0430\u043b\u044c\u0446\u0435\u043c \u0438 \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f\u043e\u043c; 0% \u2014 \u043c\u0433\u043d\u043e\u0432\u0435\u043d\u043d\u043e"

    const-string v5, "look_smooth"

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lru/stalker/anomaly/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v7, 0xa0

    const/16 v8, 0x64

    .line 635
    const-string v3, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043a\u043d\u043e\u043f\u043e\u043a"

    const-string v4, "\u0421\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435 \u0438\u0433\u0440\u044b"

    const-string v5, "btn_scale"

    const/16 v6, 0x3c

    invoke-direct/range {v2 .. v8}, Lru/stalker/anomaly/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v7, 0x64

    const/16 v8, 0x37

    .line 636
    const-string v3, "\u041d\u0435\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043a\u043d\u043e\u043f\u043e\u043a"

    const-string v4, "\u041d\u0430\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043a\u043d\u043e\u043f\u043a\u0438 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"

    const-string v5, "btn_alpha"

    const/16 v6, 0xf

    invoke-direct/range {v2 .. v8}, Lru/stalker/anomaly/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->schemeTile()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 638
    iget-object v1, v2, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda27;

    invoke-direct {v3, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u041a\u043d\u043e\u043f\u043a\u0438 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    const-string v4, "\u041a\u0430\u043a\u0438\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u0432\u0438\u0434\u043d\u044b \u0432 \u0438\u0433\u0440\u0435 \u0438 \u00ab\u0414\u0435\u0439\u0441\u0442\u0432\u0438\u0435\u00bb \u0432\u0441\u0435\u0433\u0434\u0430 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    invoke-direct {p0, v1, v4, v3}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 639
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 640
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "joy_static"

    const/4 v9, 0x0

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 641
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 642
    const-string v3, "\u0414\u0436\u043e\u0439\u0441\u0442\u0438\u043a \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    const-string v4, "\u041d\u0435 \u0435\u0437\u0434\u0438\u0442 \u0437\u0430 \u043f\u0430\u043b\u044c\u0446\u0435\u043c: \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u2014 \u0441 \u0441\u0430\u043c\u043e\u0433\u043e \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a\u0430. \u0415\u0433\u043e \u043c\u0435\u0441\u0442\u043e \u2014 \u0432 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435 \u043a\u043d\u043e\u043f\u043e\u043a\u00bb"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 643
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 644
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "third_person"

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 645
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda29;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 646
    const-string v3, "\u0412\u0438\u0434 \u043e\u0442 \u0442\u0440\u0435\u0442\u044c\u0435\u0433\u043e \u043b\u0438\u0446\u0430"

    const-string v4, "\u0413\u0435\u0440\u043e\u0439 \u0432\u0438\u0434\u0435\u043d \u0441\u043e \u0441\u043f\u0438\u043d\u044b, \u0447\u0435\u0440\u0435\u0437 \u043f\u043b\u0435\u0447\u043e; \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435 \u2014 \u043e\u0442 \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043b\u0438\u0446\u0430. \u0412 \u0438\u0433\u0440\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u043a\u043d\u043e\u043f\u043a\u0430 \u00ab\u0412\u0418\u0414\u00bb"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 647
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 648
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "hold_refire"

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 649
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 650
    const-string v3, "\u0421\u0442\u0440\u0435\u043b\u044c\u0431\u0430 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435\u043c"

    const-string v4, "\u041f\u0438\u0441\u0442\u043e\u043b\u0435\u0442, \u0434\u0440\u043e\u0431\u043e\u0432\u0438\u043a \u0438 \u043e\u0434\u0438\u043d\u043e\u0447\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u0441\u0442\u0440\u0435\u043b\u044f\u044e\u0442, \u043f\u043e\u043a\u0430 \u0434\u0435\u0440\u0436\u0438\u0442\u0435 \u00ab\u041e\u0413\u041e\u041d\u042c\u00bb"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 652
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "lean_toggle"

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 653
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda31;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 654
    const-string v3, "\u041d\u0430\u043a\u043b\u043e\u043d\u044b \u0431\u0435\u0437 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u044f"

    const-string v4, "\u041a\u043e\u0441\u043d\u0443\u043b\u0438\u0441\u044c \u00abQ\u00bb \u0438\u043b\u0438 \u00abE\u00bb \u2014 \u0433\u0435\u0440\u043e\u0439 \u0432\u044b\u0433\u043b\u044f\u0434\u044b\u0432\u0430\u0435\u0442, \u043a\u043e\u0441\u043d\u0443\u043b\u0438\u0441\u044c \u0435\u0449\u0451 \u0440\u0430\u0437 \u2014 \u0432\u044b\u043f\u0440\u044f\u043c\u0438\u043b\u0441\u044f"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 655
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 656
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "aim_hold"

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 657
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda32;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 658
    const-string v3, "\u041f\u0440\u0438\u0446\u0435\u043b \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435\u043c"

    const-string v4, "\u0414\u0435\u0440\u0436\u0438\u0442\u0435 \u00ab\u041f\u0420\u0418\u0426\u0415\u041b\u00bb \u2014 \u0441\u043c\u043e\u0442\u0440\u0438\u0442\u0435 \u0432 \u043f\u0440\u0438\u0446\u0435\u043b, \u043e\u0442\u043f\u0443\u0441\u0442\u0438\u043b\u0438 \u2014 \u0432\u044b\u0448\u043b\u0438, \u043a\u0430\u043a \u0441 \u043f\u0440\u0430\u0432\u043e\u0439 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u043c\u044b\u0448\u0438"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 659
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 660
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "squad_hud"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 661
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda33;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda33;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 662
    const-string v3, "\u041e\u043a\u043d\u043e \u043e\u0442\u0440\u044f\u0434\u0430"

    const-string v4, "\u0417\u0434\u043e\u0440\u043e\u0432\u044c\u0435 \u043d\u0430\u043d\u044f\u0442\u044b\u0445 \u043d\u0430\u0451\u043c\u043d\u0438\u043a\u043e\u0432 \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b. \u041a\u0430\u0441\u0430\u043d\u0438\u0435 \u0448\u0430\u043f\u043a\u0438 \u00ab\u041e\u0422\u0420\u042f\u0414\u00bb \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442, \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u2014 \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u044c"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 665
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 666
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lru/stalker/anomaly/LiveSync;->on(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 667
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 668
    const-string v3, "\u0416\u0438\u0432\u044b\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b"

    const-string v4, "\u0414\u0432\u043e\u0439\u043d\u0438\u043a\u0438 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u043e\u0445\u043e\u0442\u043d\u0438\u043a\u0438 \u0437\u0430 \u0433\u043e\u043b\u043e\u0432\u043e\u0439. \u0420\u0435\u0439\u0434\u0435\u0440\u044b \u043f\u0440\u0438\u0445\u043e\u0434\u044f\u0442 \u0441\u0440\u0430\u0437\u0443, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u0447\u0443\u0436\u0438\u0435 \u0434\u0432\u043e\u0439\u043d\u0438\u043a\u0438 \u2014 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043f\u043b\u0430\u0442\u043d\u043e\u0433\u043e \u0440\u0435\u0439\u0434\u0430 (\u0440\u0430\u0437\u0434\u0435\u043b \u00ab\u0416\u0438\u0432\u044b\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b\u00bb). \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0438\u0445 \u043d\u0435\u0442 \u043d\u0438 \u0432 \u043e\u0434\u043d\u043e\u0439 \u0438\u0433\u0440\u0435"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 671
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 672
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lru/stalker/anomaly/SocialApi;->plaquesOn(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 673
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda22;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 674
    const-string v3, "\u041f\u043b\u0430\u0448\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434 \u0432 \u0438\u0433\u0440\u0435"

    const-string v4, "\u0427\u0443\u0436\u0438\u0435 \u043e\u0445\u043e\u0442\u044b \u043b\u0435\u0433\u0435\u043d\u0434, \u0430\u043d\u043e\u043d\u0441\u044b \u0438 \u0442\u0430\u0431\u043b\u0438\u0447\u043a\u0438 \u00ab\u0417\u0434\u0435\u0441\u044c \u043f\u0430\u043b\u2026\u00bb \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b. \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0438\u0445 \u043d\u0435\u0442; \u0435\u0441\u043b\u0438 \u043b\u0435\u0433\u0435\u043d\u0434\u0430 \u0438\u0434\u0451\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438, \u044d\u0442\u043e \u0432\u0438\u0434\u043d\u043e \u0432\u0441\u0435\u0433\u0434\u0430"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 677
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 678
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lru/stalker/anomaly/SocialApi;->quiet(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 679
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 680
    const-string v3, "\u0422\u0438\u0445\u0430\u044f \u0438\u0433\u0440\u0430"

    const-string v4, "\u0411\u0435\u0437 \u043f\u043b\u0430\u0448\u0435\u043a \u043b\u0435\u0433\u0435\u043d\u0434, \u043f\u0430\u0432\u0448\u0438\u0445 \u0438 \u00ab\u0416\u0438\u0432\u044b\u0445\u00bb \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b. \u041e\u0431 \u0443\u0433\u0440\u043e\u0437\u0435 \u0432\u0430\u043c \u0441\u043a\u0430\u0436\u0435\u0442 \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v7, 0x82

    const/16 v8, 0x64

    .line 681
    const-string v3, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043f\u043b\u0430\u0448\u0435\u043a"

    const-string v4, "\u041f\u043b\u0430\u0448\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434 \u0438 \u00ab\u0416\u0438\u0432\u044b\u0445\u00bb \u0438 \u043e\u043a\u043d\u043e \u043e\u0442\u0440\u044f\u0434\u0430 \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b"

    const-string v5, "plaque_scale"

    const/16 v6, 0x50

    invoke-direct/range {v2 .. v8}, Lru/stalker/anomaly/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 683
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 684
    iget-object v3, v2, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "touch_windows_on"

    invoke-interface {v3, v4, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v3, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 685
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda24;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 686
    const-string v3, "\u041e\u043a\u043d\u0430 \u0438\u0433\u0440\u044b \u043f\u043e\u0434 \u0442\u0435\u043b\u0435\u0444\u043e\u043d"

    const-string v4, "\u0420\u044e\u043a\u0437\u0430\u043a, \u0442\u043e\u0440\u0433\u043e\u0432\u043b\u044f \u0438 \u0440\u0430\u0437\u0433\u043e\u0432\u043e\u0440 \u043f\u043e\u0434 \u043f\u0430\u043b\u0435\u0446. \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043e\u043a\u043d\u0430 \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435"

    invoke-direct {p0, v3, v4, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 687
    iget-object v1, v2, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda25;

    invoke-direct {v3, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda25;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u0413\u0438\u0440\u043e\u0441\u043a\u043e\u043f \u0438 \u043f\u043e\u043c\u043e\u0449\u044c \u0432 \u043d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0438"

    const-string v4, "\u041d\u0430\u0432\u043e\u0434\u0438\u0442\u044c\u0441\u044f \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-direct {p0, v1, v4, v3}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0x72655f

    .line 689
    const-string v3, "\u0412 \u0438\u0433\u0440\u0435 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u2014 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u00ab\u041c\u0415\u041d\u042e\u00bb. \u0412 \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b: \u043a\u0430\u0441\u0430\u043d\u0438\u0435 \u2014 \u0449\u0435\u043b\u0447\u043e\u043a, \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u2014 \u043f\u0440\u0430\u0432\u044b\u0439 \u0449\u0435\u043b\u0447\u043e\u043a, \u0434\u0432\u0430 \u043f\u0430\u043b\u044c\u0446\u0430 \u2014 \u043f\u0440\u043e\u043a\u0440\u0443\u0442\u043a\u0430. \u0421\u043d\u0438\u043c\u043e\u043a \u044d\u043a\u0440\u0430\u043d\u0430 \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a \u2014 \u0432 \u0438\u0433\u0440\u0435: \u043a\u0440\u0443\u0433 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u0432 \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0421\u043d\u0438\u043c\u043e\u043a \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a\u00bb."

    invoke-direct {p0, v3, v0, v1, v9}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xa

    .line 692
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildOther(Landroid/widget/LinearLayout;)V
    .locals 14

    .line 746
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 747
    const-string v1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/high16 v2, 0x41680000    # 14.5f

    const v3, -0x161d13

    const/4 v4, 0x1

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 748
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 749
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 752
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 753
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 754
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 755
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 756
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    const-string v5, "\u0414\u0440\u0443\u0433\u0430\u044f \u043f\u0430\u043f\u043a\u0430"

    const/high16 v6, 0x42180000    # 38.0f

    invoke-interface {v3, v5, v2, v6}, Lru/stalker/anomaly/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x41600000    # 14.0f

    .line 757
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 758
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v10

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {p0, v12}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    invoke-virtual {v3, v8, v10, v11, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 759
    new-instance v8, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda35;

    invoke-direct {v8, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda35;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 760
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 761
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    const-string v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443"

    invoke-interface {v3, v8, v2, v6}, Lru/stalker/anomaly/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    .line 762
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 763
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v5

    invoke-direct {p0, v9}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v8

    invoke-direct {p0, v12}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v9

    invoke-virtual {v3, v5, v6, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 764
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda40;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda40;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 765
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 766
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 767
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0x8

    .line 768
    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 769
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->p2pTile()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 772
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 774
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda41;

    invoke-direct {v5, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda41;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b"

    const-string v6, "\u0421\u0432\u0435\u0440\u043a\u0430 \u0440\u0430\u0437\u043c\u0435\u0440\u043e\u0432 \u0438 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u044b\u0445 \u0441\u0443\u043c\u043c \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3"

    invoke-direct {p0, v1, v6, v5}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 775
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda42;

    invoke-direct {v5, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u0443\u0437\u044b\u043a\u0443 \u0432 \u041a\u041f\u041a"

    const-string v6, "Ogg Vorbis \u0434\u043b\u044f \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u0430. \u0417\u0430\u043f\u0438\u0441\u044c \u0434\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u0442\u0441\u044f \u043a\u0430\u043a \u0440\u0443\u0447\u043d\u043e\u0439 \u0444\u0430\u0439\u043b \u0438\u0433\u0440\u044b."

    invoke-direct {p0, v1, v6, v5}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 776
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->langTile()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 777
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda43;

    invoke-direct {v5, v1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda43;-><init>(Lru/stalker/anomaly/SettingsPage$Host;)V

    const-string v1, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    const-string v6, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0436\u0443\u0440\u043d\u0430\u043b\u0430 \u0438\u0433\u0440\u044b \u2014 \u0434\u043b\u044f \u043f\u043e\u0438\u0441\u043a\u0430 \u043e\u0448\u0438\u0431\u043e\u043a \u0438 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u0439 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, v1, v6, v5}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 779
    new-instance v1, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda44;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    const-string v5, "\u0427\u0430\u0441\u0442\u044b\u0435 \u0432\u043e\u043f\u0440\u043e\u0441\u044b"

    const-string v6, "\u041a\u043d\u043e\u043f\u043a\u0438 \u0438 \u043a\u043b\u0430\u0432\u0438\u0448\u0438, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043d\u0430 \u0432\u0441\u0435 \u0438\u0433\u0440\u044b, \u0441\u043d\u0438\u043c\u043e\u043a \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a, \u0442\u0438\u0445\u0430\u044f \u0438\u0433\u0440\u0430, \u043e\u0431\u043b\u0430\u043a\u043e, \u043e\u0442\u0440\u044f\u0434 \u0438 \u0441\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 781
    new-instance v1, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda45;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    const-string v5, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v6, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u0438 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u0438 \u2014 \u043a\u0430\u043a \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438. \u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u043c\u043e\u0434\u044b \u0438 \u043f\u043e\u043a\u0443\u043f\u043a\u0438 \u043d\u0435 \u0442\u0440\u043e\u0433\u0430\u044e\u0442\u0441\u044f"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 783
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->introSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    .line 784
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda46;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda46;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 785
    const-string v1, "\u0421\u0440\u0430\u0437\u0443 \u0432 \u043c\u0435\u043d\u044e, \u0431\u0435\u0437 \u0440\u043e\u043b\u0438\u043a\u043e\u0432 \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435"

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->introSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    const-string v6, "\u041f\u0440\u043e\u043f\u0443\u0441\u043a\u0430\u0442\u044c \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0438"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 786
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 787
    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "vibro"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 788
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda47;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda47;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 789
    const-string v5, "\u0412\u0438\u0431\u0440\u0430\u0446\u0438\u044f"

    const-string v6, "\u041e\u0442\u0434\u0430\u0447\u0430 \u043f\u0440\u0438 \u0432\u044b\u0441\u0442\u0440\u0435\u043b\u0435, \u0443\u0434\u0430\u0440\u0430\u0445 \u043f\u043e \u0433\u0435\u0440\u043e\u044e \u0438 \u043d\u0430\u0436\u0430\u0442\u0438\u0438 \u043a\u043d\u043e\u043f\u043e\u043a"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 790
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 791
    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "pause_shop"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 792
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda48;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda48;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 793
    const-string v5, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d \u0432 \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b"

    const-string v6, "\u041a\u043d\u043e\u043f\u043a\u0430 \u00ab\u041c\u0430\u0433\u0430\u0437\u0438\u043d\u00bb \u043f\u043e\u0432\u0435\u0440\u0445 \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b. \u041f\u043e\u043a\u0443\u043f\u043a\u0438 \u0434\u043e\u0441\u0442\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u0438 \u0431\u0435\u0437 \u043d\u0435\u0451"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 794
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->audioSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    .line 795
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda36;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda36;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 796
    const-string v1, "\u0415\u0441\u043b\u0438 \u0437\u0432\u0443\u043a\u0430 \u043d\u0435\u0442, \u0445\u0440\u0438\u043f\u0438\u0442 \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u0434\u0430\u0435\u0442 \u2014 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0438 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->audioSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    const-string v6, "\u0417\u0430\u043f\u0430\u0441\u043d\u043e\u0439 \u0432\u044b\u0432\u043e\u0434 \u0437\u0432\u0443\u043a\u0430"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 799
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 800
    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "keep_gfx"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 801
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda37;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 802
    const-string v5, "\u041d\u0435 \u0443\u043f\u0440\u043e\u0449\u0430\u0442\u044c \u0433\u0440\u0430\u0444\u0438\u043a\u0443 \u0441\u0430\u043c\u043e\u0439"

    const-string v6, "\u041f\u0440\u0438 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0442\u0435\u043d\u0438 \u0441\u043e\u043b\u043d\u0446\u0430 \u0438 \u043b\u0443\u0447\u0438. \u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043a\u0430\u043a \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445, \u043d\u043e \u043a\u0430\u0434\u0440\u043e\u0432 \u043c\u043e\u0436\u0435\u0442 \u0441\u0442\u0430\u0442\u044c \u043c\u0435\u043d\u044c\u0448\u0435"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 804
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->glSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    .line 805
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda38;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda38;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 806
    const-string v1, "\u0414\u043b\u044f \u043f\u043e\u0438\u0441\u043a\u0430 \u043e\u0448\u0438\u0431\u043e\u043a \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438 \u043f\u043e \u043f\u0440\u043e\u0441\u044c\u0431\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438. \u0418\u0433\u0440\u0430 \u043c\u0435\u0434\u043b\u0435\u043d\u043d\u0435\u0435"

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->glSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    const-string v6, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0433\u0440\u0430\u0444\u0438\u043a\u0438"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 807
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->reportsSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    .line 808
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda39;

    invoke-direct {v5}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda39;-><init>()V

    invoke-virtual {v1, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 809
    const-string v1, "\u041f\u043e\u0441\u043b\u0435 \u0432\u044b\u043b\u0435\u0442\u0430 \u2014 \u0442\u0435\u043a\u0441\u0442 \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0431\u0435\u0437 \u043b\u0438\u0447\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445"

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->reportsSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    const-string v6, "\u041e\u0442\u0447\u0451\u0442\u044b \u043e\u0431 \u043e\u0448\u0438\u0431\u043a\u0430\u0445"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 810
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 811
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 812
    invoke-direct {p0, v1, v0}, Lru/stalker/anomaly/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 813
    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 814
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->version()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41300000    # 11.0f

    const v3, -0x75798a

    invoke-direct {p0, v0, v1, v3, v2}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xa

    .line 815
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildTab(I)Landroid/view/View;
    .locals 6

    .line 288
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 289
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 290
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-nez p1, :cond_0

    .line 291
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->presetRow()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    const/4 v1, 0x3

    if-gt p1, v1, :cond_4

    .line 293
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 294
    sget-object v3, Lru/stalker/anomaly/SettingsPage;->LAYOUT:[[Ljava/lang/String;

    aget-object p1, v3, p1

    array-length v3, p1

    :goto_0
    if-ge v2, v3, :cond_3

    aget-object v4, p1, v2

    .line 295
    const-string v5, "#res"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->resTile()Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 296
    :cond_1
    const-string v5, "#fps"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->fpsTile()Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 297
    :cond_2
    invoke-static {v4}, Lru/stalker/anomaly/GameSettings;->opt(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->optTile(Lru/stalker/anomaly/GameSettings$Opt;)Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 299
    :cond_3
    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-object v0

    :cond_4
    const/4 v1, 0x4

    if-ne p1, v1, :cond_5

    .line 301
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->buildControls(Landroid/widget/LinearLayout;)V

    return-object v0

    .line 303
    :cond_5
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->buildOther(Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method private change(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 483
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 484
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 485
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->save(Ljava/util/Map;)V

    const/4 p1, 0x1

    .line 487
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SettingsPage;->updateDerived(Z)V

    .line 488
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateHeader()V

    return-void
.end method

.method private confirmOverCap(Lru/stalker/anomaly/SettingsPage$Bound;Ljava/lang/String;)V
    .locals 4

    .line 463
    invoke-static {}, Lru/stalker/anomaly/Lang;->english()Z

    move-result v0

    .line 464
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    if-eqz v0, :cond_0

    .line 465
    const-string v2, "Texture quality above the limit"

    goto :goto_0

    :cond_0
    const-string v2, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432\u044b\u0448\u0435 \u043f\u0440\u0435\u0434\u0435\u043b\u0430"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 467
    const-string v2, "Anomaly textures are very large. With this much memory the system may close the game in the middle of a session (no error, back to the home screen). If that happens, lower the quality again."

    goto :goto_1

    .line 469
    :cond_1
    const-string v2, "\u0422\u0435\u043a\u0441\u0442\u0443\u0440\u044b Anomaly \u043e\u0447\u0435\u043d\u044c \u043a\u0440\u0443\u043f\u043d\u044b\u0435. \u041f\u0440\u0438 \u0442\u0430\u043a\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0438\u0433\u0440\u0443 \u043f\u043e\u0441\u0440\u0435\u0434\u0438 \u0441\u0435\u0441\u0441\u0438\u0438 (\u0431\u0435\u0437 \u043e\u0448\u0438\u0431\u043a\u0438, \u043f\u0440\u043e\u0441\u0442\u043e \u0432\u044b\u0445\u043e\u0434 \u043d\u0430 \u0440\u0430\u0431\u043e\u0447\u0438\u0439 \u0441\u0442\u043e\u043b). \u0415\u0441\u043b\u0438 \u044d\u0442\u043e \u0441\u043b\u0443\u0447\u0438\u0442\u0441\u044f \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u043d\u0438\u0436\u0435."

    .line 466
    :goto_1
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_2

    .line 471
    const-string v2, "Cancel"

    goto :goto_2

    :cond_2
    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    :goto_2
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda16;

    invoke-direct {v3, p0, p1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/SettingsPage$Bound;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/SettingsPage$Bound;)V

    .line 472
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_3

    .line 473
    const-string v0, "Enable anyway"

    goto :goto_3

    :cond_3
    const-string v0, "\u0412\u0441\u0451 \u0440\u0430\u0432\u043d\u043e \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    :goto_3
    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, p1, p2}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/SettingsPage$Bound;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 479
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private defaults()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 355
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 356
    sget-object v1, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/GameSettings$Opt;

    iget-object v3, v2, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    iget-object v2, v2, Lru/stalker/anomaly/GameSettings$Opt;->def:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private fpsCap()I
    .locals 4

    .line 518
    sget-object v0, Lru/stalker/anomaly/GameFiles;->FPS_LIMITS:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "fps_idx"

    const/4 v3, 0x4

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 519
    sget-object v1, Lru/stalker/anomaly/GameFiles;->FPS_LIMITS:[I

    aget v0, v1, v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x4b

    :cond_0
    return v0
.end method

.method private fpsTile()Landroid/view/View;
    .locals 7

    .line 599
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 600
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 601
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 602
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v3, -0x161d13

    const/4 v4, 0x1

    .line 603
    const-string v5, "\u0427\u0430\u0441\u0442\u043e\u0442\u0430 \u043a\u0430\u0434\u0440\u043e\u0432"

    const/high16 v6, 0x41680000    # 14.5f

    invoke-direct {p0, v5, v6, v3, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    new-instance v3, Lru/stalker/anomaly/SettingsWidgets$CostView;

    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Lru/stalker/anomaly/SettingsWidgets$CostView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x2

    .line 605
    invoke-virtual {v3, v4, v6}, Lru/stalker/anomaly/SettingsWidgets$CostView;->set(IF)V

    .line 606
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 609
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->maxScreenHz()I

    move-result v1

    const/16 v3, 0x3c

    if-le v1, v3, :cond_0

    .line 611
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, " (\u044d\u043a\u0440\u0430\u043d \u0434\u043e "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0446 \u2014 \u00ab\u0410\u0432\u0442\u043e\u00bb \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0438 \u043c\u0435\u043d\u044c\u0448\u0435)"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u00ab\u0410\u0432\u0442\u043e\u00bb \u2014 \u0440\u043e\u0432\u043d\u044b\u0435 \u043a\u0430\u0434\u0440\u044b: \u0438\u0433\u0440\u0430 \u0431\u0435\u0440\u0451\u0442 \u0442\u0443 \u0447\u0430\u0441\u0442\u043e\u0442\u0443 \u044d\u043a\u0440\u0430\u043d\u0430, \u043a\u043e\u0442\u043e\u0440\u0443\u044e \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u0435\u0440\u0436\u0438\u0442 \u0431\u0435\u0437 \u0440\u044b\u0432\u043a\u043e\u0432"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". \u00ab\u042d\u043a\u0440\u0430\u043d\u00bb \u2014 \u0432\u0441\u0435\u0433\u0434\u0430 \u043f\u043e\u043b\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u043e\u0442\u0430 \u044d\u043a\u0440\u0430\u043d\u0430. \u041c\u0435\u043d\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u2014 \u043c\u0435\u043d\u044c\u0448\u0435 \u043d\u0430\u0433\u0440\u0435\u0432"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41380000    # 11.5f

    const v5, -0x72655f

    .line 610
    invoke-direct {p0, v1, v3, v5, v2}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x3

    .line 613
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 614
    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 615
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SegView;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->fpsSeg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    .line 616
    sget-object v2, Lru/stalker/anomaly/GameFiles;->FPS_NAMES:[Ljava/lang/String;

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 617
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->fpsSeg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnPick;)V

    .line 621
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->fpsSeg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private grid(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 320
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 321
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 322
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 325
    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    add-int/lit8 v6, v1, 0x1

    .line 326
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_0

    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 327
    :cond_0
    new-instance v6, Landroid/view/View;

    iget-object v7, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    :goto_1
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 329
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-nez v5, :cond_1

    move v4, v0

    goto :goto_2

    :cond_1
    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    :goto_2
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 330
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic lambda$buildOther$34(Z)V
    .locals 2

    .line 808
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "reports"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic lambda$new$1(Lru/stalker/anomaly/SettingsPage$Host;Landroid/view/View;)V
    .locals 0

    .line 171
    invoke-interface {p0}, Lru/stalker/anomaly/SettingsPage$Host;->back()V

    return-void
.end method

.method static synthetic lambda$optTile$4(Lru/stalker/anomaly/SettingsPage$Bound;Landroid/view/View;)V
    .locals 0

    .line 415
    iget-object p0, p0, Lru/stalker/anomaly/SettingsPage$Bound;->sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->performClick()Z

    return-void
.end method

.method static synthetic lambda$switchTile$36(Lru/stalker/anomaly/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 860
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->performClick()Z

    return-void
.end method

.method private langTile()Landroid/view/View;
    .locals 15

    .line 820
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 821
    const-string v1, "\u042f\u0437\u044b\u043a \u0438\u0433\u0440\u044b"

    const/high16 v2, 0x41680000    # 14.5f

    const v3, -0x161d13

    const/4 v4, 0x1

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 822
    const-string v1, "\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u0438 \u0438\u0433\u0440\u0430 \u2014 \u043d\u0430 \u0440\u0443\u0441\u0441\u043a\u043e\u043c \u0438\u043b\u0438 \u043d\u0430 \u0430\u043d\u0433\u043b\u0438\u0439\u0441\u043a\u043e\u043c"

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x72655f

    const/4 v5, 0x0

    invoke-direct {p0, v1, v2, v3, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x2

    .line 823
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 824
    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 825
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 826
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 827
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "game_lang"

    const-string v7, "rus"

    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "eng"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v3, v6

    goto :goto_0

    :cond_0
    move-object v3, v7

    .line 828
    :goto_0
    const-string v8, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "English"

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    filled-new-array {v7, v6}, [[Ljava/lang/String;

    move-result-object v6

    move v7, v5

    :goto_1
    if-ge v7, v2, :cond_2

    .line 830
    aget-object v8, v6, v7

    aget-object v9, v8, v5

    .line 831
    iget-object v10, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    aget-object v8, v8, v4

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const/high16 v12, 0x42100000    # 36.0f

    invoke-interface {v10, v8, v11, v12}, Lru/stalker/anomaly/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v10, 0x41600000    # 14.0f

    .line 832
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v10, 0x41000000    # 8.0f

    .line 833
    invoke-direct {p0, v10}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {p0, v12}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v12

    invoke-direct {p0, v10}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {p0, v14}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v14

    invoke-virtual {v8, v11, v12, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 834
    new-instance v11, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda20;

    invoke-direct {v11, p0, v9, v3}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/SettingsPage;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 835
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v7, :cond_1

    .line 836
    invoke-direct {p0, v10}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 837
    :cond_1
    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    const/16 v2, 0x8

    .line 839
    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private maxScreenHz()I
    .locals 6

    const/4 v0, 0x0

    .line 588
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 589
    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    .line 591
    invoke-virtual {v1}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v1

    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 592
    :cond_0
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return v0
.end method

.method private mlp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1106
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1107
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private optTile(Lru/stalker/anomaly/GameSettings$Opt;)Landroid/view/View;
    .locals 11

    .line 383
    new-instance v0, Lru/stalker/anomaly/SettingsPage$Bound;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SettingsPage$Bound;-><init>(Lru/stalker/anomaly/SettingsPage-IA;)V

    .line 384
    iput-object p1, v0, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    .line 385
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 386
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 387
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 388
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 389
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->dot:Landroid/view/View;

    .line 390
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x1

    .line 391
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v6, -0x1361a2

    .line 392
    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 393
    iget-object v7, v0, Lru/stalker/anomaly/SettingsPage$Bound;->dot:Landroid/view/View;

    invoke-virtual {v7, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 394
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v8

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v9

    invoke-direct {v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 395
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 396
    iget-object v8, v0, Lru/stalker/anomaly/SettingsPage$Bound;->dot:Landroid/view/View;

    invoke-virtual {v2, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    iget-object v4, p1, Lru/stalker/anomaly/GameSettings$Opt;->label:Ljava/lang/String;

    const/high16 v8, 0x41680000    # 14.5f

    const v9, -0x161d13

    invoke-direct {p0, v4, v8, v9, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 398
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 399
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 400
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v8, v3, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    new-instance v4, Lru/stalker/anomaly/SettingsWidgets$CostView;

    iget-object v8, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v8}, Lru/stalker/anomaly/SettingsWidgets$CostView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->cost:Lru/stalker/anomaly/SettingsWidgets$CostView;

    .line 402
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 403
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v7, 0x41000000    # 8.0f

    .line 404
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 405
    iget-object v7, v0, Lru/stalker/anomaly/SettingsPage$Bound;->cost:Lru/stalker/anomaly/SettingsWidgets$CostView;

    invoke-virtual {v2, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    iget-object v4, p1, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    sget-object v7, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    if-ne v4, v7, :cond_0

    .line 407
    new-instance v4, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v6, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    .line 408
    iget-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    new-instance v6, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda12;

    invoke-direct {v6, p0, p1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/GameSettings$Opt;)V

    invoke-virtual {v4, v6}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 412
    iget-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 414
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 415
    new-instance v4, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda13;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/SettingsPage$Bound;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 416
    :cond_0
    iget-object v4, p1, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    sget-object v7, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    if-ne v4, v7, :cond_1

    .line 417
    const-string v4, ""

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v4, v7, v6, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->value:Landroid/widget/TextView;

    .line 418
    iget-object v4, v0, Lru/stalker/anomaly/SettingsPage$Bound;->value:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 420
    :cond_1
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    iget-object v2, p1, Lru/stalker/anomaly/GameSettings$Opt;->hint:Ljava/lang/String;

    const/high16 v4, 0x41380000    # 11.5f

    const v5, -0x72655f

    invoke-direct {p0, v2, v4, v5, v3}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x2

    .line 422
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 423
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 424
    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    iget-object v2, p1, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    sget-object v3, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    if-ne v2, v3, :cond_2

    .line 426
    new-instance v2, Lru/stalker/anomaly/SettingsWidgets$SegView;

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/anomaly/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/SettingsPage$Bound;->seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    .line 427
    iget-object v2, v0, Lru/stalker/anomaly/SettingsPage$Bound;->seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    iget-object v3, p1, Lru/stalker/anomaly/GameSettings$Opt;->names:[Ljava/lang/String;

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 428
    iget-object v2, v0, Lru/stalker/anomaly/SettingsPage$Bound;->seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, p1, v0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/GameSettings$Opt;Lru/stalker/anomaly/SettingsPage$Bound;)V

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnPick;)V

    .line 432
    iget-object p1, v0, Lru/stalker/anomaly/SettingsPage$Bound;->seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 433
    :cond_2
    iget-object v2, p1, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    sget-object v3, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    if-ne v2, v3, :cond_3

    .line 434
    new-instance v2, Lru/stalker/anomaly/SettingsWidgets$SliderView;

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/anomaly/SettingsWidgets$SliderView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/SettingsPage$Bound;->sl:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    .line 435
    iget-object v2, v0, Lru/stalker/anomaly/SettingsPage$Bound;->sl:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, p1, v0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/GameSettings$Opt;Lru/stalker/anomaly/SettingsPage$Bound;)V

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnSlide;)V

    .line 440
    iget-object p1, v0, Lru/stalker/anomaly/SettingsPage$Bound;->sl:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    :cond_3
    :goto_1
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method private overCap(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    .line 457
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 458
    iget v1, p0, Lru/stalker/anomaly/SettingsPage;->texFloor:I

    if-ge p1, v1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const-string v1, "launcher_anomaly"

    const/4 v2, 0x4

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "tex_over_cap"

    .line 459
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return v0
.end method

.method private p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 8

    .line 1064
    new-instance v0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 1065
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, p4}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    .line 1066
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    if-eqz v1, :cond_0

    move-object v1, p2

    goto :goto_0

    :cond_0
    move-object v1, p3

    .line 1067
    :goto_0
    invoke-direct {p0, p1, v1, v0}, Lru/stalker/anomaly/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    .line 1071
    :try_start_0
    move-object v3, p1

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1072
    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1073
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    :catch_0
    :cond_1
    move-object v5, v1

    .line 1076
    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda10;

    move-object v3, p0

    move-object v6, p2

    move-object v7, p3

    move-object v4, p4

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/SettingsPage;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    return-object p1
.end method

.method private p2pTile()Landroid/view/View;
    .locals 11

    .line 1013
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1014
    const-string v1, "\u041e\u0411\u041c\u0415\u041d \u0424\u0410\u0419\u041b\u0410\u041c\u0418 \u041c\u0415\u0416\u0414\u0423 \u0418\u0413\u0420\u041e\u041a\u0410\u041c\u0418"

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x267fc9

    const/4 v4, 0x1

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    .line 1015
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1016
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1017
    const-string v1, "\u0418\u0433\u0440\u044b \u0438 \u043c\u043e\u0434\u044b (Anomaly, \u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u0430\u044f \u0441\u043e\u043b\u044f\u043d\u043a\u0430\u00bb, \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb, \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb) \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0441\u0440\u0430\u0437\u0443 \u043e\u0442 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u2014 \u0431\u044b\u0441\u0442\u0440\u0435\u0435 \u0438 \u0431\u0435\u0437 \u043e\u0447\u0435\u0440\u0435\u0434\u0435\u0439. \u0421\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f \u0437\u0430\u0448\u0438\u0444\u0440\u043e\u0432\u0430\u043d\u044b, \u043a\u0430\u0436\u0434\u044b\u0439 \u043a\u0443\u0441\u043e\u043a \u0441\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u0441 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u043e\u0439 \u0441\u0443\u043c\u043c\u043e\u0439. \u041f\u043e\u043a\u0430 \u0438\u0434\u0451\u0442 \u0438\u0433\u0440\u0430, \u0440\u0430\u0437\u0434\u0430\u0447\u0438 \u043d\u0435\u0442. \u0420\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u043e, \u0447\u0442\u043e \u0443 \u0432\u0430\u0441 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043e \u0438 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e, \u2014 \u043b\u0438\u0448\u043d\u0435\u0439 \u043f\u0430\u043c\u044f\u0442\u0438 \u0440\u0430\u0437\u0434\u0430\u0447\u0430 \u043d\u0435 \u0437\u0430\u043d\u0438\u043c\u0430\u0435\u0442. \u00ab\u0422\u0435\u043d\u044c\u00bb, \u00ab\u0417\u043e\u0432\u00bb \u0438 \u00ab\u041d\u0435\u0431\u043e\u00bb \u0447\u0435\u0440\u0435\u0437 \u043e\u0431\u043c\u0435\u043d \u043d\u0435 \u0438\u0434\u0443\u0442: \u0438\u0445 \u0444\u0430\u0439\u043b\u044b \u2014 \u0432\u0430\u0448\u0430 \u043a\u043e\u043f\u0438\u044f \u0438\u0433\u0440\u044b."

    const/high16 v2, 0x41380000    # 11.5f

    const v5, -0x72655f

    const/4 v6, 0x0

    invoke-direct {p0, v1, v2, v5, v6}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v5, 0x0

    const v7, 0x3f8ccccd    # 1.1f

    .line 1023
    invoke-virtual {v1, v5, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v5, 0x4

    .line 1024
    invoke-direct {p0, v5}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1025
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1026
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1027
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1029
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0438\u0433\u0440\u044b \u0438 \u043c\u043e\u0434\u044b \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    const-string v8, "p2p_down"

    const-string v9, "\u041a\u0430\u0447\u0430\u0442\u044c \u043e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432"

    const-string v10, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0447\u0430\u0441\u0442\u0438 \u0444\u0430\u0439\u043b\u043e\u0432 \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0443 \u0438\u0433\u0440\u043e\u043a\u043e\u0432, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0435 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/anomaly/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1031
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0432\u044b \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043e\u0442\u0434\u0430\u0451\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u043c \u0438\u0433\u0440\u043e\u043a\u0430\u043c"

    const-string v8, "p2p_seed"

    const-string v9, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0435"

    const-string v10, "\u041f\u043e\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u2014 \u043f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u043c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0431\u044b\u0441\u0442\u0440\u0435\u0435"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/anomaly/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1033
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0432 \u0444\u043e\u043d\u0435 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f"

    const-string v8, "p2p_bg"

    const-string v9, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u043d\u0430 \u0437\u0430\u0440\u044f\u0434\u043a\u0435"

    const-string v10, "\u0412 \u0444\u043e\u043d\u0435, \u043f\u043e\u043a\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0437\u0430\u0440\u044f\u0436\u0430\u0435\u0442\u0441\u044f, \u0431\u0435\u0437 \u0437\u043d\u0430\u0447\u043a\u0430 \u0432 \u0448\u0442\u043e\u0440\u043a\u0435"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/anomaly/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1035
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0440\u0430\u0437\u0434\u0430\u0447\u0430 \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u043e Wi-Fi, \u0442\u0440\u0430\u0444\u0438\u043a \u0442\u0430\u0440\u0438\u0444\u0430 \u043d\u0435 \u0442\u0440\u0430\u0442\u0438\u0442\u0441\u044f"

    const-string v8, "p2p_mobile"

    const-string v9, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u043f\u043e \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u043e\u0439 \u0441\u0435\u0442\u0438"

    const-string v10, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0440\u0430\u0437\u0434\u0430\u0447\u0430 \u0438 \u043f\u043e \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u043e\u0439 \u0441\u0435\u0442\u0438, \u0442\u0440\u0430\u0442\u0438\u0442\u0441\u044f \u0442\u0440\u0430\u0444\u0438\u043a \u0442\u0430\u0440\u0438\u0444\u0430"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/anomaly/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1037
    invoke-direct {p0, v1, v5}, Lru/stalker/anomaly/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    const/4 v5, 0x6

    .line 1038
    invoke-direct {p0, v5}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1040
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1041
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1042
    const-string v5, "\u041e\u0442\u0434\u0430\u0432\u0430\u0442\u044c \u043d\u0435 \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u041c\u0411/\u0441"

    const/high16 v7, 0x41500000    # 13.0f

    const v8, -0x161d13

    invoke-direct {p0, v5, v7, v8, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1043
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1044
    new-instance v4, Lru/stalker/anomaly/SettingsWidgets$SegView;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lru/stalker/anomaly/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    .line 1045
    sget-object v5, Lru/stalker/hub/P2p;->UP_NAMES:[Ljava/lang/String;

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 1046
    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lru/stalker/hub/P2p;->upIndex(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 1047
    new-instance v5, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0, v4}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/SettingsPage;Lru/stalker/anomaly/SettingsWidgets$SegView;)V

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnPick;)V

    .line 1048
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 1049
    invoke-direct {p0, v7}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1050
    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 1051
    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41480000    # 12.5f

    .line 1052
    const-string v5, ""

    invoke-direct {p0, v5, v1, v8, v6}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->p2pStatus:Landroid/widget/TextView;

    .line 1053
    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1054
    invoke-direct {p0, v5, v2, v3, v6}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->p2pTotal:Landroid/widget/TextView;

    const/4 v2, 0x3

    .line 1055
    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1056
    new-instance v1, Lru/stalker/anomaly/SettingsPage$2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SettingsPage$2;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-object v0
.end method

.method private pixelsFactor()F
    .locals 3

    .line 513
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->renderHeight()I

    move-result v1

    invoke-interface {v0, v1}, Lru/stalker/anomaly/SettingsPage$Host;->renderSize(I)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 514
    aget v1, v0, v1

    int-to-float v1, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-float v0, v0

    mul-float/2addr v1, v0

    const v0, 0x49ca8000    # 1658880.0f

    div-float/2addr v1, v0

    return v1
.end method

.method private prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;
    .locals 8

    .line 696
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 697
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 698
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 699
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41680000    # 14.5f

    const v4, -0x161d13

    const/4 v5, 0x1

    .line 700
    invoke-direct {p0, p1, v2, v4, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41600000    # 14.0f

    const v2, -0x1361a2

    .line 701
    const-string v4, ""

    invoke-direct {p0, v4, p1, v2, v5}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 702
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 703
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v0, -0x72655f

    .line 704
    invoke-direct {p0, p2, p1, v0, v1}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v6, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    new-instance p1, Lru/stalker/anomaly/SettingsWidgets$SliderView;

    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Lru/stalker/anomaly/SettingsWidgets$SliderView;-><init>(Landroid/content/Context;)V

    .line 706
    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, p3, p6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p5, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p4, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    sub-int v0, p2, p4

    int-to-float v0, v0

    sub-int v1, p5, p4

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 707
    invoke-virtual {p1, v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setValue(F)V

    .line 708
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "%"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 709
    new-instance v0, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;

    move-object v1, p0

    move-object v5, p3

    move v2, p4

    move v3, p5

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/SettingsPage;IILandroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnSlide;)V

    const/4 p2, 0x3

    .line 714
    invoke-direct {p0, p2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v6, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v6
.end method

.method private presetRow()Landroid/view/View;
    .locals 10

    .line 337
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 338
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v2, v1

    .line 339
    :goto_0
    sget-object v3, Lru/stalker/anomaly/GameSettings;->PRESET_NAMES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 340
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->defaults()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 341
    invoke-static {v2}, Lru/stalker/anomaly/GameSettings;->preset(I)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 342
    new-instance v4, Lru/stalker/anomaly/SettingsWidgets$PresetCard;

    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    sget-object v6, Lru/stalker/anomaly/GameSettings;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v2

    sget-object v7, Lru/stalker/anomaly/GameSettings;->PRESET_NOTES:[Ljava/lang/String;

    aget-object v7, v7, v2

    const/high16 v8, 0x3f400000    # 0.75f

    const/16 v9, 0x3c

    .line 343
    invoke-static {v3, v8, v9}, Lru/stalker/anomaly/GameSettings;->gpuLoad(Ljava/util/Map;FI)F

    move-result v3

    invoke-direct {v4, v5, v6, v7, v3}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)V

    .line 345
    new-instance v3, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda19;

    invoke-direct {v3, p0, v2}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/SettingsPage;I)V

    invoke-virtual {v4, v3}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 346
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_0

    const/high16 v5, 0x40c00000    # 6.0f

    .line 347
    invoke-direct {p0, v5}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 348
    :cond_0
    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->cards:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private px(F)I
    .locals 1

    .line 1112
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private resIndex(I)I
    .locals 5

    .line 565
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->screenSize()[I

    move-result-object v0

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    .line 566
    aget v0, v0, v1

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    .line 568
    :goto_0
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v4, v3

    sub-int/2addr v4, v1

    if-ge v0, v4, :cond_2

    aget v3, v3, v0

    sub-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    aget v4, v4, v2

    sub-int/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-ge v3, v4, :cond_1

    move v2, v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2

    .line 566
    :cond_3
    :goto_1
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length p1, p1

    sub-int/2addr p1, v1

    return p1
.end method

.method private resTile()Landroid/view/View;
    .locals 8

    .line 526
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->screenSize()[I

    move-result-object v0

    .line 527
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 528
    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/SettingsPage$Host;->resSteps()[I

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v3, :cond_1

    aget v7, v2, v5

    aget v6, v0, v6

    if-ge v7, v6, :cond_0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 529
    :cond_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 530
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    move v0, v4

    .line 531
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v3, v2

    if-ge v0, v3, :cond_2

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 533
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 534
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 535
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 536
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41680000    # 14.5f

    const v3, -0x161d13

    .line 537
    const-string v5, "\u0420\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043a\u0430\u0434\u0440\u0430"

    invoke-direct {p0, v5, v2, v3, v6}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 538
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    new-instance v2, Lru/stalker/anomaly/SettingsWidgets$CostView;

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/anomaly/SettingsWidgets$CostView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x3

    .line 540
    invoke-virtual {v2, v3, v7}, Lru/stalker/anomaly/SettingsWidgets$CostView;->set(IF)V

    .line 541
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 542
    invoke-direct {p0, v5}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v5

    iput v5, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 543
    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41600000    # 14.0f

    const v5, -0x1361a2

    .line 544
    const-string v7, ""

    invoke-direct {p0, v7, v2, v5, v6}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resValue:Landroid/widget/TextView;

    .line 545
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41380000    # 11.5f

    const v2, -0x72655f

    .line 547
    invoke-direct {p0, v7, v1, v2, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resNote:Landroid/widget/TextView;

    const/4 v2, 0x2

    .line 548
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 549
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resNote:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 550
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SliderView;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SliderView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    .line 551
    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v2, v2

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setSteps(I)V

    .line 552
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnSlide;)V

    .line 560
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private resetAll()V
    .locals 8

    .line 958
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->busy()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 959
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 960
    sget-object v1, Lru/stalker/anomaly/SettingsPage;->RESET_ALL_KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 961
    :cond_1
    sget-object v1, Lru/stalker/anomaly/ControlsPanel;->RESET_KEYS:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 962
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move v0, v3

    .line 963
    :goto_2
    sget-object v1, Lru/stalker/anomaly/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_4

    .line 964
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, v0, v3}, Lru/stalker/anomaly/TouchControls;->layoutFile(Landroid/content/Context;IZ)Landroid/util/AtomicFile;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/AtomicFile;->delete()V

    .line 965
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, v0, v2}, Lru/stalker/anomaly/TouchControls;->layoutFile(Landroid/content/Context;IZ)Landroid/util/AtomicFile;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v1

    .line 966
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "_gs.txt"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 969
    :cond_4
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->defaults()Ljava/util/Map;

    move-result-object v0

    .line 970
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 971
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->save(Ljava/util/Map;)V

    .line 972
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v1, v1

    if-le v1, v2, :cond_5

    .line 973
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/SettingsPage$Host;->renderHeight()I

    move-result v1

    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->resIndex(I)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v4, v4

    sub-int/2addr v4, v2

    int-to-float v4, v4

    div-float/2addr v1, v4

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setValue(F)V

    .line 974
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateRes()V

    .line 976
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->fpsSeg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    const/4 v1, 0x4

    if-eqz v0, :cond_6

    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "fps_idx"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v0, v4, v3}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 977
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/SettingsPage$Bound;

    invoke-direct {p0, v4, v2}, Lru/stalker/anomaly/SettingsPage;->bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V

    goto :goto_3

    .line 978
    :cond_7
    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->updateDerived(Z)V

    :goto_4
    const/4 v0, 0x5

    if-gt v1, v0, :cond_8

    .line 981
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v0, v0, v1

    .line 982
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->buildTab(I)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->scroll(Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v4

    .line 983
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 984
    iget-object v5, p0, Lru/stalker/anomaly/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 985
    iget-object v6, p0, Lru/stalker/anomaly/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 986
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 987
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    aput-object v4, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 989
    :cond_8
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->introSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nointro"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 990
    :cond_9
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->audioSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_a

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "audio_safe"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 991
    :cond_a
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->glSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gl_strict"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 992
    :cond_b
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->reportsSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 993
    :cond_c
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateHeader()V

    .line 994
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d\u044b \u043a \u043d\u0430\u0447\u0430\u043b\u044c\u043d\u044b\u043c"

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private save(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 492
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 493
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    .line 494
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/SettingsPage;Ljava/io/File;Ljava/util/Map;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private schemeTile()Landroid/view/View;
    .locals 4

    .line 720
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/anomaly/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v0

    .line 721
    sget-object v1, Lru/stalker/anomaly/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    aget-object v1, v1, v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0445\u0435\u043c\u0430 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/anomaly/TouchControls;->SCHEME_NOTES:[Ljava/lang/String;

    aget-object v0, v2, v0

    new-instance v2, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SettingsPage;)V

    invoke-direct {p0, v1, v0, v2}, Lru/stalker/anomaly/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private scroll(Landroid/view/View;)Landroid/widget/ScrollView;
    .locals 2

    .line 309
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 310
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v1, 0x1

    .line 311
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 312
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    const/4 v1, 0x2

    .line 313
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 314
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private showFaq()V
    .locals 6

    .line 924
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 925
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 926
    const-string v2, "\u041a\u041d\u041e\u041f\u041a\u0418 \u041d\u0410 \u042d\u041a\u0420\u0410\u041d\u0415\n\u0412 \u0438\u0433\u0440\u0435 \u2014 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u00ab\u041c\u0415\u041d\u042e\u00bb \u0438\u043b\u0438 \u043a\u0440\u0443\u0433 \u0441 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u043e\u043c \u0432 \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b. \u0412 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435 \u2014 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u0421\u0445\u0435\u043c\u0430 \u0438 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430\u00bb. \u0420\u0430\u0437\u043c\u0435\u0440 \u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u2014 \u0442\u0430\u043c \u0436\u0435, \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb.\n\n\u0421\u0412\u041e\u0418 \u041a\u041d\u041e\u041f\u041a\u0418 \u00ab\u041a\u041b\u0410\u0412\u0418\u0428\u0410 1\u20138\u00bb\n\u0421\u0432\u043e\u0435\u0439 \u043a\u043d\u043e\u043f\u043a\u0435 \u00ab\u041a\u043b\u0430\u0432\u0438\u0448\u0430 1\u20138\u00bb \u043a\u043b\u0430\u0432\u0438\u0448\u0430 \u0432\u044b\u0431\u0438\u0440\u0430\u0435\u0442\u0441\u044f \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435: \u0432\u044b\u0434\u0435\u043b\u0438\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0443 \u2014 \u00ab\u041a\u041b\u0410\u0412\u0418\u0428\u0410\u00bb \u043d\u0430 \u043f\u0430\u043d\u0435\u043b\u0438.\n\n\u041e\u0414\u041d\u0410 \u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0410 \u041d\u0410 \u0412\u0421\u0415 \u0418\u0413\u0420\u042b\n\u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u2014 \u0432 \u0444\u0430\u0439\u043b\u00bb. \u0412 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u0435 (\u0438\u043b\u0438 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438) \u2014 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u2014 \u0438\u0437 \u0444\u0430\u0439\u043b\u0430\u00bb.\n\n\u0421\u041d\u0418\u041c\u041e\u041a \u042d\u041a\u0420\u0410\u041d\u0410 \u0411\u0415\u0417 \u041a\u041d\u041e\u041f\u041e\u041a\n\u0412 \u0438\u0433\u0440\u0435: \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b \u2192 \u043a\u0440\u0443\u0433 \u0441 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u043e\u043c \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0421\u043d\u0438\u043c\u043e\u043a \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a\u00bb. \u0420\u0435\u0436\u0438\u043c \u0441\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u043a\u043d\u043e\u043f\u043a\u0438, \u0448\u043a\u0430\u043b\u044b \u0438 \u043f\u0440\u0438\u0446\u0435\u043b. \u041a\u0430\u0441\u0430\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441.\n\n\u041c\u0415\u0428\u0410\u042e\u0422 \u041f\u041b\u0410\u0428\u041a\u0418 \u041f\u041e\u0412\u0415\u0420\u0425 \u0418\u0413\u0420\u042b\n\u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u0422\u0438\u0445\u0430\u044f \u0438\u0433\u0440\u0430\u00bb \u2014 \u0431\u0435\u0437 \u043f\u043b\u0430\u0448\u0435\u043a \u043b\u0435\u0433\u0435\u043d\u0434 \u0438 \u00ab\u0416\u0438\u0432\u044b\u0445 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb. \u0422\u0430\u043c \u0436\u0435 \u00ab\u0420\u0430\u0437\u043c\u0435\u0440 \u043f\u043b\u0430\u0448\u0435\u043a\u00bb.\n\n\u041f\u0415\u0420\u0415\u041d\u041e\u0421 \u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u0419\n\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 openxray/appdata \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b. \u0415\u0441\u043b\u0438 \u0443 \u0441\u0431\u043e\u0440\u043a\u0438 \u043c\u043e\u0434\u043e\u0432 \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0438 \u043c\u043e\u0434\u044b \u0438\u0437 db/mobile_mods. \u041e\u0431\u043b\u0430\u0447\u043d\u044b\u0445 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439 \u0443 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u043f\u043e\u043a\u0430 \u043d\u0435\u0442.\n\n\u041a\u041f\u041a, \u041a\u0410\u0420\u0422\u0410 \u0418 \u0417\u0410\u0414\u0410\u041d\u0418\u042f\n\u041f\u043e\u043b\u043e\u0436\u0438\u0442\u0435 \u041a\u041f\u041a \u0432 \u0435\u0433\u043e \u0441\u043b\u043e\u0442 \u0438 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0443 \u0440\u044e\u043a\u0437\u0430\u043a\u0430. \u0412 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u0433\u0440\u044b \u00ab\u0412\u0438\u0434\u0435\u043e\u00bb \u2192 \u00ab\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u00bb \u043c\u043e\u0436\u043d\u043e \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u041a\u041f\u041a \u0432 \u0440\u0443\u043a\u0435 \u0438 \u043c\u0438\u043d\u0438-\u043a\u0430\u0440\u0442\u0443. \u041d\u0430 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u0435 \u041a\u041f\u041a \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u043b\u0435\u0432\u044b\u0439 \u0431\u0430\u043c\u043f\u0435\u0440, \u0440\u044e\u043a\u0437\u0430\u043a \u2014 \u043f\u0440\u0430\u0432\u044b\u0439. \u041a\u043d\u043e\u043f\u043a\u0438 \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u0430.\n\n\u0411\u042b\u0421\u0422\u0420\u041e\u0415 \u041f\u0415\u0420\u0415\u041c\u0415\u0429\u0415\u041d\u0418\u0415\n\u0415\u0441\u043b\u0438 \u043e\u043d\u043e \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u043e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u0433\u0440\u044b, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043a\u0430\u0440\u0442\u0443 \u0438 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0437\u0435\u043b\u0451\u043d\u0443\u044e \u043c\u0435\u0442\u043a\u0443 \u043e\u0442\u043a\u0440\u044b\u0442\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430. \u0412 \u0431\u043e\u044e, \u0432\u043e \u0432\u0440\u0435\u043c\u044f \u0432\u044b\u0431\u0440\u043e\u0441\u0430 \u0438\u043b\u0438 \u0441 \u043f\u0435\u0440\u0435\u0433\u0440\u0443\u0437\u043e\u043c \u043f\u0435\u0440\u0435\u043c\u0435\u0449\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e.\n\n\u041f\u0420\u0418\u0426\u0415\u041b \u0418 \u041a\u0410\u0414\u0420\u042b\n\u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u0437\u0430\u043c\u0435\u0434\u043b\u044f\u0435\u0442\u0441\u044f \u043f\u0440\u0438 \u043f\u0440\u0438\u0446\u0435\u043b\u0438\u0432\u0430\u043d\u0438\u0438, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u042d\u0444\u0444\u0435\u043a\u0442\u044b\u00bb \u0438 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u00ab\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0432\u043d\u0443\u0442\u0440\u0438 3D-\u043f\u0440\u0438\u0446\u0435\u043b\u0430\u00bb. \u0412\u0442\u043e\u0440\u043e\u0439 \u043f\u0440\u0438\u0446\u0435\u043b, \u0435\u0441\u043b\u0438 \u043e\u043d \u0435\u0441\u0442\u044c \u0443 \u0441\u0442\u0432\u043e\u043b\u0430, \u0432\u044b\u0431\u0438\u0440\u0430\u0435\u0442\u0441\u044f \u0432 \u043c\u0435\u043d\u044e \u043e\u0440\u0443\u0436\u0438\u044f.\n\n\u0421\u0412\u041e\u042f \u041c\u0423\u0417\u042b\u041a\u0410 \u0412 \u041a\u041f\u041a\n\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u041f\u0440\u043e\u0447\u0435\u0435\u00bb \u2192 \u00ab\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u0443\u0437\u044b\u043a\u0443 \u0432 \u041a\u041f\u041a\u00bb \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 Ogg Vorbis (.ogg). \u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041a\u041f\u041a \u2192 \u00ab\u0420\u0430\u0434\u0438\u043e\u00bb \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u0439 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442. \u0424\u0430\u0439\u043b\u044b \u0432 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u0431\u0443\u0434\u0443\u0442 \u0441\u0447\u0438\u0442\u0430\u0442\u044c\u0441\u044f \u0440\u0443\u0447\u043d\u044b\u043c\u0438 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f\u043c\u0438.\n\n\u0421\u0412\u041e\u042f \u0413\u0420\u0423\u041f\u041f\u0418\u0420\u041e\u0412\u041a\u0410\n\u0415\u0451 \u043c\u043e\u0436\u043d\u043e \u043e\u0441\u043d\u043e\u0432\u0430\u0442\u044c \u0441 \u043c\u043e\u0434\u043e\u043c Factions of the Zone. \u041d\u0430\u0439\u0434\u0438\u0442\u0435 \u0435\u0433\u043e \u0432 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb \u2192 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb, \u0430 \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043c\u043e\u0434\u0430.\n\n\u041f\u0415\u0420\u0412\u042b\u0415 \u0428\u0410\u0413\u0418 \u0412 \u0417\u041e\u041d\u0415\n\u0414\u043b\u044f \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u044f \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043b\u0451\u0433\u043a\u0443\u044e \u0441\u043b\u043e\u0436\u043d\u043e\u0441\u0442\u044c \u0438 \u0441\u044e\u0436\u0435\u0442\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c. \u0412\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u043f\u0440\u043e\u0441\u0442\u043e\u0435 \u043f\u043e\u0440\u0443\u0447\u0435\u043d\u0438\u0435 \u043d\u0430 \u0441\u0442\u0430\u0440\u0442\u043e\u0432\u043e\u0439 \u0431\u0430\u0437\u0435, \u043f\u043e\u043b\u043e\u0436\u0438\u0442\u0435 \u0430\u043f\u0442\u0435\u0447\u043a\u0443 \u0438 \u0431\u0438\u043d\u0442 \u0432 \u0431\u044b\u0441\u0442\u0440\u044b\u0435 \u0441\u043b\u043e\u0442\u044b. \u041a\u0440\u043e\u0432\u043e\u0442\u0435\u0447\u0435\u043d\u0438\u0435 \u0441\u043d\u0438\u043c\u0430\u0439\u0442\u0435 \u0431\u0438\u043d\u0442\u043e\u043c. \u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0439\u0442\u0435\u0441\u044c \u043f\u0435\u0440\u0435\u0434 \u0432\u044b\u043b\u0430\u0437\u043a\u043e\u0439.\n\n\u041c\u041e\u0414\u042b \u0414\u041b\u042f \u0418\u0417\u041c\u0415\u041d\u0401\u041d\u041d\u041e\u0413\u041e \u0414\u0412\u0418\u0416\u041a\u0410\n\u0423 \u043f\u043e\u0440\u0442\u0430 \u0435\u0441\u0442\u044c \u0447\u0430\u0441\u0442\u044c \u0444\u0443\u043d\u043a\u0446\u0438\u0439 Modded Exes. \u0424\u0430\u0439\u043b \u0434\u0432\u0438\u0436\u043a\u0430 \u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043d\u0435\u043b\u044c\u0437\u044f. \u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435 \u0441\u043b\u043e\u0442\u044b \u0438 \u0434\u0440\u0443\u0433\u0438\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0441\u0442\u0438 \u043c\u043e\u0433\u0443\u0442 \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u043e\u0432\u0430\u0442\u044c, \u0434\u0430\u0436\u0435 \u0435\u0441\u043b\u0438 \u043c\u043e\u0434 \u0441\u0442\u0430\u0432\u0438\u0442\u0441\u044f \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430. \u0421\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c \u043a\u0430\u0436\u0434\u043e\u0433\u043e \u043c\u043e\u0434\u0430 \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u0441\u043c\u043e\u0442\u0440\u0435\u0442\u044c \u0432 \u0435\u0433\u043e \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0435.\n\n\u041f\u0415\u0420\u0412\u042b\u0419 \u0417\u0410\u041f\u0423\u0421\u041a \u0414\u041e\u041b\u0413\u0418\u0419\n\u0414\u043e \u043f\u0430\u0440\u044b \u043c\u0438\u043d\u0443\u0442 \u043d\u0430 \u0447\u0451\u0440\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435 \u0438\u043b\u0438 \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443.\n\n\u0412\u041c\u0415\u0421\u0422\u0415 \u0421 \u0414\u0420\u0423\u0417\u042c\u042f\u041c\u0418\n\u0412 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0438\u0433\u0440\u0430 \u043e\u0434\u0438\u043d\u043e\u0447\u043d\u0430\u044f. \u0421\u0435\u0442\u0435\u0432\u044b\u0435 \u0431\u043e\u0438 \u0438 \u043e\u0442\u0440\u044f\u0434\u044b \u0435\u0441\u0442\u044c \u0432 \u00ab\u0422\u0435\u043d\u0438\u00bb, \u00ab\u0417\u043e\u0432\u0435\u00bb \u0438 \u00ab\u041d\u0435\u0431\u0435\u00bb \u0432 \u0435\u0434\u0438\u043d\u043e\u043c \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435.\n\n\u00ab\u0416\u0418\u0412\u042b\u0415 \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u042b\u00bb\n\u0414\u0432\u043e\u0439\u043d\u0438\u043a\u0438 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u043f\u0440\u0438\u0445\u043e\u0434\u044f\u0442, \u043a\u043e\u0433\u0434\u0430 \u0432\u044b \u0441\u0430\u043c\u0438 5 \u0440\u0430\u0437 \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u0435 \u0441\u0432\u043e\u0435\u0433\u043e \u0434\u0432\u043e\u0439\u043d\u0438\u043a\u0430 \u0432 \u0440\u0435\u0439\u0434.\n\n\u0420\u0415\u0419\u0422\u0418\u041d\u0413 \u0418 \u041c\u041e\u0414\u042b\n\u0412 \u00ab\u0414\u043e\u0441\u044c\u0435\u00bb \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u043f\u043e\u043c\u0435\u0442\u043a\u0438 \u00ab\u0421 \u041c\u041e\u0414\u0410\u041c\u0418\u00bb \u0438\u043b\u0438 \u00ab\u0412\u041d\u0415 \u0420\u0415\u0419\u0422\u0418\u041d\u0413\u0410\u00bb \u2014 \u0442\u0430\u043c \u043f\u0440\u0430\u0432\u0438\u043b\u0430. \u00ab\u0417\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u043d\u043e\u00bb \u0443\u0447\u0438\u0442\u044b\u0432\u0430\u0435\u0442 \u0447\u0438\u0441\u0442\u044b\u0439 \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u043e\u043a \u0437\u0430 \u0438\u0433\u0440\u043e\u0432\u043e\u0439 \u0441\u0435\u0430\u043d\u0441 \u0441 \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0435\u043d\u0438\u0435\u043c. \u041f\u0435\u0440\u0435\u043a\u043b\u0430\u0434\u044b\u0432\u0430\u043d\u0438\u0435 \u0441\u0432\u043e\u0438\u0445 \u0434\u0435\u043d\u0435\u0433 \u0438\u0437 \u043a\u043e\u0448\u0435\u043b\u044c\u043a\u0430 \u0438 \u043e\u0431\u0440\u0430\u0442\u043d\u043e \u043e\u0447\u043a\u043e\u0432 \u043d\u0435 \u043f\u0440\u0438\u043d\u043e\u0441\u0438\u0442.\n\n60 \u041a\u0410\u0414\u0420\u041e\u0412 \u041d\u0410 \u042d\u041a\u0420\u0410\u041d\u0415 120 \u0413\u0426\n\u00ab\u0410\u0432\u0442\u043e\u00bb \u0441\u0442\u0430\u0432\u0438\u0442 \u0442\u0443 \u0447\u0430\u0441\u0442\u043e\u0442\u0443, \u043a\u043e\u0442\u043e\u0440\u0443\u044e \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u0435\u0440\u0436\u0438\u0442 \u0440\u043e\u0432\u043d\u043e, \u0431\u0435\u0437 \u0440\u044b\u0432\u043a\u043e\u0432. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0443\u0441\u043f\u0435\u0432\u0430\u0435\u0442 120 \u043a\u0430\u0434\u0440\u043e\u0432, \u0431\u0443\u0434\u0435\u0442 60. \u041d\u0443\u0436\u043d\u043e \u0431\u043e\u043b\u044c\u0448\u0435 \u2014 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0430\u00bb \u2192 \u00ab\u0427\u0430\u0441\u0442\u043e\u0442\u0430 \u043a\u0430\u0434\u0440\u043e\u0432\u00bb \u2192 \u00ab\u042d\u043a\u0440\u0430\u043d\u00bb, \u043d\u043e \u043a\u0430\u0434\u0440\u044b \u0441\u0442\u0430\u043d\u0443\u0442 \u043d\u0435\u0440\u043e\u0432\u043d\u044b\u043c\u0438, \u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u2014 \u0433\u043e\u0440\u044f\u0447\u0435\u0435.\n\n\u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u042f\n\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u0441\u0430\u043c \u043f\u0440\u0435\u0434\u043b\u0430\u0433\u0430\u0435\u0442 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u044c\u0441\u044f. \u0417\u0430\u043f\u0430\u0441\u043d\u0430\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u2014 \u0432 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u043c \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c-\u043a\u0430\u043d\u0430\u043b\u0435 t.me/stalker_mobile_official. \u0417\u0430 \u043f\u043e\u043c\u043e\u0449\u044c \u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u0438 \u0441\u0441\u044b\u043b\u043a\u0438 \u043d\u0430 \u0444\u0430\u0439\u043b\u044b \u043f\u043b\u0430\u0442\u0438\u0442\u044c \u043d\u0435 \u043d\u0443\u0436\u043d\u043e. \u0415\u0441\u043b\u0438 \u043d\u0443\u0436\u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0447\u0430\u0442 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438 \u043d\u0430 \u0441\u0430\u0439\u0442\u0435 stalker-mobile.ru. \u0412 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u043d\u043e \u043f\u0440\u0438\u043a\u0440\u0435\u043f\u0438\u0442\u044c \u0441\u043d\u0438\u043c\u043e\u043a \u044d\u043a\u0440\u0430\u043d\u0430."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41580000    # 13.5f

    .line 927
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0x191e2d

    .line 928
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    const v3, 0x3f8f5c29    # 1.12f

    .line 929
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 930
    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 931
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 932
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "\u0427\u0430\u0441\u0442\u044b\u0435 \u0432\u043e\u043f\u0440\u043e\u0441\u044b"

    .line 933
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 934
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v2, 0x0

    .line 935
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 936
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showRes(I)V
    .locals 4

    .line 578
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0, p1}, Lru/stalker/anomaly/SettingsPage$Host;->renderSize(I)[I

    move-result-object v0

    .line 579
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resValue:Landroid/widget/TextView;

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v0, v0, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\u00d7"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 580
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resNote:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const-string p1, "\u0420\u043e\u0434\u043d\u043e\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u2014 \u0441\u0430\u043c\u0430\u044f \u0447\u0451\u0442\u043a\u0430\u044f \u0438 \u0441\u0430\u043c\u0430\u044f \u0442\u044f\u0436\u0451\u043b\u0430\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"

    goto :goto_0

    :cond_0
    const/16 v1, 0x21c

    if-gt p1, v1, :cond_1

    .line 581
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "p \u2014 \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043d\u043e \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043c\u044f\u0433\u0447\u0435"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 582
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "p \u2014 \u043c\u0435\u043d\u044c\u0448\u0435 \u043f\u0438\u043a\u0441\u0435\u043b\u0435\u0439, \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 580
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showTab(IZ)V
    .locals 5

    .line 260
    iget v0, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    if-ne p1, v0, :cond_0

    return-void

    .line 262
    :cond_0
    iput p1, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    .line 263
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "settings_tab"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x0

    move v2, v1

    .line 264
    :goto_0
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->tabs:[Lru/stalker/anomaly/SettingsWidgets$TabView;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    aget-object v3, v3, v2

    if-ne v2, p1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    invoke-virtual {v3, v4}, Lru/stalker/anomaly/SettingsWidgets$TabView;->setSel(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-ltz v0, :cond_3

    .line 265
    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v0, v2, v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 266
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->bodies:[Landroid/view/View;

    aget-object p1, v0, p1

    .line 267
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_4

    const/4 p2, 0x0

    .line 269
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 270
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 271
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xaa

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 273
    :cond_4
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateHeader()V

    return-void
.end method

.method private switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;
    .locals 7

    .line 844
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 845
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 846
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 847
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 848
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 849
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41680000    # 14.5f

    const v6, -0x161d13

    .line 850
    invoke-direct {p0, p1, v5, v6, v4}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v5, -0x72655f

    .line 851
    invoke-direct {p0, p2, p1, v5, v2}, Lru/stalker/anomaly/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 852
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 853
    invoke-direct {p0, p2}, Lru/stalker/anomaly/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 854
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {p1, v2, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 855
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 856
    invoke-direct {p0, p2}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 857
    invoke-virtual {v1, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 859
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 860
    new-instance p1, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda8;

    invoke-direct {p1, p3}, Lru/stalker/anomaly/SettingsPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/SettingsWidgets$SwitchView;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 1096
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1097
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1098
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1099
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1100
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1101
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private tile()Landroid/widget/LinearLayout;
    .locals 5

    .line 1088
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1089
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1090
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$TileBg;

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1091
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SettingsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private updateDerived(Z)V
    .locals 9

    .line 499
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-static {v0}, Lru/stalker/anomaly/GameSettings;->matchPreset(Ljava/util/Map;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 500
    :goto_0
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->cards:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->cards:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/SettingsWidgets$PresetCard;

    if-ne v2, v0, :cond_0

    goto :goto_1

    :cond_0
    move v4, v1

    :goto_1
    invoke-virtual {v3, v4, p1}, Lru/stalker/anomaly/SettingsWidgets$PresetCard;->setSel(ZZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-ltz v0, :cond_2

    move v2, v0

    goto :goto_2

    .line 501
    :cond_2
    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-static {v2}, Lru/stalker/anomaly/GameSettings;->nearestPreset(Ljava/util/Map;)I

    move-result v2

    .line 502
    :goto_2
    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/SettingsPage$Bound;

    .line 503
    iget-object v6, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    iget-object v7, v5, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    iget-object v7, v7, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-gez v0, :cond_3

    .line 504
    iget-object v7, v5, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    iget-object v7, v7, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-static {v2, v7, v6}, Lru/stalker/anomaly/GameSettings;->differsFromPreset(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v7, v4

    goto :goto_4

    :cond_3
    move v7, v1

    .line 505
    :goto_4
    iget-object v8, v5, Lru/stalker/anomaly/SettingsPage$Bound;->dot:Landroid/view/View;

    if-eqz v7, :cond_4

    move v7, v1

    goto :goto_5

    :cond_4
    const/16 v7, 0x8

    :goto_5
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    .line 506
    iget-object v7, v5, Lru/stalker/anomaly/SettingsPage$Bound;->cost:Lru/stalker/anomaly/SettingsWidgets$CostView;

    iget-object v8, v5, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    iget v8, v8, Lru/stalker/anomaly/GameSettings$Opt;->cost:I

    iget-object v5, v5, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result v5

    invoke-virtual {v7, v8, v5}, Lru/stalker/anomaly/SettingsWidgets$CostView;->set(IF)V

    goto :goto_3

    .line 508
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->pixelsFactor()F

    move-result v1

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->fpsCap()I

    move-result v2

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/GameSettings;->gpuLoad(Ljava/util/Map;FI)F

    move-result v0

    .line 509
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->meter:Lru/stalker/anomaly/SettingsWidgets$LoadMeter;

    invoke-static {v0}, Lru/stalker/anomaly/GameSettings;->loadName(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2, p1}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->set(FLjava/lang/String;Z)V

    return-void
.end method

.method private updateHeader()V
    .locals 7

    .line 277
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->title:Landroid/widget/TextView;

    sget-object v1, Lru/stalker/anomaly/SettingsPage;->TABS:[Ljava/lang/String;

    iget v2, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    iget v0, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-gt v0, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v1

    .line 279
    :goto_0
    iget-object v4, p0, Lru/stalker/anomaly/SettingsPage;->meter:Lru/stalker/anomaly/SettingsWidgets$LoadMeter;

    const/4 v5, 0x2

    const/16 v6, 0x8

    if-gt v0, v5, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v6

    :goto_1
    invoke-virtual {v4, v0}, Lru/stalker/anomaly/SettingsWidgets$LoadMeter;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->badge:Landroid/widget/TextView;

    if-eqz v3, :cond_2

    iget v4, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    if-eq v4, v2, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    invoke-static {v2}, Lru/stalker/anomaly/GameSettings;->matchPreset(Ljava/util/Map;)I

    move-result v2

    if-gez v2, :cond_2

    goto :goto_2

    :cond_2
    move v1, v6

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 281
    sget-object v0, Lru/stalker/anomaly/SettingsPage;->SUBTITLES:[Ljava/lang/String;

    iget v1, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    aget-object v0, v0, v1

    if-eqz v3, :cond_3

    .line 282
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/SettingsPage$Host;->gameRunning()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "\u0418\u0433\u0440\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u0432 \u0444\u043e\u043d\u0435 \u2014 \u043f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u0435\u0451 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    .line 283
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->subtitle:Landroid/widget/TextView;

    if-eqz v3, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/SettingsPage$Host;->gameRunning()Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, -0x6596

    goto :goto_3

    :cond_4
    const v1, -0x72655f

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private updateRes()V
    .locals 3

    .line 573
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v2, v1

    if-nez v2, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->value()F

    move-result v0

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aget v0, v1, v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->showRes(I)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$actionTile$25$ru-stalker-anomaly-SettingsPage(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 741
    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {p2}, Lru/stalker/anomaly/SettingsPage$Host;->busy()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method synthetic lambda$askResetAll$37$ru-stalker-anomaly-SettingsPage(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 952
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->resetAll()V

    return-void
.end method

.method synthetic lambda$buildControls$13$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 641
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "joy_static"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$14$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 645
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "third_person"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$15$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 649
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hold_refire"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$16$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 653
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lean_toggle"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$17$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 657
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "aim_hold"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$18$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 661
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "squad_hud"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$19$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 1

    .line 667
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LiveSync;->setGlobal(Landroid/content/Context;Z)V

    return-void
.end method

.method synthetic lambda$buildControls$20$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 1

    .line 673
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialApi;->setPlaques(Landroid/content/Context;Z)V

    return-void
.end method

.method synthetic lambda$buildControls$21$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 1

    .line 679
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialApi;->setQuiet(Landroid/content/Context;Z)V

    return-void
.end method

.method synthetic lambda$buildControls$22$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 685
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "touch_windows_on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$26$ru-stalker-anomaly-SettingsPage(Landroid/view/View;)V
    .locals 0

    .line 759
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/SettingsPage$Host;->askDir()V

    return-void
.end method

.method synthetic lambda$buildOther$27$ru-stalker-anomaly-SettingsPage(Landroid/view/View;)V
    .locals 0

    .line 764
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/SettingsPage$Host;->openDownload()V

    return-void
.end method

.method synthetic lambda$buildOther$28$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 784
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "nointro"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$29$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 788
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vibro"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$30$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 792
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pause_shop"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$31$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 795
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "audio_safe"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$32$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 801
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "keep_gfx"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$33$ru-stalker-anomaly-SettingsPage(Z)V
    .locals 2

    .line 805
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gl_strict"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$confirmOverCap$7$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/SettingsPage$Bound;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x1

    .line 471
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/SettingsPage;->bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V

    return-void
.end method

.method synthetic lambda$confirmOverCap$8$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/SettingsPage$Bound;Landroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p2, 0x1

    .line 472
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/SettingsPage;->bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V

    return-void
.end method

.method synthetic lambda$confirmOverCap$9$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/SettingsPage$Bound;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 474
    iget-object p3, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    const-string p4, "launcher_anomaly"

    const/4 v0, 0x4

    invoke-virtual {p3, p4, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 475
    const-string p4, "tex_over_cap"

    const/4 v0, 0x1

    invoke-interface {p3, p4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 476
    iget-object p3, p1, Lru/stalker/anomaly/SettingsPage$Bound;->o:Lru/stalker/anomaly/GameSettings$Opt;

    iget-object p3, p3, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-direct {p0, p3, p2}, Lru/stalker/anomaly/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/SettingsPage;->bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V

    return-void
.end method

.method synthetic lambda$fpsTile$12$ru-stalker-anomaly-SettingsPage(I)V
    .locals 2

    .line 618
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fps_idx"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x1

    .line 619
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SettingsPage;->updateDerived(Z)V

    return-void
.end method

.method synthetic lambda$langTile$35$ru-stalker-anomaly-SettingsPage(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 834
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {p2}, Lru/stalker/anomaly/SettingsPage$Host;->busy()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/SettingsPage$Host;->setLanguage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-SettingsPage(ILandroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x1

    .line 161
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/SettingsPage;->showTab(IZ)V

    return-void
.end method

.method synthetic lambda$optTile$3$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/GameSettings$Opt;Z)V
    .locals 1

    .line 409
    iget-object v0, p1, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object p2, v0, p2

    .line 410
    iget-object p1, p1, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$optTile$5$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/GameSettings$Opt;Lru/stalker/anomaly/SettingsPage$Bound;I)V
    .locals 2

    .line 429
    const-string v0, "texture_lod"

    iget-object v1, p1, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object v0, v0, p3

    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->overCap(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object p1, p1, p3

    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/SettingsPage;->confirmOverCap(Lru/stalker/anomaly/SettingsPage$Bound;Ljava/lang/String;)V

    return-void

    .line 430
    :cond_0
    iget-object p2, p1, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object p1, p1, p3

    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$optTile$6$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/GameSettings$Opt;Lru/stalker/anomaly/SettingsPage$Bound;FZ)V
    .locals 1

    .line 436
    invoke-virtual {p1, p3}, Lru/stalker/anomaly/GameSettings$Opt;->fromLevel(F)Ljava/lang/String;

    move-result-object p3

    .line 437
    iget-object p2, p2, Lru/stalker/anomaly/SettingsPage$Bound;->value:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Lru/stalker/anomaly/GameSettings$Opt;->display(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_0

    .line 438
    iget-object p1, p1, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-direct {p0, p1, p3}, Lru/stalker/anomaly/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$p2pSwitch$39$ru-stalker-anomaly-SettingsPage(Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 1077
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1, p5}, Lru/stalker/hub/P2p;->set(Landroid/content/Context;Ljava/lang/String;Z)V

    if-eqz p2, :cond_1

    if-eqz p5, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p4

    .line 1078
    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1079
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->p2pUi:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1080
    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->p2pUi:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    const-wide/16 p3, 0x12c

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$p2pTile$38$ru-stalker-anomaly-SettingsPage(Lru/stalker/anomaly/SettingsWidgets$SegView;I)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 1047
    invoke-virtual {p1, p2, v0}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setSelected(IZ)V

    iget-object p1, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {p1, p2}, Lru/stalker/hub/P2p;->setUpIndex(Landroid/content/Context;I)V

    return-void
.end method

.method synthetic lambda$prefSlider$23$ru-stalker-anomaly-SettingsPage(IILandroid/widget/TextView;Ljava/lang/String;FZ)V
    .locals 1

    .line 0
    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float/2addr p5, p1

    add-float/2addr v0, p5

    .line 710
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 711
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "%"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p6, :cond_0

    .line 712
    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, p4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method synthetic lambda$presetRow$2$ru-stalker-anomaly-SettingsPage(ILandroid/view/View;)V
    .locals 0

    .line 345
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SettingsPage;->applyPreset(I)V

    return-void
.end method

.method synthetic lambda$resTile$11$ru-stalker-anomaly-SettingsPage(FZ)V
    .locals 2

    .line 553
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v0, v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 554
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    aget v0, v0, p1

    invoke-direct {p0, v0}, Lru/stalker/anomaly/SettingsPage;->showRes(I)V

    if-eqz p2, :cond_0

    .line 556
    iget-object p2, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    aget p1, v0, p1

    const-string v0, "render_height"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 557
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SettingsPage;->updateDerived(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$save$10$ru-stalker-anomaly-SettingsPage(Ljava/io/File;Ljava/util/Map;)V
    .locals 1

    .line 494
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lru/stalker/anomaly/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$schemeTile$24$ru-stalker-anomaly-SettingsPage()V
    .locals 1

    .line 722
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->busy()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/SettingsPage$Host;->openControls()V

    :cond_0
    return-void
.end method

.method openTab(I)V
    .locals 1

    .line 256
    sget-object v0, Lru/stalker/anomaly/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/SettingsPage;->showTab(IZ)V

    return-void
.end method

.method reload()V
    .locals 6

    .line 238
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->load(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SettingsPage;->values:Ljava/util/Map;

    .line 239
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->resSlider:Lru/stalker/anomaly/SettingsWidgets$SliderView;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 240
    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v2, v2

    if-le v2, v1, :cond_0

    iget-object v2, p0, Lru/stalker/anomaly/SettingsPage;->host:Lru/stalker/anomaly/SettingsPage$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/SettingsPage$Host;->renderHeight()I

    move-result v2

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->resIndex(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->resHeights:[I

    array-length v3, v3

    sub-int/2addr v3, v1

    int-to-float v3, v3

    div-float/2addr v2, v3

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {v0, v2}, Lru/stalker/anomaly/SettingsWidgets$SliderView;->setValue(F)V

    .line 241
    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateRes()V

    .line 243
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->fpsSeg:Lru/stalker/anomaly/SettingsWidgets$SegView;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "fps_idx"

    const/4 v5, 0x4

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3, v2}, Lru/stalker/anomaly/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 244
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->introSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_3

    iget-object v3, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nointro"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 245
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->audioSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "audio_safe"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 246
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->glSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gl_strict"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 247
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->reportsSw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lru/stalker/anomaly/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 248
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SettingsPage$Bound;

    invoke-direct {p0, v1, v2}, Lru/stalker/anomaly/SettingsPage;->bindValue(Lru/stalker/anomaly/SettingsPage$Bound;Z)V

    goto :goto_1

    .line 249
    :cond_7
    invoke-direct {p0, v2}, Lru/stalker/anomaly/SettingsPage;->updateDerived(Z)V

    .line 250
    iget v0, p0, Lru/stalker/anomaly/SettingsPage;->tab:I

    if-ltz v0, :cond_8

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage;->updateHeader()V

    :cond_8
    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 234
    iget-object v0, p0, Lru/stalker/anomaly/SettingsPage;->root:Landroid/view/View;

    return-object v0
.end method
