.class final Lru/stalker/ns/SettingsPage;
.super Ljava/lang/Object;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/ns/SettingsPage$Host;,
        Lru/stalker/ns/SettingsPage$Bound;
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
.field private audioSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

.field private final badge:Landroid/widget/TextView;

.field private final bodies:[Landroid/view/View;

.field private final bodyFrame:Landroid/widget/FrameLayout;

.field private final bound:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/ns/SettingsPage$Bound;",
            ">;"
        }
    .end annotation
.end field

.field private final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/ns/SettingsWidgets$PresetCard;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field final dirText:Landroid/widget/TextView;

.field private fotoSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

.field private fpsSeg:Lru/stalker/ns/SettingsWidgets$SegView;

.field private glSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

.field private final host:Lru/stalker/ns/SettingsPage$Host;

.field private introSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final meter:Lru/stalker/ns/SettingsWidgets$LoadMeter;

.field private p2pStatus:Landroid/widget/TextView;

.field private final p2pTick:Ljava/lang/Runnable;

.field private p2pTotal:Landroid/widget/TextView;

.field private final p2pUi:Landroid/os/Handler;

.field private final prefs:Landroid/content/SharedPreferences;

.field private reportsSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

.field private resHeights:[I

.field private resNote:Landroid/widget/TextView;

.field private resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

.field private resValue:Landroid/widget/TextView;

.field private final root:Landroid/view/View;

.field private final subtitle:Landroid/widget/TextView;

.field private tab:I

.field private final tabs:[Lru/stalker/ns/SettingsWidgets$TabView;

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
.method public static synthetic $r8$lambda$JGqWB-LYbtba9_SUxBK2sf5rMPA(Lru/stalker/ns/SettingsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->showFaq()V

    return-void
.end method

.method public static synthetic $r8$lambda$ou0X2gsQuaUAWQmb4tk85iZ5Wzk(Lru/stalker/ns/SettingsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->askResetAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/ns/SettingsPage;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pStatus(Lru/stalker/ns/SettingsPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/ns/SettingsPage;->p2pStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pTick(Lru/stalker/ns/SettingsPage;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lru/stalker/ns/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pTotal(Lru/stalker/ns/SettingsPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/ns/SettingsPage;->p2pTotal:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetp2pUi(Lru/stalker/ns/SettingsPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/ns/SettingsPage;->p2pUi:Landroid/os/Handler;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 31

    .line 54
    const-string v5, "\u041f\u0440\u043e\u0447\u0435\u0435"

    const-string v6, "\u0421\u043e\u043b\u044f\u043d\u043a\u0430"

    const-string v0, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430"

    const-string v1, "\u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438"

    const-string v2, "\u042d\u0444\u0444\u0435\u043a\u0442\u044b"

    const-string v3, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435"

    const-string v4, "\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ns/SettingsPage;->TABS:[Ljava/lang/String;

    const/4 v0, 0x7

    .line 55
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/ns/SettingsPage;->ICONS:[I

    .line 56
    const-string v6, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0438 \u0438 \u043e\u0442\u0447\u0451\u0442\u044b \u043e\u0431 \u043e\u0448\u0438\u0431\u043a\u0430\u0445"

    const-string v7, "\u042d\u0444\u0444\u0435\u043a\u0442\u044b \u0438 \u0437\u0432\u0443\u043a \u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u043e\u0439 \u0441\u043e\u043b\u044f\u043d\u043a\u0438\u00bb"

    const-string v1, "\u041d\u0430\u0431\u043e\u0440 \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u0438\u043b\u0438 \u043a\u0430\u0436\u0434\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e"

    const-string v2, "\u0421\u0430\u043c\u043e\u0435 \u0442\u044f\u0436\u0451\u043b\u043e\u0435 \u2014 \u0441\u043e\u043b\u043d\u0446\u0435, \u0435\u0433\u043e \u0442\u0435\u043d\u0438 \u0438 \u0437\u0430\u0442\u0435\u043d\u0435\u043d\u0438\u0435"

    const-string v3, "\u041a\u0430\u0436\u0434\u044b\u0439 \u044d\u0444\u0444\u0435\u043a\u0442 \u2014 \u0435\u0449\u0451 \u043e\u0434\u0438\u043d \u043f\u0440\u043e\u0445\u043e\u0434 \u043f\u043e \u043a\u0430\u0434\u0440\u0443"

    const-string v4, "\u041f\u043e\u0447\u0442\u0438 \u0431\u0435\u0437 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d"

    const-string v5, "\u0421\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438, \u043e\u0431\u0437\u043e\u0440, \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f \u0438 \u0433\u0435\u0439\u043c\u043f\u0430\u0434"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ns/SettingsPage;->SUBTITLES:[Ljava/lang/String;

    .line 66
    const-string v6, "texture_lod"

    const-string v7, "r__tf_aniso"

    const-string v1, "#res"

    const-string v2, "#fps"

    const-string v3, "rs_vis_distance"

    const-string v4, "r__geometry_lod"

    const-string v5, "r__detail_density"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    const-string v10, "ai_use_torch_dynamic_lights"

    const-string v11, "r2_slight_fade"

    const-string v1, "renderer"

    const-string v2, "r2_sun"

    const-string v3, "r2_sun_details"

    const-string v4, "r2_sun_quality"

    const-string v5, "rs_sun_shadows_auto"

    const-string v6, "r2_smap_size"

    const-string v7, "r2_ssao"

    const-string v8, "r2_sun_shafts"

    const-string v9, "r2_volumetric_lights"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    const-string v9, "r2_ls_bloom_fast"

    const-string v10, "r__rain_drops"

    const-string v2, "r3_water_refl"

    const-string v3, "r2_ls_squality"

    const-string v4, "r2_dof_enable"

    const-string v5, "r3_volumetric_smoke"

    const-string v6, "r2_steep_parallax"

    const-string v7, "r2_soft_particles"

    const-string v8, "r2_soft_water"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    const-string v9, "rs_fps"

    const-string v10, "mouse_invert"

    const-string v3, "rs_c_brightness"

    const-string v4, "rs_c_contrast"

    const-string v5, "rs_c_gamma"

    const-string v6, "ui_text_scale"

    const-string v7, "hud_crosshair_style"

    const-string v8, "fov"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ns/SettingsPage;->LAYOUT:[[Ljava/lang/String;

    .line 916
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

    sput-object v0, Lru/stalker/ns/SettingsPage;->RESET_ALL_KEYS:[Ljava/lang/String;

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
        0x2
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/ns/SettingsPage$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 107
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 78
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/ns/SettingsPage;->io:Ljava/util/concurrent/ExecutorService;

    .line 80
    sget-object v3, Lru/stalker/ns/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v4, v3

    new-array v4, v4, [Lru/stalker/ns/SettingsWidgets$TabView;

    iput-object v4, v0, Lru/stalker/ns/SettingsPage;->tabs:[Lru/stalker/ns/SettingsWidgets$TabView;

    .line 81
    array-length v3, v3

    new-array v3, v3, [Landroid/view/View;

    iput-object v3, v0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    .line 85
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/ns/SettingsPage;->bound:Ljava/util/List;

    .line 86
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/ns/SettingsPage;->cards:Ljava/util/List;

    .line 87
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    const/4 v3, -0x1

    .line 88
    iput v3, v0, Lru/stalker/ns/SettingsPage;->tab:I

    const/4 v4, 0x0

    .line 89
    new-array v5, v4, [I

    iput-object v5, v0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    .line 981
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v5, v0, Lru/stalker/ns/SettingsPage;->p2pUi:Landroid/os/Handler;

    .line 982
    new-instance v5, Lru/stalker/ns/SettingsPage$1;

    invoke-direct {v5, v0}, Lru/stalker/ns/SettingsPage$1;-><init>(Lru/stalker/ns/SettingsPage;)V

    iput-object v5, v0, Lru/stalker/ns/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    .line 108
    iput-object v1, v0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    .line 109
    iput-object v2, v0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    .line 110
    invoke-interface {v2}, Lru/stalker/ns/SettingsPage$Host;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x171b28

    .line 111
    const-string v7, ""

    invoke-direct {v0, v7, v5, v6, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    .line 113
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 116
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 117
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x3ff4f4f8

    const v11, -0xff4f4f8

    const v12, 0xb0b08

    filled-new-array {v12, v10, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 118
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42080000    # 34.0f

    invoke-direct {v0, v9}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v9

    invoke-direct {v8, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 122
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x29f2f3f7

    const v11, -0x19f7f7fa

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 127
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 128
    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    invoke-virtual {v8, v4, v12, v4, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 129
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v14, -0xf6f6f9

    const v15, -0xf1f2f6

    filled-new-array {v14, v15}, [I

    move-result-object v14

    invoke-direct {v12, v13, v14}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 130
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 132
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x41600000    # 14.0f

    .line 133
    invoke-direct {v0, v14}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v14

    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v15

    invoke-virtual {v12, v14, v4, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 134
    new-instance v14, Landroid/widget/ImageView;

    invoke-direct {v14, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v15, 0x7f010bdf

    .line 135
    invoke-virtual {v14, v15}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 136
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41f00000    # 30.0f

    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v15, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    const-string v11, "\u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    const/high16 v13, 0x41800000    # 16.0f

    const v14, -0x131c38

    invoke-direct {v0, v11, v13, v14, v10}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const v15, 0x3e23d70a    # 0.16f

    .line 138
    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 139
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v15, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    .line 140
    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    iput v4, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 141
    invoke-virtual {v12, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v15

    invoke-direct {v4, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 144
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v15, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v13, 0xe0b730

    const v11, -0x551f48d0

    filled-new-array {v13, v11, v13}, [I

    move-result-object v13

    invoke-direct {v12, v15, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v4, v12}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 145
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v12, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 146
    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v15

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v9

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v3

    invoke-virtual {v12, v15, v11, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 147
    invoke-virtual {v8, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v4, 0x0

    .line 150
    :goto_0
    sget-object v9, Lru/stalker/ns/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v11, v9

    if-ge v4, v11, :cond_0

    .line 151
    new-instance v11, Lru/stalker/ns/SettingsWidgets$TabView;

    sget-object v12, Lru/stalker/ns/SettingsPage;->ICONS:[I

    aget v12, v12, v4

    aget-object v9, v9, v4

    invoke-direct {v11, v1, v12, v9}, Lru/stalker/ns/SettingsWidgets$TabView;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 153
    new-instance v9, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda21;

    invoke-direct {v9, v0, v4}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda21;-><init>(Lru/stalker/ns/SettingsPage;I)V

    invoke-virtual {v11, v9}, Lru/stalker/ns/SettingsWidgets$TabView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v9, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    iget-object v9, v0, Lru/stalker/ns/SettingsPage;->tabs:[Lru/stalker/ns/SettingsWidgets$TabView;

    aput-object v11, v9, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 157
    :cond_0
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 158
    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 159
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 160
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v3, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    const-string v3, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v4, 0x42200000    # 40.0f

    invoke-interface {v2, v3, v9, v4}, Lru/stalker/ns/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x41700000    # 15.0f

    .line 162
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 163
    new-instance v4, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda22;

    invoke-direct {v4, v2}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda22;-><init>(Lru/stalker/ns/SettingsPage$Host;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 165
    invoke-direct {v0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v15

    invoke-virtual {v2, v11, v13, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 166
    invoke-virtual {v8, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x432c0000    # 172.0f

    invoke-direct {v0, v3}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v3

    invoke-direct {v2, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v3, -0xdbdde6

    .line 169
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 170
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    invoke-direct {v3, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 174
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 175
    invoke-direct {v0, v3}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v8

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    const/4 v9, 0x0

    invoke-virtual {v2, v3, v8, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 176
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 177
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 178
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 179
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 180
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 181
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 182
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 183
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41a80000    # 21.0f

    const v9, -0x131c38

    .line 184
    invoke-direct {v0, v7, v4, v9, v10}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/ns/SettingsPage;->title:Landroid/widget/TextView;

    const v9, 0x3df5c28f    # 0.12f

    .line 185
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 186
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 187
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v4, 0x41300000    # 11.0f

    const v12, -0x1f48d0

    .line 188
    const-string v13, "\u0421\u0412\u041e\u0418 \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    invoke-direct {v0, v13, v4, v12, v10}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/ns/SettingsPage;->badge:Landroid/widget/TextView;

    .line 189
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 190
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v12, 0x41200000    # 10.0f

    .line 191
    invoke-direct {v0, v12}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    int-to-float v12, v13

    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v12, 0x3f800000    # 1.0f

    .line 192
    invoke-direct {v0, v12}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    const v12, -0x551f48d0

    invoke-virtual {v9, v13, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const v12, 0x22e0b730

    .line 193
    invoke-virtual {v9, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 194
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x41100000    # 9.0f

    .line 195
    invoke-direct {v0, v9}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v0, v13}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    invoke-direct {v0, v9}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v9

    const/high16 v15, 0x40400000    # 3.0f

    invoke-direct {v0, v15}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v15

    invoke-virtual {v4, v12, v13, v9, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 196
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41200000    # 10.0f

    .line 197
    invoke-direct {v0, v12}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v12

    iput v12, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 198
    invoke-virtual {v11, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0x65697c

    const/4 v9, 0x0

    const/high16 v11, 0x41400000    # 12.0f

    .line 200
    invoke-direct {v0, v7, v11, v4, v9}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/ns/SettingsPage;->subtitle:Landroid/widget/TextView;

    .line 201
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 202
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 203
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance v4, Lru/stalker/ns/SettingsWidgets$LoadMeter;

    invoke-direct {v4, v1}, Lru/stalker/ns/SettingsWidgets$LoadMeter;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/ns/SettingsPage;->meter:Lru/stalker/ns/SettingsWidgets$LoadMeter;

    .line 206
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41400000    # 12.0f

    .line 207
    invoke-direct {v0, v11}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 208
    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/ns/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    .line 211
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v1, v12, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 212
    invoke-direct {v0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 213
    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    iput-object v5, v0, Lru/stalker/ns/SettingsPage;->root:Landroid/view/View;

    const/4 v9, 0x0

    .line 217
    :goto_1
    sget-object v1, Lru/stalker/ns/SettingsPage;->TABS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v9, v2, :cond_1

    .line 218
    iget-object v1, v0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    invoke-direct {v0, v9}, Lru/stalker/ns/SettingsPage;->buildTab(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/ns/SettingsPage;->scroll(Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v2

    aput-object v2, v1, v9

    .line 219
    iget-object v1, v0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v1, v1, v9

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 220
    iget-object v1, v0, Lru/stalker/ns/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v2, v2, v9

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v3, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 222
    :cond_1
    invoke-virtual {v0}, Lru/stalker/ns/SettingsPage;->reload()V

    .line 223
    array-length v1, v1

    sub-int/2addr v1, v10

    iget-object v2, v0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "settings_tab"

    const/4 v9, 0x0

    invoke-interface {v2, v3, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1, v9}, Lru/stalker/ns/SettingsPage;->showTab(IZ)V

    return-void
.end method

.method private actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 8

    .line 721
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 722
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 723
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 724
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 725
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 726
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41680000    # 14.5f

    const v7, -0x131c38

    .line 727
    invoke-direct {p0, p1, v6, v7, v5}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v6, -0x65697c

    .line 728
    invoke-direct {p0, p2, p1, v6, v2}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v4, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 729
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, p2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41d00000    # 26.0f

    const p2, -0xd31a8

    .line 730
    const-string v2, "\u203a"

    invoke-direct {p0, v2, p1, p2, v5}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 731
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 732
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 733
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 734
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 735
    new-instance p1, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p3}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/ns/SettingsPage;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private applyPreset(I)V
    .locals 3

    .line 358
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->busy()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 359
    :cond_0
    invoke-static {p1}, Lru/stalker/ns/GameSettings;->preset(I)Ljava/util/Map;

    move-result-object v0

    .line 360
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 361
    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->save(Ljava/util/Map;)V

    .line 363
    sget-object v0, Lru/stalker/ns/GameSettings;->PRESET_RES:[I

    aget p1, v0, p1

    .line 364
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->renderHeight()I

    move-result v0

    const/4 v1, 0x1

    if-lez p1, :cond_2

    if-eqz v0, :cond_1

    if-le v0, p1, :cond_2

    .line 365
    :cond_1
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->screenSize()[I

    move-result-object v0

    aget v0, v0, v1

    if-ge p1, v0, :cond_2

    .line 366
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "render_height"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 367
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v2, v2

    if-le v2, v1, :cond_2

    .line 368
    invoke-direct {p0, p1}, Lru/stalker/ns/SettingsPage;->resIndex(I)I

    move-result p1

    int-to-float p1, p1

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v2, v2

    sub-int/2addr v2, v1

    int-to-float v2, v2

    div-float/2addr p1, v2

    invoke-virtual {v0, p1}, Lru/stalker/ns/SettingsWidgets$SliderView;->setValue(F)V

    .line 369
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateRes()V

    .line 372
    :cond_2
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/ns/SettingsPage$Bound;

    invoke-direct {p0, v0, v1}, Lru/stalker/ns/SettingsPage;->bindValue(Lru/stalker/ns/SettingsPage$Bound;Z)V

    goto :goto_0

    .line 373
    :cond_3
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->updateDerived(Z)V

    .line 374
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateHeader()V

    return-void
.end method

.method private askResetAll()V
    .locals 3

    .line 923
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    const v2, 0x10302d1

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438?"

    .line 924
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u043a\u043d\u043e\u043f\u043e\u043a \u0432\u0441\u0435\u0445 \u0441\u0445\u0435\u043c \u0438 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u044d\u0442\u043e\u0439 \u0438\u0433\u0440\u044b \u0441\u0442\u0430\u043d\u0443\u0442 \u043a\u0430\u043a \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438. \u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u043c\u043e\u0434\u044b, \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0438 \u043f\u043e\u043a\u0443\u043f\u043a\u0438 \u043d\u0435 \u0442\u0440\u043e\u0433\u0430\u044e\u0442\u0441\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u0437\u0430\u0440\u0430\u043d\u0435\u0435 \u043c\u043e\u0436\u043d\u043e \u0432 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0438\u00bb \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u2014 \u0432 \u0444\u0430\u0439\u043b\u00bb."

    .line 925
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/ns/SettingsPage;)V

    .line 928
    const-string v2, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 929
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 930
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private bindValue(Lru/stalker/ns/SettingsPage$Bound;Z)V
    .locals 6

    .line 441
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    iget-object v1, v1, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 442
    iget-object v1, p1, Lru/stalker/ns/SettingsPage$Bound;->sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lru/stalker/ns/SettingsPage$Bound;->sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, p1, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    invoke-virtual {v2, v0}, Lru/stalker/ns/GameSettings$Opt;->level(Ljava/lang/String;)F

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
    iget-object v5, p1, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    iget-boolean v5, v5, Lru/stalker/ns/GameSettings$Opt;->cheapWhenOn:Z

    if-eq v2, v5, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-virtual {v1, v3, p2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 443
    :cond_2
    iget-object v1, p1, Lru/stalker/ns/SettingsPage$Bound;->seg:Lru/stalker/ns/SettingsWidgets$SegView;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lru/stalker/ns/SettingsPage$Bound;->seg:Lru/stalker/ns/SettingsWidgets$SegView;

    iget-object v2, p1, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    invoke-virtual {v2, v0}, Lru/stalker/ns/GameSettings$Opt;->index(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2, p2}, Lru/stalker/ns/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 444
    :cond_3
    iget-object p2, p1, Lru/stalker/ns/SettingsPage$Bound;->sl:Lru/stalker/ns/SettingsWidgets$SliderView;

    if-eqz p2, :cond_4

    iget-object p2, p1, Lru/stalker/ns/SettingsPage$Bound;->sl:Lru/stalker/ns/SettingsWidgets$SliderView;

    iget-object v1, p1, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    invoke-virtual {v1, v0}, Lru/stalker/ns/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {p2, v1}, Lru/stalker/ns/SettingsWidgets$SliderView;->setValue(F)V

    .line 445
    :cond_4
    iget-object p2, p1, Lru/stalker/ns/SettingsPage$Bound;->value:Landroid/widget/TextView;

    if-eqz p2, :cond_5

    iget-object p2, p1, Lru/stalker/ns/SettingsPage$Bound;->value:Landroid/widget/TextView;

    iget-object p1, p1, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    invoke-virtual {p1, v0}, Lru/stalker/ns/GameSettings$Opt;->display(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    return-void
.end method

.method private buildControls(Landroid/widget/LinearLayout;)V
    .locals 14

    .line 594
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 596
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda23;

    invoke-direct {v2, v1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/ns/SettingsPage$Host;)V

    const-string v1, "\u0421\u0445\u0435\u043c\u0430 \u0438 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430"

    const-string v3, "\u041f\u044f\u0442\u044c \u0441\u0445\u0435\u043c \u0441 \u043f\u0440\u0438\u043c\u0435\u0440\u043a\u043e\u0439, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043a\u043d\u043e\u043f\u043e\u043a, \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-direct {p0, v1, v3, v2}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 597
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda32;

    invoke-direct {v2, v1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/ns/SettingsPage$Host;)V

    const-string v1, "\u0413\u0435\u0439\u043c\u043f\u0430\u0434"

    const-string v3, "\u041d\u0430\u0437\u043d\u0430\u0447\u0438\u0442\u044c \u043a\u043d\u043e\u043f\u043a\u0438 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u0430"

    invoke-direct {p0, v1, v3, v2}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 599
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 600
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "menu_trackpad"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 601
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda33;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 602
    const-string v2, "\u0422\u0430\u0447\u043f\u0430\u0434 \u0432 \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b"

    const-string v3, "\u0421\u043f\u0440\u0430\u0432\u0430 \u0432\u043d\u0438\u0437\u0443: \u0432\u0435\u0434\u0438\u0442\u0435 \u043f\u0430\u043b\u044c\u0446\u0435\u043c, \u0447\u0442\u043e\u0431\u044b \u0434\u0432\u0438\u0433\u0430\u0442\u044c \u043a\u0443\u0440\u0441\u043e\u0440, \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0434\u043b\u044f \u0449\u0435\u043b\u0447\u043a\u0430. \u041f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0438\u0433\u0440\u044b."

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 604
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 605
    const-string v2, "\u041b\u0435\u043d\u0442\u0430 \u0441\u0435\u0442\u0435\u0432\u043e\u0433\u043e \u0431\u043e\u044f"

    const/high16 v3, 0x41680000    # 14.5f

    const v5, -0x131c38

    const/4 v6, 0x1

    invoke-direct {p0, v2, v3, v5, v6}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 606
    const-string v2, "\u041a\u043e\u0440\u043e\u0442\u043a\u0430\u044f \u2014 \u0442\u0440\u0438 \u0441\u0442\u0440\u043e\u043a\u0438 \u0438 \u0437\u043d\u0430\u0447\u043a\u0438 \u0437\u0430 \u0441\u0432\u043e\u0438 \u043f\u043e\u043f\u0430\u0434\u0430\u043d\u0438\u044f \u0438 \u0441\u0435\u0440\u0438\u0438. \u0421\u0447\u0451\u0442 \u0438 \u0437\u0430\u0445\u0432\u0430\u0442 \u0442\u043e\u0447\u0435\u043a \u0432\u0438\u0434\u043d\u044b \u0432 \u043b\u044e\u0431\u043e\u043c \u0440\u0435\u0436\u0438\u043c\u0435."

    const/high16 v3, 0x41380000    # 11.5f

    const v5, -0x65697c

    invoke-direct {p0, v2, v3, v5, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    new-instance v2, Lru/stalker/ns/SettingsWidgets$SegView;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/ns/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    .line 608
    const-string v3, "\u041f\u043e\u043b\u043d\u0430\u044f"

    const-string v7, "\u0412\u044b\u043a\u043b."

    const-string v8, "\u041a\u043e\u0440\u043e\u0442\u043a\u0430\u044f"

    filled-new-array {v8, v3, v7}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/ns/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 609
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "battle_notices"

    invoke-interface {v3, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3, v4}, Lru/stalker/ns/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 610
    new-instance v3, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v2, v3}, Lru/stalker/ns/SettingsWidgets$SegView;->setListener(Lru/stalker/ns/SettingsWidgets$OnPick;)V

    const/4 v3, 0x7

    .line 611
    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 612
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v12, 0x12c

    const/16 v13, 0x64

    .line 613
    const-string v8, "\u0427\u0443\u0432\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043e\u0431\u0437\u043e\u0440\u0430"

    const-string v9, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u044c \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u0430 \u043a\u0430\u043c\u0435\u0440\u044b \u043f\u0430\u043b\u044c\u0446\u0435\u043c"

    const-string v10, "look_sens"

    const/16 v11, 0xa

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lru/stalker/ns/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v12, 0x64

    const/16 v13, 0x32

    .line 621
    const-string v8, "\u041f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u044c \u043e\u0431\u0437\u043e\u0440\u0430"

    const-string v9, "\u0421\u0433\u043b\u0430\u0436\u0438\u0432\u0430\u0435\u0442 \u043f\u043e\u0432\u043e\u0440\u043e\u0442 \u043f\u0430\u043b\u044c\u0446\u0435\u043c \u0438 \u0433\u0438\u0440\u043e\u0441\u043a\u043e\u043f\u043e\u043c; 0% \u2014 \u043c\u0433\u043d\u043e\u0432\u0435\u043d\u043d\u043e"

    const-string v10, "look_smooth"

    const/4 v11, 0x0

    move-object v7, p0

    invoke-direct/range {v7 .. v13}, Lru/stalker/ns/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v12, 0xa0

    const/16 v13, 0x64

    .line 623
    const-string v8, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043a\u043d\u043e\u043f\u043e\u043a"

    const-string v9, "\u0421\u0435\u043d\u0441\u043e\u0440\u043d\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435 \u0438\u0433\u0440\u044b"

    const-string v10, "btn_scale"

    const/16 v11, 0x3c

    invoke-direct/range {v7 .. v13}, Lru/stalker/ns/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v12, 0x64

    const/16 v13, 0x37

    .line 624
    const-string v8, "\u041d\u0435\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u043a\u043d\u043e\u043f\u043e\u043a"

    const-string v9, "\u041d\u0430\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043a\u043d\u043e\u043f\u043a\u0438 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443"

    const-string v10, "btn_alpha"

    const/16 v11, 0xf

    invoke-direct/range {v7 .. v13}, Lru/stalker/ns/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 625
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->schemeTile()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 626
    iget-object v1, v7, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda36;

    invoke-direct {v2, v1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda36;-><init>(Lru/stalker/ns/SettingsPage$Host;)V

    const-string v1, "\u041a\u043d\u043e\u043f\u043a\u0438 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    const-string v3, "\u041a\u0430\u043a\u0438\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u0432\u0438\u0434\u043d\u044b \u0432 \u0438\u0433\u0440\u0435 \u0438 \u00ab\u0414\u0435\u0439\u0441\u0442\u0432\u0438\u0435\u00bb \u0432\u0441\u0435\u0433\u0434\u0430 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    invoke-direct {p0, v1, v3, v2}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 627
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 628
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "joy_static"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 629
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 630
    const-string v2, "\u0414\u0436\u043e\u0439\u0441\u0442\u0438\u043a \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    const-string v3, "\u041d\u0435 \u0435\u0437\u0434\u0438\u0442 \u0437\u0430 \u043f\u0430\u043b\u044c\u0446\u0435\u043c: \u0443\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u2014 \u0441 \u0441\u0430\u043c\u043e\u0433\u043e \u0434\u0436\u043e\u0439\u0441\u0442\u0438\u043a\u0430. \u0415\u0433\u043e \u043c\u0435\u0441\u0442\u043e \u2014 \u0432 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435 \u043a\u043d\u043e\u043f\u043e\u043a\u00bb"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 631
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 632
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "third_person"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 633
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda38;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda38;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 634
    const-string v2, "\u0412\u0438\u0434 \u043e\u0442 \u0442\u0440\u0435\u0442\u044c\u0435\u0433\u043e \u043b\u0438\u0446\u0430"

    const-string v3, "\u0413\u0435\u0440\u043e\u0439 \u0432\u0438\u0434\u0435\u043d \u0441\u043e \u0441\u043f\u0438\u043d\u044b, \u0447\u0435\u0440\u0435\u0437 \u043f\u043b\u0435\u0447\u043e; \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435 \u2014 \u043e\u0442 \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043b\u0438\u0446\u0430. \u0412 \u0438\u0433\u0440\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u043a\u043d\u043e\u043f\u043a\u0430 \u00ab\u0412\u0418\u0414\u00bb"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 636
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "hold_refire"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 637
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda39;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 638
    const-string v2, "\u0421\u0442\u0440\u0435\u043b\u044c\u0431\u0430 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435\u043c"

    const-string v3, "\u041f\u0438\u0441\u0442\u043e\u043b\u0435\u0442, \u0434\u0440\u043e\u0431\u043e\u0432\u0438\u043a \u0438 \u043e\u0434\u0438\u043d\u043e\u0447\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u0441\u0442\u0440\u0435\u043b\u044f\u044e\u0442, \u043f\u043e\u043a\u0430 \u0434\u0435\u0440\u0436\u0438\u0442\u0435 \u00ab\u041e\u0413\u041e\u041d\u042c\u00bb"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 639
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 640
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "lean_toggle"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 641
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda40;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 642
    const-string v2, "\u041d\u0430\u043a\u043b\u043e\u043d\u044b \u0431\u0435\u0437 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u044f"

    const-string v3, "\u041a\u043e\u0441\u043d\u0443\u043b\u0438\u0441\u044c \u00abQ\u00bb \u0438\u043b\u0438 \u00abE\u00bb \u2014 \u0433\u0435\u0440\u043e\u0439 \u0432\u044b\u0433\u043b\u044f\u0434\u044b\u0432\u0430\u0435\u0442, \u043a\u043e\u0441\u043d\u0443\u043b\u0438\u0441\u044c \u0435\u0449\u0451 \u0440\u0430\u0437 \u2014 \u0432\u044b\u043f\u0440\u044f\u043c\u0438\u043b\u0441\u044f"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 643
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 644
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "aim_hold"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 645
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda24;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 646
    const-string v2, "\u041f\u0440\u0438\u0446\u0435\u043b \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435\u043c"

    const-string v3, "\u0414\u0435\u0440\u0436\u0438\u0442\u0435 \u00ab\u041f\u0420\u0418\u0426\u0415\u041b\u00bb \u2014 \u0441\u043c\u043e\u0442\u0440\u0438\u0442\u0435 \u0432 \u043f\u0440\u0438\u0446\u0435\u043b, \u043e\u0442\u043f\u0443\u0441\u0442\u0438\u043b\u0438 \u2014 \u0432\u044b\u0448\u043b\u0438, \u043a\u0430\u043a \u0441 \u043f\u0440\u0430\u0432\u043e\u0439 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u043c\u044b\u0448\u0438"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 647
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 648
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "squad_hud"

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 649
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda25;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 650
    const-string v2, "\u041e\u043a\u043d\u043e \u043e\u0442\u0440\u044f\u0434\u0430"

    const-string v3, "\u0417\u0434\u043e\u0440\u043e\u0432\u044c\u0435 \u043d\u0430\u043d\u044f\u0442\u044b\u0445 \u043d\u0430\u0451\u043c\u043d\u0438\u043a\u043e\u0432 \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b. \u041a\u0430\u0441\u0430\u043d\u0438\u0435 \u0448\u0430\u043f\u043a\u0438 \u00ab\u041e\u0422\u0420\u042f\u0414\u00bb \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0435\u0442, \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u2014 \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u044c"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 653
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 654
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/ns/LiveSync;->on(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 655
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda26;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 656
    const-string v2, "\u0416\u0438\u0432\u044b\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b"

    const-string v3, "\u0414\u0432\u043e\u0439\u043d\u0438\u043a\u0438 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u043e\u0445\u043e\u0442\u043d\u0438\u043a\u0438 \u0437\u0430 \u0433\u043e\u043b\u043e\u0432\u043e\u0439. \u0420\u0435\u0439\u0434\u0435\u0440\u044b \u043f\u0440\u0438\u0445\u043e\u0434\u044f\u0442 \u0441\u0440\u0430\u0437\u0443, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u0447\u0443\u0436\u0438\u0435 \u0434\u0432\u043e\u0439\u043d\u0438\u043a\u0438 \u2014 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043f\u043b\u0430\u0442\u043d\u043e\u0433\u043e \u0440\u0435\u0439\u0434\u0430 (\u0440\u0430\u0437\u0434\u0435\u043b \u00ab\u0416\u0438\u0432\u044b\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b\u00bb). \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0438\u0445 \u043d\u0435\u0442 \u043d\u0438 \u0432 \u043e\u0434\u043d\u043e\u0439 \u0438\u0433\u0440\u0435"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 658
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 659
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "help_call"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 660
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 661
    const-string v2, "\u041a\u043d\u043e\u043f\u043a\u0430 \u00ab\u041f\u043e\u0434\u043c\u043e\u0433\u0430\u00bb"

    const-string v3, "\u0421\u0438\u0433\u043d\u0430\u043b\u044c\u043d\u0430\u044f \u0440\u0430\u043a\u0435\u0442\u0430 \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b: \u043f\u043e\u0437\u0432\u0430\u0442\u044c \u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c \u0436\u0438\u0432\u043e\u0433\u043e \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u0441\u0432\u043e\u0439 \u043e\u0442\u0440\u044f\u0434. \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043d\u0435\u0442 \u043a\u043d\u043e\u043f\u043a\u0438 \u0438 \u0447\u0443\u0436\u0438\u0445 \u0441\u0438\u0433\u043d\u0430\u043b\u043e\u0432 \u0432 \u0438\u0433\u0440\u0435. \u0423\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u2014 \u043f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u044c"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 664
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 665
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/ns/SocialApi;->plaquesOn(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 666
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 667
    const-string v2, "\u041f\u043b\u0430\u0448\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434 \u0432 \u0438\u0433\u0440\u0435"

    const-string v3, "\u0427\u0443\u0436\u0438\u0435 \u043e\u0445\u043e\u0442\u044b \u043b\u0435\u0433\u0435\u043d\u0434, \u0430\u043d\u043e\u043d\u0441\u044b \u0438 \u0442\u0430\u0431\u043b\u0438\u0447\u043a\u0438 \u00ab\u0417\u0434\u0435\u0441\u044c \u043f\u0430\u043b\u2026\u00bb \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b. \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0438\u0445 \u043d\u0435\u0442; \u0435\u0441\u043b\u0438 \u043b\u0435\u0433\u0435\u043d\u0434\u0430 \u0438\u0434\u0451\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438, \u044d\u0442\u043e \u0432\u0438\u0434\u043d\u043e \u0432\u0441\u0435\u0433\u0434\u0430"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 670
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 671
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/ns/SocialApi;->quiet(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 672
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 673
    const-string v2, "\u0422\u0438\u0445\u0430\u044f \u0438\u0433\u0440\u0430"

    const-string v3, "\u0411\u0435\u0437 \u043f\u043b\u0430\u0448\u0435\u043a \u043b\u0435\u0433\u0435\u043d\u0434, \u043f\u0430\u0432\u0448\u0438\u0445, \u00ab\u0416\u0438\u0432\u044b\u0445\u00bb \u0438 \u0447\u0443\u0436\u0438\u0445 \u00ab\u041f\u043e\u0434\u043c\u043e\u0433\u00bb \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b. \u041e\u0431 \u0443\u0433\u0440\u043e\u0437\u0435 \u0432\u0430\u043c \u0441\u043a\u0430\u0436\u0435\u0442 \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v12, 0x82

    const/16 v13, 0x64

    .line 674
    const-string v8, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043f\u043b\u0430\u0448\u0435\u043a"

    const-string v9, "\u041f\u043b\u0430\u0448\u043a\u0438 \u043b\u0435\u0433\u0435\u043d\u0434 \u0438 \u00ab\u0416\u0438\u0432\u044b\u0445\u00bb, \u00ab\u041f\u043e\u0434\u043c\u043e\u0433\u0430\u00bb, \u043e\u043a\u043d\u043e \u043e\u0442\u0440\u044f\u0434\u0430 \u0438 \u043c\u0435\u0434\u0430\u043b\u0438 \u043f\u043e\u0432\u0435\u0440\u0445 \u0438\u0433\u0440\u044b"

    const-string v10, "plaque_scale"

    const/16 v11, 0x50

    invoke-direct/range {v7 .. v13}, Lru/stalker/ns/SettingsPage;->prefSlider(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 676
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 677
    iget-object v2, v7, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "touch_windows_on"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2, v4}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 678
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 679
    const-string v2, "\u041e\u043a\u043d\u0430 \u0438\u0433\u0440\u044b \u043f\u043e\u0434 \u0442\u0435\u043b\u0435\u0444\u043e\u043d"

    const-string v3, "\u0420\u044e\u043a\u0437\u0430\u043a, \u0442\u043e\u0440\u0433\u043e\u0432\u043b\u044f \u0438 \u0440\u0430\u0437\u0433\u043e\u0432\u043e\u0440 \u043f\u043e\u0434 \u043f\u0430\u043b\u0435\u0446. \u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043e\u043a\u043d\u0430 \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435. \u0421 \u043c\u043e\u0434\u043e\u043c \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb \u0432\u0441\u0435\u0433\u0434\u0430 \u043e\u043a\u043d\u0430 \u043c\u043e\u0434\u0430"

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 681
    iget-object v1, v7, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda31;

    invoke-direct {v2, v1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda31;-><init>(Lru/stalker/ns/SettingsPage$Host;)V

    const-string v1, "\u0413\u0438\u0440\u043e\u0441\u043a\u043e\u043f \u0438 \u043f\u043e\u043c\u043e\u0449\u044c \u0432 \u043d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0438"

    const-string v3, "\u041d\u0430\u0432\u043e\u0434\u0438\u0442\u044c\u0441\u044f \u043f\u043e\u0432\u043e\u0440\u043e\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-direct {p0, v1, v3, v2}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 682
    invoke-direct {p0, p1, v0}, Lru/stalker/ns/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 683
    const-string v0, "\u0412 \u0438\u0433\u0440\u0435 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u2014 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u00ab\u041c\u0415\u041d\u042e\u00bb. \u0412 \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b: \u043a\u0430\u0441\u0430\u043d\u0438\u0435 \u2014 \u0449\u0435\u043b\u0447\u043e\u043a, \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u2014 \u043f\u0440\u0430\u0432\u044b\u0439 \u0449\u0435\u043b\u0447\u043e\u043a, \u0434\u0432\u0430 \u043f\u0430\u043b\u044c\u0446\u0430 \u2014 \u043f\u0440\u043e\u043a\u0440\u0443\u0442\u043a\u0430. \u0421\u043d\u0438\u043c\u043e\u043a \u044d\u043a\u0440\u0430\u043d\u0430 \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a \u2014 \u0432 \u0438\u0433\u0440\u0435: \u043a\u0440\u0443\u0433 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u0432 \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0421\u043d\u0438\u043c\u043e\u043a \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a\u00bb."

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v0, v1, v5, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xa

    .line 686
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildOther(Landroid/widget/LinearLayout;)V
    .locals 14

    .line 740
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 741
    const-string v1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/high16 v2, 0x41680000    # 14.5f

    const v3, -0x131c38

    const/4 v4, 0x1

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 742
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 743
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 746
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 747
    :cond_0
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->dirText:Landroid/widget/TextView;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 748
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 749
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 750
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    const-string v5, "\u0414\u0440\u0443\u0433\u0430\u044f \u043f\u0430\u043f\u043a\u0430"

    const/high16 v6, 0x42180000    # 38.0f

    invoke-interface {v3, v5, v2, v6}, Lru/stalker/ns/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x41600000    # 14.0f

    .line 751
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 752
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {p0, v9}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v10

    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {p0, v12}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v13

    invoke-virtual {v3, v8, v10, v11, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 753
    new-instance v8, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda8;

    invoke-direct {v8, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 754
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 755
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    const-string v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443"

    invoke-interface {v3, v8, v2, v6}, Lru/stalker/ns/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    .line 756
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 757
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v5

    invoke-direct {p0, v9}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v8

    invoke-direct {p0, v12}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v9

    invoke-virtual {v3, v5, v6, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 758
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda12;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 759
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 760
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 761
    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0x8

    .line 762
    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 763
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->p2pTile()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-static {v0, v1}, Lru/stalker/ns/CloudSaves;->settingsTile(Landroid/content/Context;Lru/stalker/ns/SettingsPage$Host;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 767
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 768
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda13;

    invoke-direct {v5, v1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/ns/SettingsPage$Host;)V

    const-string v1, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    const-string v6, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0436\u0443\u0440\u043d\u0430\u043b\u0430 \u0438\u0433\u0440\u044b \u2014 \u0434\u043b\u044f \u043f\u043e\u0438\u0441\u043a\u0430 \u043e\u0448\u0438\u0431\u043e\u043a \u0438 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u0439 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, v1, v6, v5}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 770
    new-instance v1, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda14;-><init>(Lru/stalker/ns/SettingsPage;)V

    const-string v5, "\u0427\u0430\u0441\u0442\u044b\u0435 \u0432\u043e\u043f\u0440\u043e\u0441\u044b"

    const-string v6, "\u041a\u043d\u043e\u043f\u043a\u0438 \u0438 \u043a\u043b\u0430\u0432\u0438\u0448\u0438, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043d\u0430 \u0432\u0441\u0435 \u0438\u0433\u0440\u044b, \u0441\u043d\u0438\u043c\u043e\u043a \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a, \u0442\u0438\u0445\u0430\u044f \u0438\u0433\u0440\u0430, \u043e\u0431\u043b\u0430\u043a\u043e, \u043e\u0442\u0440\u044f\u0434 \u0438 \u0441\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 772
    new-instance v1, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda15;-><init>(Lru/stalker/ns/SettingsPage;)V

    const-string v5, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v6, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u0438 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0430\u0442\u0435\u043b\u0438 \u2014 \u043a\u0430\u043a \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438. \u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u043c\u043e\u0434\u044b \u0438 \u043f\u043e\u043a\u0443\u043f\u043a\u0438 \u043d\u0435 \u0442\u0440\u043e\u0433\u0430\u044e\u0442\u0441\u044f"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 774
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->introSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    .line 775
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda16;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 776
    const-string v1, "\u0421\u0440\u0430\u0437\u0443 \u0432 \u043c\u0435\u043d\u044e, \u0431\u0435\u0437 \u0440\u043e\u043b\u0438\u043a\u043e\u0432 \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435"

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->introSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    const-string v6, "\u041f\u0440\u043e\u043f\u0443\u0441\u043a\u0430\u0442\u044c \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0438"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 777
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 778
    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "vibro"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 779
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda17;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 780
    const-string v5, "\u041e\u0442\u0434\u0430\u0447\u0430 \u0432 \u0440\u0443\u043a\u0443"

    const-string v6, "\u0423 \u043a\u0430\u0436\u0434\u043e\u0433\u043e \u043e\u0440\u0443\u0436\u0438\u044f \u0441\u0432\u043e\u0439 \u0432\u044b\u0441\u0442\u0440\u0435\u043b, \u043f\u043e\u043f\u0430\u0434\u0430\u043d\u0438\u044f, \u0432\u0437\u0440\u044b\u0432\u044b \u0440\u044f\u0434\u043e\u043c, \u0441\u0447\u0451\u0442\u0447\u0438\u043a \u0413\u0435\u0439\u0433\u0435\u0440\u0430, \u043f\u0441\u0438-\u0443\u0434\u0430\u0440 \u0438 \u043c\u0435\u0434\u0430\u043b\u0438"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 781
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 782
    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "pause_shop"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 783
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda18;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda18;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 784
    const-string v5, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d \u0432 \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b"

    const-string v6, "\u041a\u043d\u043e\u043f\u043a\u0430 \u00ab\u041c\u0430\u0433\u0430\u0437\u0438\u043d\u00bb \u043f\u043e\u0432\u0435\u0440\u0445 \u043c\u0435\u043d\u044e \u0438\u0433\u0440\u044b. \u041f\u043e\u043a\u0443\u043f\u043a\u0438 \u0434\u043e\u0441\u0442\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u0438 \u0431\u0435\u0437 \u043d\u0435\u0451"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 785
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->audioSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    .line 786
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda19;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda19;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 787
    const-string v1, "\u0415\u0441\u043b\u0438 \u0437\u0432\u0443\u043a\u0430 \u043d\u0435\u0442, \u0445\u0440\u0438\u043f\u0438\u0442 \u0438\u043b\u0438 \u043f\u0440\u043e\u043f\u0430\u0434\u0430\u0435\u0442 \u2014 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0438 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->audioSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    const-string v6, "\u0417\u0430\u043f\u0430\u0441\u043d\u043e\u0439 \u0432\u044b\u0432\u043e\u0434 \u0437\u0432\u0443\u043a\u0430"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 790
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 791
    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "keep_gfx"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v1, v5, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 792
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda20;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 793
    const-string v5, "\u041d\u0435 \u0443\u043f\u0440\u043e\u0449\u0430\u0442\u044c \u0433\u0440\u0430\u0444\u0438\u043a\u0443 \u0441\u0430\u043c\u043e\u0439"

    const-string v6, "\u041f\u0440\u0438 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0442\u0435\u043d\u0438 \u0441\u043e\u043b\u043d\u0446\u0430 \u0438 \u043b\u0443\u0447\u0438. \u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043a\u0430\u043a \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445, \u043d\u043e \u043a\u0430\u0434\u0440\u043e\u0432 \u043c\u043e\u0436\u0435\u0442 \u0441\u0442\u0430\u0442\u044c \u043c\u0435\u043d\u044c\u0448\u0435"

    invoke-direct {p0, v5, v6, v1}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 795
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->glSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    .line 796
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 797
    const-string v1, "\u0414\u043b\u044f \u043f\u043e\u0438\u0441\u043a\u0430 \u043e\u0448\u0438\u0431\u043e\u043a \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438 \u043f\u043e \u043f\u0440\u043e\u0441\u044c\u0431\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438. \u0418\u0433\u0440\u0430 \u043c\u0435\u0434\u043b\u0435\u043d\u043d\u0435\u0435"

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->glSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    const-string v6, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0433\u0440\u0430\u0444\u0438\u043a\u0438"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 798
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->reportsSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    .line 799
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda10;

    invoke-direct {v5}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v1, v5}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 800
    const-string v1, "\u041f\u043e\u0441\u043b\u0435 \u0432\u044b\u043b\u0435\u0442\u0430 \u2014 \u0442\u0435\u043a\u0441\u0442 \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0431\u0435\u0437 \u043b\u0438\u0447\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445"

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->reportsSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    const-string v6, "\u041e\u0442\u0447\u0451\u0442\u044b \u043e\u0431 \u043e\u0448\u0438\u0431\u043a\u0430\u0445"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 802
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/ns/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ns/GameFiles;->fotoStatus(Ljava/io/File;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 804
    new-instance v5, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v6, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lru/stalker/ns/SettingsPage;->fotoSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    .line 805
    new-instance v6, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda11;

    invoke-direct {v6, p0, v1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/ns/SettingsPage;I)V

    invoke-virtual {v5, v6}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 819
    const-string v1, "\u0421\u044e\u0436\u0435\u0442, \u043b\u043e\u043a\u0430\u0446\u0438\u0438 \u0438 \u043c\u0435\u0445\u0430\u043d\u0438\u043a\u0438 \u043c\u043e\u0434\u0430. \u0421\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438, \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u0430\u044f \u0438\u0433\u0440\u0430 \u043d\u0435 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f"

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->fotoSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    const-string v6, "\u041c\u043e\u0434 \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb"

    invoke-direct {p0, v6, v1, v5}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 822
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 823
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 824
    invoke-direct {p0, v1, v0}, Lru/stalker/ns/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    .line 825
    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 826
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->version()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41300000    # 11.0f

    const v3, -0x75798a

    invoke-direct {p0, v0, v1, v3, v2}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0xa

    .line 827
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildTab(I)Landroid/view/View;
    .locals 6

    .line 281
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 282
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 283
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-nez p1, :cond_0

    .line 284
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->presetRow()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    const/4 v1, 0x3

    if-gt p1, v1, :cond_4

    .line 286
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 287
    sget-object v3, Lru/stalker/ns/SettingsPage;->LAYOUT:[[Ljava/lang/String;

    aget-object p1, v3, p1

    array-length v3, p1

    :goto_0
    if-ge v2, v3, :cond_3

    aget-object v4, p1, v2

    .line 288
    const-string v5, "#res"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->resTile()Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 289
    :cond_1
    const-string v5, "#fps"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->fpsTile()Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 290
    :cond_2
    invoke-static {v4}, Lru/stalker/ns/GameSettings;->opt(Ljava/lang/String;)Lru/stalker/ns/GameSettings$Opt;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->optTile(Lru/stalker/ns/GameSettings$Opt;)Landroid/view/View;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 292
    :cond_3
    invoke-direct {p0, v0, v1}, Lru/stalker/ns/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-object v0

    :cond_4
    const/4 v1, 0x6

    if-ne p1, v1, :cond_6

    .line 294
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 295
    invoke-static {v1}, Lru/stalker/ns/GameSettings;->section(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/ns/GameSettings$Opt;

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->optTile(Lru/stalker/ns/GameSettings$Opt;)Landroid/view/View;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 296
    :cond_5
    invoke-direct {p0, v0, p1}, Lru/stalker/ns/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-object v0

    :cond_6
    const/4 v1, 0x4

    if-ne p1, v1, :cond_7

    .line 298
    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->buildControls(Landroid/widget/LinearLayout;)V

    return-object v0

    .line 300
    :cond_7
    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->buildOther(Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method private change(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 449
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 451
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->save(Ljava/util/Map;)V

    const/4 p1, 0x1

    .line 453
    invoke-direct {p0, p1}, Lru/stalker/ns/SettingsPage;->updateDerived(Z)V

    .line 454
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateHeader()V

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

    .line 352
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 353
    sget-object v1, Lru/stalker/ns/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/ns/GameSettings$Opt;

    iget-object v3, v2, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    iget-object v2, v2, Lru/stalker/ns/GameSettings$Opt;->def:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private fpsCap()I
    .locals 4

    .line 484
    sget-object v0, Lru/stalker/ns/GameFiles;->FPS_LIMITS:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "fps_idx"

    const/4 v3, 0x4

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 485
    sget-object v1, Lru/stalker/ns/GameFiles;->FPS_LIMITS:[I

    aget v0, v1, v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x4b

    :cond_0
    return v0
.end method

.method private fpsTile()Landroid/view/View;
    .locals 7

    .line 565
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 566
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 567
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 568
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v3, -0x131c38

    const/4 v4, 0x1

    .line 569
    const-string v5, "\u0427\u0430\u0441\u0442\u043e\u0442\u0430 \u043a\u0430\u0434\u0440\u043e\u0432"

    const/high16 v6, 0x41680000    # 14.5f

    invoke-direct {p0, v5, v6, v3, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 570
    new-instance v3, Lru/stalker/ns/SettingsWidgets$CostView;

    iget-object v4, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Lru/stalker/ns/SettingsWidgets$CostView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x2

    .line 571
    invoke-virtual {v3, v4, v6}, Lru/stalker/ns/SettingsWidgets$CostView;->set(IF)V

    .line 572
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 573
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 575
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->maxScreenHz()I

    move-result v1

    const/16 v3, 0x3c

    if-le v1, v3, :cond_0

    .line 577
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

    const v5, -0x65697c

    .line 576
    invoke-direct {p0, v1, v3, v5, v2}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x3

    .line 579
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 580
    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 581
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SegView;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->fpsSeg:Lru/stalker/ns/SettingsWidgets$SegView;

    .line 582
    sget-object v2, Lru/stalker/ns/GameFiles;->FPS_NAMES:[Ljava/lang/String;

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 583
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->fpsSeg:Lru/stalker/ns/SettingsWidgets$SegView;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SegView;->setListener(Lru/stalker/ns/SettingsWidgets$OnPick;)V

    .line 587
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->fpsSeg:Lru/stalker/ns/SettingsWidgets$SegView;

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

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

    .line 317
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 318
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 319
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 320
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 322
    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    add-int/lit8 v6, v1, 0x1

    .line 323
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_0

    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 324
    :cond_0
    new-instance v6, Landroid/view/View;

    iget-object v7, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    :goto_1
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 326
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-nez v5, :cond_1

    move v4, v0

    goto :goto_2

    :cond_1
    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    :goto_2
    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 327
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_2
    return-void
.end method

.method static synthetic lambda$buildOther$35(Z)V
    .locals 2

    .line 799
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

.method static synthetic lambda$new$1(Lru/stalker/ns/SettingsPage$Host;Landroid/view/View;)V
    .locals 0

    .line 163
    invoke-interface {p0}, Lru/stalker/ns/SettingsPage$Host;->back()V

    return-void
.end method

.method static synthetic lambda$optTile$4(Lru/stalker/ns/SettingsPage$Bound;Landroid/view/View;)V
    .locals 0

    .line 412
    iget-object p0, p0, Lru/stalker/ns/SettingsPage$Bound;->sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    invoke-virtual {p0}, Lru/stalker/ns/SettingsWidgets$SwitchView;->performClick()Z

    return-void
.end method

.method static synthetic lambda$switchTile$37(Lru/stalker/ns/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 847
    invoke-virtual {p0}, Lru/stalker/ns/SettingsWidgets$SwitchView;->performClick()Z

    return-void
.end method

.method private maxScreenHz()I
    .locals 6

    const/4 v0, 0x0

    .line 554
    :try_start_0
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 555
    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    move-result v2

    .line 557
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

    .line 558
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

    .line 1087
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1088
    invoke-direct {p0, p1}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private optTile(Lru/stalker/ns/GameSettings$Opt;)Landroid/view/View;
    .locals 11

    .line 380
    new-instance v0, Lru/stalker/ns/SettingsPage$Bound;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lru/stalker/ns/SettingsPage$Bound;-><init>(Lru/stalker/ns/SettingsPage-IA;)V

    .line 381
    iput-object p1, v0, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    .line 382
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 383
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 384
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 385
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 386
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->dot:Landroid/view/View;

    .line 387
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x1

    .line 388
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v6, -0xd31a8

    .line 389
    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 390
    iget-object v7, v0, Lru/stalker/ns/SettingsPage$Bound;->dot:Landroid/view/View;

    invoke-virtual {v7, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 391
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v8

    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v9

    invoke-direct {v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 392
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 393
    iget-object v8, v0, Lru/stalker/ns/SettingsPage$Bound;->dot:Landroid/view/View;

    invoke-virtual {v2, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 394
    iget-object v4, p1, Lru/stalker/ns/GameSettings$Opt;->label:Ljava/lang/String;

    const/high16 v8, 0x41680000    # 14.5f

    const v9, -0x131c38

    invoke-direct {p0, v4, v8, v9, v5}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 395
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 396
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 397
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v8, v3, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    new-instance v4, Lru/stalker/ns/SettingsWidgets$CostView;

    iget-object v8, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v8}, Lru/stalker/ns/SettingsWidgets$CostView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->cost:Lru/stalker/ns/SettingsWidgets$CostView;

    .line 399
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 400
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v7, 0x41000000    # 8.0f

    .line 401
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 402
    iget-object v7, v0, Lru/stalker/ns/SettingsPage$Bound;->cost:Lru/stalker/ns/SettingsWidgets$CostView;

    invoke-virtual {v2, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    iget-object v4, p1, Lru/stalker/ns/GameSettings$Opt;->kind:Lru/stalker/ns/GameSettings$Kind;

    sget-object v7, Lru/stalker/ns/GameSettings$Kind;->TOGGLE:Lru/stalker/ns/GameSettings$Kind;

    if-ne v4, v7, :cond_0

    .line 404
    new-instance v4, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v6, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    .line 405
    iget-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    new-instance v6, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda43;

    invoke-direct {v6, p0, p1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda43;-><init>(Lru/stalker/ns/SettingsPage;Lru/stalker/ns/GameSettings$Opt;)V

    invoke-virtual {v4, v6}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    .line 409
    iget-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 411
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 412
    new-instance v4, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda44;

    invoke-direct {v4, v0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda44;-><init>(Lru/stalker/ns/SettingsPage$Bound;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 413
    :cond_0
    iget-object v4, p1, Lru/stalker/ns/GameSettings$Opt;->kind:Lru/stalker/ns/GameSettings$Kind;

    sget-object v7, Lru/stalker/ns/GameSettings$Kind;->SLIDER:Lru/stalker/ns/GameSettings$Kind;

    if-ne v4, v7, :cond_1

    .line 414
    const-string v4, ""

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v4, v7, v6, v5}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->value:Landroid/widget/TextView;

    .line 415
    iget-object v4, v0, Lru/stalker/ns/SettingsPage$Bound;->value:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    :cond_1
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 418
    iget-object v2, p1, Lru/stalker/ns/GameSettings$Opt;->hint:Ljava/lang/String;

    const/high16 v4, 0x41380000    # 11.5f

    const v5, -0x65697c

    invoke-direct {p0, v2, v4, v5, v3}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x2

    .line 419
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 420
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 421
    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    iget-object v2, p1, Lru/stalker/ns/GameSettings$Opt;->kind:Lru/stalker/ns/GameSettings$Kind;

    sget-object v3, Lru/stalker/ns/GameSettings$Kind;->CHOICE:Lru/stalker/ns/GameSettings$Kind;

    if-ne v2, v3, :cond_2

    .line 423
    new-instance v2, Lru/stalker/ns/SettingsWidgets$SegView;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/ns/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/ns/SettingsPage$Bound;->seg:Lru/stalker/ns/SettingsWidgets$SegView;

    .line 424
    iget-object v2, v0, Lru/stalker/ns/SettingsPage$Bound;->seg:Lru/stalker/ns/SettingsWidgets$SegView;

    iget-object v3, p1, Lru/stalker/ns/GameSettings$Opt;->names:[Ljava/lang/String;

    invoke-virtual {v2, v3}, Lru/stalker/ns/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 425
    iget-object v2, v0, Lru/stalker/ns/SettingsPage$Bound;->seg:Lru/stalker/ns/SettingsWidgets$SegView;

    new-instance v3, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda45;

    invoke-direct {v3, p0, p1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda45;-><init>(Lru/stalker/ns/SettingsPage;Lru/stalker/ns/GameSettings$Opt;)V

    invoke-virtual {v2, v3}, Lru/stalker/ns/SettingsWidgets$SegView;->setListener(Lru/stalker/ns/SettingsWidgets$OnPick;)V

    .line 426
    iget-object p1, v0, Lru/stalker/ns/SettingsPage$Bound;->seg:Lru/stalker/ns/SettingsWidgets$SegView;

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 427
    :cond_2
    iget-object v2, p1, Lru/stalker/ns/GameSettings$Opt;->kind:Lru/stalker/ns/GameSettings$Kind;

    sget-object v3, Lru/stalker/ns/GameSettings$Kind;->SLIDER:Lru/stalker/ns/GameSettings$Kind;

    if-ne v2, v3, :cond_3

    .line 428
    new-instance v2, Lru/stalker/ns/SettingsWidgets$SliderView;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/ns/SettingsWidgets$SliderView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/ns/SettingsPage$Bound;->sl:Lru/stalker/ns/SettingsWidgets$SliderView;

    .line 429
    iget-object v2, v0, Lru/stalker/ns/SettingsPage$Bound;->sl:Lru/stalker/ns/SettingsWidgets$SliderView;

    new-instance v3, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda46;

    invoke-direct {v3, p0, p1, v0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda46;-><init>(Lru/stalker/ns/SettingsPage;Lru/stalker/ns/GameSettings$Opt;Lru/stalker/ns/SettingsPage$Bound;)V

    invoke-virtual {v2, v3}, Lru/stalker/ns/SettingsWidgets$SliderView;->setListener(Lru/stalker/ns/SettingsWidgets$OnSlide;)V

    .line 434
    iget-object p1, v0, Lru/stalker/ns/SettingsPage$Bound;->sl:Lru/stalker/ns/SettingsWidgets$SliderView;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    :cond_3
    :goto_1
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method private p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 8

    .line 1045
    new-instance v0, Lru/stalker/ns/SettingsWidgets$SwitchView;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/ns/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 1046
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, p4}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    .line 1047
    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    if-eqz v1, :cond_0

    move-object v1, p2

    goto :goto_0

    :cond_0
    move-object v1, p3

    .line 1048
    :goto_0
    invoke-direct {p0, p1, v1, v0}, Lru/stalker/ns/SettingsPage;->switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    .line 1052
    :try_start_0
    move-object v3, p1

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1053
    check-cast v2, Landroid/view/ViewGroup;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1054
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    :catch_0
    :cond_1
    move-object v5, v1

    .line 1057
    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;

    move-object v3, p0

    move-object v6, p2

    move-object v7, p3

    move-object v4, p4

    invoke-direct/range {v2 .. v7}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/ns/SettingsPage;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setListener(Lru/stalker/ns/SettingsWidgets$OnToggle;)V

    return-object p1
.end method

.method private p2pTile()Landroid/view/View;
    .locals 11

    .line 994
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 995
    const-string v1, "\u041e\u0411\u041c\u0415\u041d \u0424\u0410\u0419\u041b\u0410\u041c\u0418 \u041c\u0415\u0416\u0414\u0423 \u0418\u0413\u0420\u041e\u041a\u0410\u041c\u0418"

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x1f48d0

    const/4 v4, 0x1

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    .line 996
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 997
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 998
    const-string v1, "\u0418\u0433\u0440\u044b \u0438 \u043c\u043e\u0434\u044b (Anomaly, \u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u0430\u044f \u0441\u043e\u043b\u044f\u043d\u043a\u0430\u00bb, \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb, \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb) \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0441\u0440\u0430\u0437\u0443 \u043e\u0442 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u2014 \u0431\u044b\u0441\u0442\u0440\u0435\u0435 \u0438 \u0431\u0435\u0437 \u043e\u0447\u0435\u0440\u0435\u0434\u0435\u0439. \u0421\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f \u0437\u0430\u0448\u0438\u0444\u0440\u043e\u0432\u0430\u043d\u044b, \u043a\u0430\u0436\u0434\u044b\u0439 \u043a\u0443\u0441\u043e\u043a \u0441\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u0441 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u043e\u0439 \u0441\u0443\u043c\u043c\u043e\u0439. \u041f\u043e\u043a\u0430 \u0438\u0434\u0451\u0442 \u0438\u0433\u0440\u0430, \u0440\u0430\u0437\u0434\u0430\u0447\u0438 \u043d\u0435\u0442. \u0420\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u043e, \u0447\u0442\u043e \u0443 \u0432\u0430\u0441 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043e \u0438 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e, \u2014 \u043b\u0438\u0448\u043d\u0435\u0439 \u043f\u0430\u043c\u044f\u0442\u0438 \u0440\u0430\u0437\u0434\u0430\u0447\u0430 \u043d\u0435 \u0437\u0430\u043d\u0438\u043c\u0430\u0435\u0442. \u00ab\u0422\u0435\u043d\u044c\u00bb, \u00ab\u0417\u043e\u0432\u00bb \u0438 \u00ab\u041d\u0435\u0431\u043e\u00bb \u0447\u0435\u0440\u0435\u0437 \u043e\u0431\u043c\u0435\u043d \u043d\u0435 \u0438\u0434\u0443\u0442: \u0438\u0445 \u0444\u0430\u0439\u043b\u044b \u2014 \u0432\u0430\u0448\u0430 \u043a\u043e\u043f\u0438\u044f \u0438\u0433\u0440\u044b."

    const/high16 v2, 0x41380000    # 11.5f

    const v5, -0x65697c

    const/4 v6, 0x0

    invoke-direct {p0, v1, v2, v5, v6}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v5, 0x0

    const v7, 0x3f8ccccd    # 1.1f

    .line 1004
    invoke-virtual {v1, v5, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v5, 0x4

    .line 1005
    invoke-direct {p0, v5}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1006
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1007
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1008
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1010
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0438\u0433\u0440\u044b \u0438 \u043c\u043e\u0434\u044b \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    const-string v8, "p2p_down"

    const-string v9, "\u041a\u0430\u0447\u0430\u0442\u044c \u043e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432"

    const-string v10, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0447\u0430\u0441\u0442\u0438 \u0444\u0430\u0439\u043b\u043e\u0432 \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0443 \u0438\u0433\u0440\u043e\u043a\u043e\u0432, \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0435 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/ns/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1012
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0432\u044b \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043e\u0442\u0434\u0430\u0451\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u043c \u0438\u0433\u0440\u043e\u043a\u0430\u043c"

    const-string v8, "p2p_seed"

    const-string v9, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0435"

    const-string v10, "\u041f\u043e\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u2014 \u043f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u043c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0431\u044b\u0441\u0442\u0440\u0435\u0435"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/ns/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1014
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0432 \u0444\u043e\u043d\u0435 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f"

    const-string v8, "p2p_bg"

    const-string v9, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u043d\u0430 \u0437\u0430\u0440\u044f\u0434\u043a\u0435"

    const-string v10, "\u0412 \u0444\u043e\u043d\u0435, \u043f\u043e\u043a\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0437\u0430\u0440\u044f\u0436\u0430\u0435\u0442\u0441\u044f, \u0431\u0435\u0437 \u0437\u043d\u0430\u0447\u043a\u0430 \u0432 \u0448\u0442\u043e\u0440\u043a\u0435"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/ns/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1016
    const-string v7, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0440\u0430\u0437\u0434\u0430\u0447\u0430 \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u043e Wi-Fi, \u0442\u0440\u0430\u0444\u0438\u043a \u0442\u0430\u0440\u0438\u0444\u0430 \u043d\u0435 \u0442\u0440\u0430\u0442\u0438\u0442\u0441\u044f"

    const-string v8, "p2p_mobile"

    const-string v9, "\u0420\u0430\u0437\u0434\u0430\u0432\u0430\u0442\u044c \u043f\u043e \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u043e\u0439 \u0441\u0435\u0442\u0438"

    const-string v10, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0440\u0430\u0437\u0434\u0430\u0447\u0430 \u0438 \u043f\u043e \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u043e\u0439 \u0441\u0435\u0442\u0438, \u0442\u0440\u0430\u0442\u0438\u0442\u0441\u044f \u0442\u0440\u0430\u0444\u0438\u043a \u0442\u0430\u0440\u0438\u0444\u0430"

    invoke-direct {p0, v9, v10, v7, v8}, Lru/stalker/ns/SettingsPage;->p2pSwitch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1018
    invoke-direct {p0, v1, v5}, Lru/stalker/ns/SettingsPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;)V

    const/4 v5, 0x6

    .line 1019
    invoke-direct {p0, v5}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1020
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1021
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1022
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1023
    const-string v5, "\u041e\u0442\u0434\u0430\u0432\u0430\u0442\u044c \u043d\u0435 \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u041c\u0411/\u0441"

    const/high16 v7, 0x41500000    # 13.0f

    const v8, -0x131c38

    invoke-direct {p0, v5, v7, v8, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1024
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1025
    new-instance v4, Lru/stalker/ns/SettingsWidgets$SegView;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lru/stalker/ns/SettingsWidgets$SegView;-><init>(Landroid/content/Context;)V

    .line 1026
    sget-object v5, Lru/stalker/hub/P2p;->UP_NAMES:[Ljava/lang/String;

    invoke-virtual {v4, v5}, Lru/stalker/ns/SettingsWidgets$SegView;->setNames([Ljava/lang/String;)V

    .line 1027
    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lru/stalker/hub/P2p;->upIndex(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5, v6}, Lru/stalker/ns/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 1028
    new-instance v5, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v4}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/ns/SettingsPage;Lru/stalker/ns/SettingsWidgets$SegView;)V

    invoke-virtual {v4, v5}, Lru/stalker/ns/SettingsWidgets$SegView;->setListener(Lru/stalker/ns/SettingsWidgets$OnPick;)V

    .line 1029
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 1030
    invoke-direct {p0, v7}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1031
    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 1032
    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41480000    # 12.5f

    .line 1033
    const-string v5, ""

    invoke-direct {p0, v5, v1, v8, v6}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->p2pStatus:Landroid/widget/TextView;

    .line 1034
    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1035
    invoke-direct {p0, v5, v2, v3, v6}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->p2pTotal:Landroid/widget/TextView;

    const/4 v2, 0x3

    .line 1036
    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1037
    new-instance v1, Lru/stalker/ns/SettingsPage$2;

    invoke-direct {v1, p0}, Lru/stalker/ns/SettingsPage$2;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-object v0
.end method

.method private pixelsFactor()F
    .locals 3

    .line 479
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->renderHeight()I

    move-result v1

    invoke-interface {v0, v1}, Lru/stalker/ns/SettingsPage$Host;->renderSize(I)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 480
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

    .line 690
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 691
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 692
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 693
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41680000    # 14.5f

    const v4, -0x131c38

    const/4 v5, 0x1

    .line 694
    invoke-direct {p0, p1, v2, v4, v5}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41600000    # 14.0f

    const v2, -0xd31a8

    .line 695
    const-string v4, ""

    invoke-direct {p0, v4, p1, v2, v5}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 696
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 697
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v0, -0x65697c

    .line 698
    invoke-direct {p0, p2, p1, v0, v1}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v6, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 699
    new-instance p1, Lru/stalker/ns/SettingsWidgets$SliderView;

    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Lru/stalker/ns/SettingsWidgets$SliderView;-><init>(Landroid/content/Context;)V

    .line 700
    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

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

    .line 701
    invoke-virtual {p1, v0}, Lru/stalker/ns/SettingsWidgets$SliderView;->setValue(F)V

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "%"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 703
    new-instance v0, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda41;

    move-object v1, p0

    move-object v5, p3

    move v2, p4

    move v3, p5

    invoke-direct/range {v0 .. v5}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda41;-><init>(Lru/stalker/ns/SettingsPage;IILandroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lru/stalker/ns/SettingsWidgets$SliderView;->setListener(Lru/stalker/ns/SettingsWidgets$OnSlide;)V

    const/4 p2, 0x3

    .line 708
    invoke-direct {p0, p2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v6, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v6
.end method

.method private presetRow()Landroid/view/View;
    .locals 10

    .line 334
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 335
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v2, v1

    .line 336
    :goto_0
    sget-object v3, Lru/stalker/ns/GameSettings;->PRESET_NAMES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 337
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->defaults()Ljava/util/Map;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 338
    invoke-static {v2}, Lru/stalker/ns/GameSettings;->preset(I)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 339
    new-instance v4, Lru/stalker/ns/SettingsWidgets$PresetCard;

    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    sget-object v6, Lru/stalker/ns/GameSettings;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v2

    sget-object v7, Lru/stalker/ns/GameSettings;->PRESET_NOTES:[Ljava/lang/String;

    aget-object v7, v7, v2

    const/high16 v8, 0x3f400000    # 0.75f

    const/16 v9, 0x3c

    .line 340
    invoke-static {v3, v8, v9}, Lru/stalker/ns/GameSettings;->gpuLoad(Ljava/util/Map;FI)F

    move-result v3

    invoke-direct {v4, v5, v6, v7, v3}, Lru/stalker/ns/SettingsWidgets$PresetCard;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;F)V

    .line 342
    new-instance v3, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v2}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda2;-><init>(Lru/stalker/ns/SettingsPage;I)V

    invoke-virtual {v4, v3}, Lru/stalker/ns/SettingsWidgets$PresetCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 343
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_0

    const/high16 v5, 0x40c00000    # 6.0f

    .line 344
    invoke-direct {p0, v5}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 345
    :cond_0
    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->cards:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private px(F)I
    .locals 1

    .line 1093
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/ns/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private resIndex(I)I
    .locals 5

    .line 531
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->screenSize()[I

    move-result-object v0

    const/4 v1, 0x1

    if-eqz p1, :cond_3

    .line 532
    aget v0, v0, v1

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    move v2, v0

    .line 534
    :goto_0
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v4, v3

    sub-int/2addr v4, v1

    if-ge v0, v4, :cond_2

    aget v3, v3, v0

    sub-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget-object v4, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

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

    .line 532
    :cond_3
    :goto_1
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length p1, p1

    sub-int/2addr p1, v1

    return p1
.end method

.method private resTile()Landroid/view/View;
    .locals 8

    .line 492
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->screenSize()[I

    move-result-object v0

    .line 493
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 494
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v2}, Lru/stalker/ns/SettingsPage$Host;->resSteps()[I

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

    .line 495
    :cond_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 496
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    move v0, v4

    .line 497
    :goto_1
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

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

    .line 499
    :cond_2
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 500
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 502
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41680000    # 14.5f

    const v3, -0x131c38

    .line 503
    const-string v5, "\u0420\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043a\u0430\u0434\u0440\u0430"

    invoke-direct {p0, v5, v2, v3, v6}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 504
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    new-instance v2, Lru/stalker/ns/SettingsWidgets$CostView;

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/ns/SettingsWidgets$CostView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x3

    .line 506
    invoke-virtual {v2, v3, v7}, Lru/stalker/ns/SettingsWidgets$CostView;->set(IF)V

    .line 507
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 508
    invoke-direct {p0, v5}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v5

    iput v5, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 509
    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41600000    # 14.0f

    const v5, -0xd31a8

    .line 510
    const-string v7, ""

    invoke-direct {p0, v7, v2, v5, v6}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/ns/SettingsPage;->resValue:Landroid/widget/TextView;

    .line 511
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 512
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41380000    # 11.5f

    const v2, -0x65697c

    .line 513
    invoke-direct {p0, v7, v1, v2, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->resNote:Landroid/widget/TextView;

    const/4 v2, 0x2

    .line 514
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 515
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->resNote:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    new-instance v1, Lru/stalker/ns/SettingsWidgets$SliderView;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$SliderView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    .line 517
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v2, v2

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SliderView;->setSteps(I)V

    .line 518
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-virtual {v1, v2}, Lru/stalker/ns/SettingsWidgets$SliderView;->setListener(Lru/stalker/ns/SettingsWidgets$OnSlide;)V

    .line 526
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private resetAll()V
    .locals 8

    .line 934
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->busy()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 935
    :cond_0
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 936
    sget-object v1, Lru/stalker/ns/SettingsPage;->RESET_ALL_KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 938
    :cond_1
    const-string v1, "battle_notices"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 939
    const-string v1, "menu_trackpad"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 940
    const-string v1, "footstep_bob"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 941
    sget-object v1, Lru/stalker/ns/ControlsPanel;->RESET_KEYS:[Ljava/lang/String;

    array-length v2, v1

    move v4, v3

    :goto_1
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    invoke-interface {v0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 942
    :cond_2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move v0, v3

    .line 943
    :goto_2
    sget-object v1, Lru/stalker/ns/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_4

    .line 944
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, v0, v3}, Lru/stalker/ns/TouchControls;->layoutFile(Landroid/content/Context;IZ)Landroid/util/AtomicFile;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/AtomicFile;->delete()V

    .line 945
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, v0, v2}, Lru/stalker/ns/TouchControls;->layoutFile(Landroid/content/Context;IZ)Landroid/util/AtomicFile;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    move-result-object v1

    .line 946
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

    .line 949
    :cond_4
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->defaults()Ljava/util/Map;

    move-result-object v0

    .line 950
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 951
    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->save(Ljava/util/Map;)V

    .line 952
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v1, v1

    if-le v1, v2, :cond_5

    .line 953
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/ns/SettingsPage$Host;->renderHeight()I

    move-result v1

    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->resIndex(I)I

    move-result v1

    int-to-float v1, v1

    iget-object v4, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v4, v4

    sub-int/2addr v4, v2

    int-to-float v4, v4

    div-float/2addr v1, v4

    invoke-virtual {v0, v1}, Lru/stalker/ns/SettingsWidgets$SliderView;->setValue(F)V

    .line 954
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateRes()V

    .line 956
    :cond_5
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->fpsSeg:Lru/stalker/ns/SettingsWidgets$SegView;

    const/4 v1, 0x4

    if-eqz v0, :cond_6

    iget-object v4, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "fps_idx"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v0, v4, v3}, Lru/stalker/ns/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 957
    :cond_6
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/ns/SettingsPage$Bound;

    invoke-direct {p0, v4, v2}, Lru/stalker/ns/SettingsPage;->bindValue(Lru/stalker/ns/SettingsPage$Bound;Z)V

    goto :goto_3

    .line 958
    :cond_7
    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->updateDerived(Z)V

    :goto_4
    const/4 v0, 0x5

    if-gt v1, v0, :cond_8

    .line 961
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v0, v0, v1

    .line 962
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->buildTab(I)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->scroll(Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v4

    .line 963
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 964
    iget-object v5, p0, Lru/stalker/ns/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 965
    iget-object v6, p0, Lru/stalker/ns/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 966
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->bodyFrame:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 967
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    aput-object v4, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 969
    :cond_8
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->introSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nointro"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 970
    :cond_9
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->audioSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_a

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "audio_safe"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 971
    :cond_a
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->glSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gl_strict"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 972
    :cond_b
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->reportsSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/ns/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 973
    :cond_c
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->fotoSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/ns/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ns/GameFiles;->foto(Ljava/io/File;)Z

    move-result v1

    invoke-virtual {v0, v1, v3}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 974
    :cond_d
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateHeader()V

    .line 975
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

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

    .line 458
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 459
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    .line 460
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda4;-><init>(Lru/stalker/ns/SettingsPage;Ljava/io/File;Ljava/util/Map;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private schemeTile()Landroid/view/View;
    .locals 4

    .line 714
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->scheme(Landroid/content/Context;)I

    move-result v0

    .line 715
    sget-object v1, Lru/stalker/ns/TouchControls;->SCHEME_NAMES:[Ljava/lang/String;

    aget-object v1, v1, v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0445\u0435\u043c\u0430 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/ns/TouchControls;->SCHEME_NOTES:[Ljava/lang/String;

    aget-object v0, v2, v0

    new-instance v2, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/ns/SettingsPage;)V

    invoke-direct {p0, v1, v0, v2}, Lru/stalker/ns/SettingsPage;->actionTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private scroll(Landroid/view/View;)Landroid/widget/ScrollView;
    .locals 2

    .line 306
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 307
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v1, 0x1

    .line 308
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 309
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    const/4 v1, 0x2

    .line 310
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 311
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private showFaq()V
    .locals 6

    .line 900
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 901
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 902
    const-string v2, "\u041a\u041d\u041e\u041f\u041a\u0418 \u041d\u0410 \u042d\u041a\u0420\u0410\u041d\u0415\n\u0412 \u0438\u0433\u0440\u0435 \u2014 \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0438\u0435 \u00ab\u041c\u0415\u041d\u042e\u00bb \u0438\u043b\u0438 \u043a\u0440\u0443\u0433 \u0441 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u043e\u043c \u0432 \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b. \u0412 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435 \u2014 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u0421\u0445\u0435\u043c\u0430 \u0438 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430\u00bb. \u0420\u0430\u0437\u043c\u0435\u0440 \u0438 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u2014 \u0442\u0430\u043c \u0436\u0435, \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb.\n\n\u0421\u0412\u041e\u0418 \u041a\u041d\u041e\u041f\u041a\u0418 \u00ab\u041a\u041b\u0410\u0412\u0418\u0428\u0410 1\u20138\u00bb\n\u0421\u0432\u043e\u0435\u0439 \u043a\u043d\u043e\u043f\u043a\u0435 \u00ab\u041a\u043b\u0430\u0432\u0438\u0448\u0430 1\u20138\u00bb \u043a\u043b\u0430\u0432\u0438\u0448\u0430 \u0432\u044b\u0431\u0438\u0440\u0430\u0435\u0442\u0441\u044f \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435: \u0432\u044b\u0434\u0435\u043b\u0438\u0442\u0435 \u043a\u043d\u043e\u043f\u043a\u0443 \u2014 \u00ab\u041a\u041b\u0410\u0412\u0418\u0428\u0410\u00bb \u043d\u0430 \u043f\u0430\u043d\u0435\u043b\u0438.\n\n\u041e\u0414\u041d\u0410 \u0420\u0410\u0421\u041a\u041b\u0410\u0414\u041a\u0410 \u041d\u0410 \u0412\u0421\u0415 \u0418\u0413\u0420\u042b\n\u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u2014 \u0432 \u0444\u0430\u0439\u043b\u00bb. \u0412 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u0435 (\u0438\u043b\u0438 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438) \u2014 \u00ab\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0443 \u2014 \u0438\u0437 \u0444\u0430\u0439\u043b\u0430\u00bb.\n\n\u0421\u041d\u0418\u041c\u041e\u041a \u042d\u041a\u0420\u0410\u041d\u0410 \u0411\u0415\u0417 \u041a\u041d\u041e\u041f\u041e\u041a\n\u0412 \u0438\u0433\u0440\u0435: \u043c\u0435\u043d\u044e \u043f\u0430\u0443\u0437\u044b \u2192 \u043a\u0440\u0443\u0433 \u0441 \u0433\u0435\u0439\u043c\u043f\u0430\u0434\u043e\u043c \u2192 \u00ab\u0422\u043e\u043d\u043a\u0430\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u00bb \u2192 \u00ab\u0421\u043d\u0438\u043c\u043e\u043a \u0431\u0435\u0437 \u043a\u043d\u043e\u043f\u043e\u043a\u00bb. \u0420\u0435\u0436\u0438\u043c \u0441\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u043a\u043d\u043e\u043f\u043a\u0438, \u0448\u043a\u0430\u043b\u044b \u0438 \u043f\u0440\u0438\u0446\u0435\u043b. \u041a\u0430\u0441\u0430\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441.\n\n\u041c\u0415\u0428\u0410\u042e\u0422 \u041f\u041b\u0410\u0428\u041a\u0418 \u041f\u041e\u0412\u0415\u0420\u0425 \u0418\u0413\u0420\u042b\n\u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u0422\u0438\u0445\u0430\u044f \u0438\u0433\u0440\u0430\u00bb \u2014 \u0431\u0435\u0437 \u043f\u043b\u0430\u0448\u0435\u043a \u043b\u0435\u0433\u0435\u043d\u0434, \u00ab\u0416\u0438\u0432\u044b\u0445 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb \u0438 \u0447\u0443\u0436\u0438\u0445 \u00ab\u041f\u043e\u0434\u043c\u043e\u0433\u00bb. \u0422\u0430\u043c \u0436\u0435 \u00ab\u0420\u0430\u0437\u043c\u0435\u0440 \u043f\u043b\u0430\u0448\u0435\u043a\u00bb. \u0415\u0441\u043b\u0438 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u043e\u043a \u043f\u043e\u0434\u0430\u043b \u0441\u0438\u0433\u043d\u0430\u043b \u00ab\u041f\u043e\u0434\u043c\u043e\u0433\u0430\u00bb, \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0435\u0433\u043e \u043f\u043b\u0430\u0448\u043a\u0438, \u0447\u0442\u043e\u0431\u044b \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u044c \u0432 \u043e\u0442\u0440\u044f\u0434. \u041a\u0440\u0435\u0441\u0442 \u043e\u0442\u043c\u0435\u0447\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u043e \u0433\u0438\u0431\u0435\u043b\u0438 \u043e\u0442 \u043b\u0435\u0433\u0435\u043d\u0434\u044b.\n\n\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f \u0412 \u041e\u0411\u041b\u0410\u041a\u0415\n\u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u041f\u0440\u043e\u0447\u0435\u0435\u00bb, \u043f\u043e\u0434 \u043f\u0430\u043f\u043a\u043e\u0439 \u0438\u0433\u0440\u044b: \u0432\u0445\u043e\u0434 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u2014 \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043f\u0435\u0440\u0435\u0435\u0434\u0443\u0442 \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0442\u0435\u043b\u0435\u0444\u043e\u043d.\n\n\u041f\u0415\u0420\u0412\u042b\u0419 \u0417\u0410\u041f\u0423\u0421\u041a \u0414\u041e\u041b\u0413\u0418\u0419\n\u0414\u043e \u043f\u0430\u0440\u044b \u043c\u0438\u043d\u0443\u0442 \u043d\u0430 \u0447\u0451\u0440\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435 \u0438\u043b\u0438 \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443.\n\n\u0412\u041c\u0415\u0421\u0422\u0415 \u0421 \u0414\u0420\u0423\u0417\u042c\u042f\u041c\u0418\n\u00ab\u0421\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430\u00bb \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u0439 \u2014 \u0431\u043e\u0438 \u0441 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0438\u0433\u0440\u043e\u043a\u0430\u043c\u0438, \u0432 \u0431\u043e\u044e \u043a\u043d\u043e\u043f\u043a\u0430 \u00ab\u0413\u041e\u041b\u041e\u0421\u00bb: \u0434\u0435\u0440\u0436\u0438\u0442\u0435 \u0438 \u0433\u043e\u0432\u043e\u0440\u0438\u0442\u0435. \u0421\u044e\u0436\u0435\u0442 \u0432\u043c\u0435\u0441\u0442\u0435 (\u043e\u0442\u0440\u044f\u0434) \u2014 \u00ab\u0422\u0435\u043d\u044c\u00bb, \u00ab\u0417\u043e\u0432\u00bb \u0438 \u00ab\u041d\u0435\u0431\u043e\u00bb: \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u044b\u00bb \u2192 \u00ab\u041e\u0442\u0440\u044f\u0434\u00bb \u2192 \u00ab\u041f\u043e\u0437\u0432\u0430\u0442\u044c\u00bb \u0434\u0440\u0443\u0433\u0430 (\u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435\u0441\u044c \u0432 \u0434\u0440\u0443\u0437\u044c\u044f).\n\n\u041a\u041d\u041e\u041f\u041a\u0418 \u0412 \u0418\u0413\u0420\u0415\n\u0412 \u0441\u0435\u0442\u0435\u0432\u043e\u043c \u0431\u043e\u044e \u043e\u0440\u0443\u0436\u0438\u0435 \u0438 \u043f\u0440\u0438\u043f\u0430\u0441\u044b \u043c\u043e\u0436\u043d\u043e \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0447\u0435\u0440\u0435\u0437 \u00ab\u0417\u0410\u041a\u0423\u041f\u041a\u0410\u00bb. \u00ab\u041f\u0420\u0418\u0426\u0415\u041b+\u041e\u0413\u041e\u041d\u042c\u00bb \u0438 \u00ab\u041f\u041d\u0412\u00bb \u0434\u043e\u0431\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u0447\u0435\u0440\u0435\u0437 \u00ab\u041a\u043d\u043e\u043f\u043a\u0438\u2026\u00bb \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435. \u0412 \u0440\u044e\u043a\u0437\u0430\u043a\u0435 \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442, \u0447\u0442\u043e\u0431\u044b \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0434\u0435\u0439\u0441\u0442\u0432\u0438\u044f \u0441 \u043d\u0438\u043c. \u0421\u0447\u0451\u0442\u0447\u0438\u043a \u043a\u0430\u0434\u0440\u043e\u0432 \u2014 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435\u00bb.\n\n\u00ab\u0416\u0418\u0412\u042b\u0415 \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u042b\u00bb\n\u0414\u0432\u043e\u0439\u043d\u0438\u043a\u0438 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u043f\u0440\u0438\u0445\u043e\u0434\u044f\u0442, \u043a\u043e\u0433\u0434\u0430 \u0432\u044b \u0441\u0430\u043c\u0438 5 \u0440\u0430\u0437 \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u0435 \u0441\u0432\u043e\u0435\u0433\u043e \u0434\u0432\u043e\u0439\u043d\u0438\u043a\u0430 \u0432 \u0440\u0435\u0439\u0434.\n\n\u0420\u0415\u0419\u0422\u0418\u041d\u0413 \u0418 \u041c\u041e\u0414\u042b\n\u0412 \u00ab\u0414\u043e\u0441\u044c\u0435\u00bb \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u043f\u043e\u043c\u0435\u0442\u043a\u0438 \u00ab\u0421 \u041c\u041e\u0414\u0410\u041c\u0418\u00bb \u0438\u043b\u0438 \u00ab\u0412\u041d\u0415 \u0420\u0415\u0419\u0422\u0418\u041d\u0413\u0410\u00bb \u2014 \u0442\u0430\u043c \u043f\u0440\u0430\u0432\u0438\u043b\u0430.\n\n60 \u041a\u0410\u0414\u0420\u041e\u0412 \u041d\u0410 \u042d\u041a\u0420\u0410\u041d\u0415 120 \u0413\u0426\n\u00ab\u0410\u0432\u0442\u043e\u00bb \u0441\u0442\u0430\u0432\u0438\u0442 \u0442\u0443 \u0447\u0430\u0441\u0442\u043e\u0442\u0443, \u043a\u043e\u0442\u043e\u0440\u0443\u044e \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0434\u0435\u0440\u0436\u0438\u0442 \u0440\u043e\u0432\u043d\u043e, \u0431\u0435\u0437 \u0440\u044b\u0432\u043a\u043e\u0432. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0443\u0441\u043f\u0435\u0432\u0430\u0435\u0442 120 \u043a\u0430\u0434\u0440\u043e\u0432, \u0431\u0443\u0434\u0435\u0442 60. \u041d\u0443\u0436\u043d\u043e \u0431\u043e\u043b\u044c\u0448\u0435 \u2014 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0430\u00bb \u2192 \u00ab\u0427\u0430\u0441\u0442\u043e\u0442\u0430 \u043a\u0430\u0434\u0440\u043e\u0432\u00bb \u2192 \u00ab\u042d\u043a\u0440\u0430\u043d\u00bb, \u043d\u043e \u043a\u0430\u0434\u0440\u044b \u0441\u0442\u0430\u043d\u0443\u0442 \u043d\u0435\u0440\u043e\u0432\u043d\u044b\u043c\u0438, \u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u2014 \u0433\u043e\u0440\u044f\u0447\u0435\u0435.\n\n\u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u042f\n\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u0441\u0430\u043c \u043f\u0440\u0435\u0434\u043b\u0430\u0433\u0430\u0435\u0442 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u044c\u0441\u044f. \u0417\u0430\u043f\u0430\u0441\u043d\u0430\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u2014 \u0432 \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u043c \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c-\u043a\u0430\u043d\u0430\u043b\u0435 t.me/stalker_mobile_official. \u0417\u0430 \u043f\u043e\u043c\u043e\u0449\u044c \u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u0438 \u0441\u0441\u044b\u043b\u043a\u0438 \u043d\u0430 \u0444\u0430\u0439\u043b\u044b \u043f\u043b\u0430\u0442\u0438\u0442\u044c \u043d\u0435 \u043d\u0443\u0436\u043d\u043e. \u0415\u0441\u043b\u0438 \u043d\u0443\u0436\u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0447\u0430\u0442 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438 \u043d\u0430 \u0441\u0430\u0439\u0442\u0435 stalker-mobile.ru. \u0412 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u043d\u043e \u043f\u0440\u0438\u043a\u0440\u0435\u043f\u0438\u0442\u044c \u0441\u043d\u0438\u043c\u043e\u043a \u044d\u043a\u0440\u0430\u043d\u0430.\n\n\u041a\u0410\u041a \u0423\u0421\u0422\u0420\u041e\u0415\u041d\u0410 \u00ab\u0421\u041e\u041b\u042f\u041d\u041a\u0410\u00bb\n\u041f\u0435\u0440\u0435\u0433\u0440\u0443\u0437 \u0438 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u0433\u0435\u0440\u043e\u044f \u0432\u043b\u0438\u044f\u044e\u0442 \u043d\u0430 \u0431\u0435\u0433. \u0421\u043b\u0435\u0434\u0438\u0442\u0435 \u0437\u0430 \u0432\u0435\u0441\u043e\u043c, \u0433\u043e\u043b\u043e\u0434\u043e\u043c \u0438 \u0436\u0430\u0436\u0434\u043e\u0439. \u041f\u0435\u0440\u0435\u0445\u043e\u0434 \u043c\u0435\u0436\u0434\u0443 \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u043c\u0438 \u043b\u043e\u043a\u0430\u0446\u0438\u044f\u043c\u0438 \u0437\u0430\u043d\u0438\u043c\u0430\u0435\u0442 \u0438\u0433\u0440\u043e\u0432\u043e\u0435 \u0432\u0440\u0435\u043c\u044f. \u041f\u0435\u0440\u0435\u0434 \u0434\u043e\u0440\u043e\u0433\u043e\u0439 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043a\u0440\u043e\u0432\u043e\u0442\u0435\u0447\u0435\u043d\u0438\u0435, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0440\u0430\u0434\u0438\u043e\u0430\u043a\u0442\u0438\u0432\u043d\u044b\u0435 \u0430\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u044b \u0432 \u043a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440 \u0438 \u043f\u0435\u0440\u0435\u0436\u0434\u0438\u0442\u0435 \u0432\u044b\u0431\u0440\u043e\u0441 \u0432 \u0443\u043a\u0440\u044b\u0442\u0438\u0438.\n\n\u0422\u043e\u0440\u0433\u043e\u0432\u0446\u044b \u043c\u043e\u0433\u0443\u0442 \u043f\u0440\u0435\u0434\u043b\u0430\u0433\u0430\u0442\u044c \u043e\u0431\u043c\u0435\u043d \u0432\u043c\u0435\u0441\u0442\u043e \u043f\u043e\u043a\u0443\u043f\u043a\u0438 \u0437\u0430 \u0434\u0435\u043d\u044c\u0433\u0438. \u0410\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u044b \u0441\u043e \u0432\u0440\u0435\u043c\u0435\u043d\u0435\u043c \u0442\u0435\u0440\u044f\u044e\u0442 \u0441\u0432\u043e\u0439\u0441\u0442\u0432\u0430. \u0421\u044e\u0436\u0435\u0442\u043d\u044b\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u044b \u043d\u0435\u043b\u044c\u0437\u044f \u0432\u044b\u0431\u0440\u043e\u0441\u0438\u0442\u044c.\n\n\u041d\u043e\u0432\u044b\u0435 \u043a\u043d\u043e\u043f\u043a\u0438 \u043e\u0440\u0443\u0436\u0438\u044f, \u0434\u0435\u0442\u0435\u043a\u0442\u043e\u0440\u0430 \u0438 \u043e\u0431\u0432\u0435\u0441\u043e\u0432 \u0432\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435. \u0427\u0442\u043e\u0431\u044b \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0432\u0435\u0449\u0438, \u0443\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0435\u0451 \u043f\u0430\u043b\u044c\u0446\u0435\u043c. \u0414\u043b\u044f \u0431\u044b\u0441\u0442\u0440\u043e\u0433\u043e \u0441\u043b\u043e\u0442\u0430 \u043f\u0435\u0440\u0435\u043b\u043e\u0436\u0438\u0442\u0435 \u0440\u0430\u0441\u0445\u043e\u0434\u043d\u0438\u043a \u043d\u0430 \u043f\u043e\u044f\u0441, \u0443\u0434\u0435\u0440\u0436\u0438\u0442\u0435 \u0435\u0433\u043e \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 F1\u2013F4. \u041a\u043d\u043e\u043f\u043a\u0443 \u0442\u043e\u0439 \u0436\u0435 \u043a\u043b\u0430\u0432\u0438\u0448\u0438 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0432 \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0435. \u041c\u0438\u043d\u0438-\u043a\u0430\u0440\u0442\u0443 \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u0434\u043d\u044f\u0442\u044c \u0432 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u0421\u043e\u043b\u044f\u043d\u043a\u0430\u00bb \u2192 \u00ab\u041c\u0438\u043d\u0438-\u043a\u0430\u0440\u0442\u0430 \u0432\u0432\u0435\u0440\u0445\u0443\u00bb.\n\n\u0421\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0433\u043e \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u044f \u0443 \u044d\u0442\u043e\u0439 \u0441\u0431\u043e\u0440\u043a\u0438 \u043d\u0435\u0442: \u0432 \u0435\u0451 \u043a\u0430\u0440\u0442\u0430\u0445 \u0441\u0432\u0435\u0442 \u043d\u0435 \u0437\u0430\u043f\u0435\u0447\u0451\u043d. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u0433\u0440\u0435\u0435\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0438\u043b\u0438 \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043a\u0430\u0434\u0440\u043e\u0432 \u2014 \u00ab\u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438\u00bb \u2192 \u00ab\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435\u00bb \u2192 \u00ab\u041e\u0431\u044a\u0435\u043a\u0442\u044b (DX9)\u00bb (\u0441\u043e\u043b\u043d\u0446\u0435 \u0431\u0435\u0437 \u0442\u0435\u043d\u0435\u0439, \u0431\u044b\u0441\u0442\u0440\u0435\u0435 \u0432\u0441\u0435\u0445) \u0438 \u043d\u0430\u0431\u043e\u0440 \u00ab\u041c\u0438\u043d\u0438\u043c\u0443\u043c\u00bb \u0432 \u0433\u0440\u0430\u0444\u0438\u043a\u0435."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41580000    # 13.5f

    .line 903
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0x191e2d

    .line 904
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x0

    const v3, 0x3f8f5c29    # 1.12f

    .line 905
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 906
    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 907
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 908
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v2, "\u0427\u0430\u0441\u0442\u044b\u0435 \u0432\u043e\u043f\u0440\u043e\u0441\u044b"

    .line 909
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 910
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v2, 0x0

    .line 911
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 912
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showRes(I)V
    .locals 4

    .line 544
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0, p1}, Lru/stalker/ns/SettingsPage$Host;->renderSize(I)[I

    move-result-object v0

    .line 545
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->resValue:Landroid/widget/TextView;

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

    .line 546
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resNote:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const-string p1, "\u0420\u043e\u0434\u043d\u043e\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u044d\u043a\u0440\u0430\u043d\u0430 \u2014 \u0441\u0430\u043c\u0430\u044f \u0447\u0451\u0442\u043a\u0430\u044f \u0438 \u0441\u0430\u043c\u0430\u044f \u0442\u044f\u0436\u0451\u043b\u0430\u044f \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430"

    goto :goto_0

    :cond_0
    const/16 v1, 0x21c

    if-gt p1, v1, :cond_1

    .line 547
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "p \u2014 \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043d\u043e \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u043c\u044f\u0433\u0447\u0435"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 548
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "p \u2014 \u043c\u0435\u043d\u044c\u0448\u0435 \u043f\u0438\u043a\u0441\u0435\u043b\u0435\u0439, \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 546
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showTab(IZ)V
    .locals 5

    .line 249
    iget v0, p0, Lru/stalker/ns/SettingsPage;->tab:I

    if-ne p1, v0, :cond_0

    return-void

    .line 251
    :cond_0
    iput p1, p0, Lru/stalker/ns/SettingsPage;->tab:I

    .line 252
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "settings_tab"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x0

    move v2, v1

    .line 253
    :goto_0
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->tabs:[Lru/stalker/ns/SettingsWidgets$TabView;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    aget-object v3, v3, v2

    if-ne v2, p1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    invoke-virtual {v3, v4}, Lru/stalker/ns/SettingsWidgets$TabView;->setSel(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-ltz v0, :cond_3

    .line 254
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    aget-object v0, v2, v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 255
    :cond_3
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->bodies:[Landroid/view/View;

    aget-object p1, v0, p1

    .line 256
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_4

    const/4 p2, 0x0

    .line 258
    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 259
    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 260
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

    .line 262
    :cond_4
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateHeader()V

    return-void
.end method

.method private switchTile(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/SettingsWidgets$SwitchView;)Landroid/view/View;
    .locals 7

    .line 831
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 832
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 833
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 834
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 835
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 836
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41680000    # 14.5f

    const v6, -0x131c38

    .line 837
    invoke-direct {p0, p1, v5, v6, v4}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v5, -0x65697c

    .line 838
    invoke-direct {p0, p2, p1, v5, v2}, Lru/stalker/ns/SettingsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 839
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 840
    invoke-direct {p0, p2}, Lru/stalker/ns/SettingsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 841
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {p1, v2, v5, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 842
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 843
    invoke-direct {p0, p2}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 844
    invoke-virtual {v1, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 845
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 846
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 847
    new-instance p1, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda47;

    invoke-direct {p1, p3}, Lru/stalker/ns/SettingsPage$$ExternalSyntheticLambda47;-><init>(Lru/stalker/ns/SettingsWidgets$SwitchView;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 1077
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1078
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1079
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1080
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1081
    sget-object p1, Lru/stalker/ns/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/ns/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1082
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private tile()Landroid/widget/LinearLayout;
    .locals 5

    .line 1069
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1070
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1071
    new-instance v1, Lru/stalker/ns/SettingsWidgets$TileBg;

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/ns/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1072
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/ns/SettingsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private updateDerived(Z)V
    .locals 9

    .line 465
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-static {v0}, Lru/stalker/ns/GameSettings;->matchPreset(Ljava/util/Map;)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 466
    :goto_0
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->cards:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->cards:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/ns/SettingsWidgets$PresetCard;

    if-ne v2, v0, :cond_0

    goto :goto_1

    :cond_0
    move v4, v1

    :goto_1
    invoke-virtual {v3, v4, p1}, Lru/stalker/ns/SettingsWidgets$PresetCard;->setSel(ZZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-ltz v0, :cond_2

    move v2, v0

    goto :goto_2

    .line 467
    :cond_2
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-static {v2}, Lru/stalker/ns/GameSettings;->nearestPreset(Ljava/util/Map;)I

    move-result v2

    .line 468
    :goto_2
    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/ns/SettingsPage$Bound;

    .line 469
    iget-object v6, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    iget-object v7, v5, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    iget-object v7, v7, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-gez v0, :cond_3

    .line 470
    iget-object v7, v5, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    iget-object v7, v7, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-static {v2, v7, v6}, Lru/stalker/ns/GameSettings;->differsFromPreset(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v7, v4

    goto :goto_4

    :cond_3
    move v7, v1

    .line 471
    :goto_4
    iget-object v8, v5, Lru/stalker/ns/SettingsPage$Bound;->dot:Landroid/view/View;

    if-eqz v7, :cond_4

    move v7, v1

    goto :goto_5

    :cond_4
    const/16 v7, 0x8

    :goto_5
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    .line 472
    iget-object v7, v5, Lru/stalker/ns/SettingsPage$Bound;->cost:Lru/stalker/ns/SettingsWidgets$CostView;

    iget-object v8, v5, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    iget v8, v8, Lru/stalker/ns/GameSettings$Opt;->cost:I

    iget-object v5, v5, Lru/stalker/ns/SettingsPage$Bound;->o:Lru/stalker/ns/GameSettings$Opt;

    invoke-virtual {v5, v6}, Lru/stalker/ns/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result v5

    invoke-virtual {v7, v8, v5}, Lru/stalker/ns/SettingsWidgets$CostView;->set(IF)V

    goto :goto_3

    .line 474
    :cond_5
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->pixelsFactor()F

    move-result v1

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->fpsCap()I

    move-result v2

    invoke-static {v0, v1, v2}, Lru/stalker/ns/GameSettings;->gpuLoad(Ljava/util/Map;FI)F

    move-result v0

    .line 475
    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->meter:Lru/stalker/ns/SettingsWidgets$LoadMeter;

    invoke-static {v0}, Lru/stalker/ns/GameSettings;->loadName(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2, p1}, Lru/stalker/ns/SettingsWidgets$LoadMeter;->set(FLjava/lang/String;Z)V

    return-void
.end method

.method private updateHeader()V
    .locals 7

    .line 266
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->title:Landroid/widget/TextView;

    sget-object v1, Lru/stalker/ns/SettingsPage;->TABS:[Ljava/lang/String;

    iget v2, p0, Lru/stalker/ns/SettingsPage;->tab:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget v0, p0, Lru/stalker/ns/SettingsPage;->tab:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-gt v0, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v1

    .line 268
    :goto_0
    iget-object v4, p0, Lru/stalker/ns/SettingsPage;->meter:Lru/stalker/ns/SettingsWidgets$LoadMeter;

    const/4 v5, 0x2

    const/16 v6, 0x8

    if-gt v0, v5, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v6

    :goto_1
    invoke-virtual {v4, v0}, Lru/stalker/ns/SettingsWidgets$LoadMeter;->setVisibility(I)V

    .line 269
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->badge:Landroid/widget/TextView;

    if-eqz v3, :cond_2

    iget v4, p0, Lru/stalker/ns/SettingsPage;->tab:I

    if-eq v4, v2, :cond_2

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    invoke-static {v2}, Lru/stalker/ns/GameSettings;->matchPreset(Ljava/util/Map;)I

    move-result v2

    if-gez v2, :cond_2

    goto :goto_2

    :cond_2
    move v1, v6

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 270
    sget-object v0, Lru/stalker/ns/SettingsPage;->SUBTITLES:[Ljava/lang/String;

    iget v1, p0, Lru/stalker/ns/SettingsPage;->tab:I

    aget-object v0, v0, v1

    .line 271
    const-string v1, "\u0418\u0433\u0440\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u0432 \u0444\u043e\u043d\u0435 \u2014 \u043f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u0435\u0451 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    if-eqz v3, :cond_3

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v2}, Lru/stalker/ns/SettingsPage$Host;->gameRunning()Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v0, v1

    .line 272
    :cond_3
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 273
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->subtitle:Landroid/widget/TextView;

    const/16 v2, -0x6596

    if-eqz v3, :cond_4

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v3}, Lru/stalker/ns/SettingsPage$Host;->gameRunning()Z

    move-result v3

    if-eqz v3, :cond_4

    move v3, v2

    goto :goto_3

    :cond_4
    const v3, -0x65697c

    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 274
    iget v0, p0, Lru/stalker/ns/SettingsPage;->tab:I

    const/4 v3, 0x6

    if-ne v0, v3, :cond_5

    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->gameRunning()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 275
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_5
    return-void
.end method

.method private updateRes()V
    .locals 3

    .line 539
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v2, v1

    if-nez v2, :cond_0

    goto :goto_0

    .line 540
    :cond_0
    invoke-virtual {v0}, Lru/stalker/ns/SettingsWidgets$SliderView;->value()F

    move-result v0

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    int-to-float v2, v2

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    aget v0, v1, v0

    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->showRes(I)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$actionTile$26$ru-stalker-ns-SettingsPage(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 735
    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {p2}, Lru/stalker/ns/SettingsPage$Host;->busy()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method synthetic lambda$askResetAll$38$ru-stalker-ns-SettingsPage(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 928
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->resetAll()V

    return-void
.end method

.method synthetic lambda$buildControls$10$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 601
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "menu_trackpad"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$11$ru-stalker-ns-SettingsPage(I)V
    .locals 2

    .line 610
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "battle_notices"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$12$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 618
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "footstep_bob"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$13$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 629
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "joy_static"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$14$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 633
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "third_person"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$15$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 637
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "hold_refire"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$16$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 641
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lean_toggle"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$17$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 645
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "aim_hold"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$18$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 649
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "squad_hud"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$19$ru-stalker-ns-SettingsPage(Z)V
    .locals 1

    .line 655
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/ns/LiveSync;->setGlobal(Landroid/content/Context;Z)V

    return-void
.end method

.method synthetic lambda$buildControls$20$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 660
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "help_call"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildControls$21$ru-stalker-ns-SettingsPage(Z)V
    .locals 1

    .line 666
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/ns/SocialApi;->setPlaques(Landroid/content/Context;Z)V

    return-void
.end method

.method synthetic lambda$buildControls$22$ru-stalker-ns-SettingsPage(Z)V
    .locals 1

    .line 672
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/ns/SocialApi;->setQuiet(Landroid/content/Context;Z)V

    return-void
.end method

.method synthetic lambda$buildControls$23$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 678
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "touch_windows_on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$27$ru-stalker-ns-SettingsPage(Landroid/view/View;)V
    .locals 0

    .line 753
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {p1}, Lru/stalker/ns/SettingsPage$Host;->askDir()V

    return-void
.end method

.method synthetic lambda$buildOther$28$ru-stalker-ns-SettingsPage(Landroid/view/View;)V
    .locals 0

    .line 758
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {p1}, Lru/stalker/ns/SettingsPage$Host;->openDownload()V

    return-void
.end method

.method synthetic lambda$buildOther$29$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 775
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "nointro"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$30$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 779
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vibro"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$31$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 783
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pause_shop"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$32$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 786
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "audio_safe"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$33$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 792
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "keep_gfx"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$34$ru-stalker-ns-SettingsPage(Z)V
    .locals 2

    .line 796
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gl_strict"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildOther$36$ru-stalker-ns-SettingsPage(IZ)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 807
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->fotoSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    return-void

    .line 810
    :cond_0
    sput-boolean p2, Lru/stalker/ns/GameFiles;->fotoChosen:Z

    .line 811
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "foto_mode"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p2, :cond_1

    .line 814
    :try_start_0
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {p2}, Lru/stalker/ns/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/ns/GameFiles;->seedFotoSettings(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 817
    :catch_0
    :cond_1
    invoke-virtual {p0}, Lru/stalker/ns/SettingsPage;->reload()V

    return-void
.end method

.method synthetic lambda$fpsTile$9$ru-stalker-ns-SettingsPage(I)V
    .locals 2

    .line 584
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fps_idx"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x1

    .line 585
    invoke-direct {p0, p1}, Lru/stalker/ns/SettingsPage;->updateDerived(Z)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-ns-SettingsPage(ILandroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x1

    .line 153
    invoke-direct {p0, p1, p2}, Lru/stalker/ns/SettingsPage;->showTab(IZ)V

    return-void
.end method

.method synthetic lambda$optTile$3$ru-stalker-ns-SettingsPage(Lru/stalker/ns/GameSettings$Opt;Z)V
    .locals 1

    .line 406
    iget-object v0, p1, Lru/stalker/ns/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object p2, v0, p2

    .line 407
    iget-object p1, p1, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lru/stalker/ns/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$optTile$5$ru-stalker-ns-SettingsPage(Lru/stalker/ns/GameSettings$Opt;I)V
    .locals 1

    .line 425
    iget-object v0, p1, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/ns/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object p1, p1, p2

    invoke-direct {p0, v0, p1}, Lru/stalker/ns/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$optTile$6$ru-stalker-ns-SettingsPage(Lru/stalker/ns/GameSettings$Opt;Lru/stalker/ns/SettingsPage$Bound;FZ)V
    .locals 1

    .line 430
    invoke-virtual {p1, p3}, Lru/stalker/ns/GameSettings$Opt;->fromLevel(F)Ljava/lang/String;

    move-result-object p3

    .line 431
    iget-object p2, p2, Lru/stalker/ns/SettingsPage$Bound;->value:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Lru/stalker/ns/GameSettings$Opt;->display(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_0

    .line 432
    iget-object p1, p1, Lru/stalker/ns/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-direct {p0, p1, p3}, Lru/stalker/ns/SettingsPage;->change(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$p2pSwitch$40$ru-stalker-ns-SettingsPage(Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 1058
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1, p5}, Lru/stalker/hub/P2p;->set(Landroid/content/Context;Ljava/lang/String;Z)V

    if-eqz p2, :cond_1

    if-eqz p5, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p4

    .line 1059
    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1060
    :cond_1
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->p2pUi:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1061
    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->p2pUi:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->p2pTick:Ljava/lang/Runnable;

    const-wide/16 p3, 0x12c

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$p2pTile$39$ru-stalker-ns-SettingsPage(Lru/stalker/ns/SettingsWidgets$SegView;I)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 1028
    invoke-virtual {p1, p2, v0}, Lru/stalker/ns/SettingsWidgets$SegView;->setSelected(IZ)V

    iget-object p1, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {p1, p2}, Lru/stalker/hub/P2p;->setUpIndex(Landroid/content/Context;I)V

    return-void
.end method

.method synthetic lambda$prefSlider$24$ru-stalker-ns-SettingsPage(IILandroid/widget/TextView;Ljava/lang/String;FZ)V
    .locals 1

    .line 0
    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float/2addr p5, p1

    add-float/2addr v0, p5

    .line 704
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 705
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "%"

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p6, :cond_0

    .line 706
    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2, p4, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method synthetic lambda$presetRow$2$ru-stalker-ns-SettingsPage(ILandroid/view/View;)V
    .locals 0

    .line 342
    invoke-direct {p0, p1}, Lru/stalker/ns/SettingsPage;->applyPreset(I)V

    return-void
.end method

.method synthetic lambda$resTile$8$ru-stalker-ns-SettingsPage(FZ)V
    .locals 2

    .line 519
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v0, v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 520
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    aget v0, v0, p1

    invoke-direct {p0, v0}, Lru/stalker/ns/SettingsPage;->showRes(I)V

    if-eqz p2, :cond_0

    .line 522
    iget-object p2, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    aget p1, v0, p1

    const-string v0, "render_height"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 523
    invoke-direct {p0, v1}, Lru/stalker/ns/SettingsPage;->updateDerived(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$save$7$ru-stalker-ns-SettingsPage(Ljava/io/File;Ljava/util/Map;)V
    .locals 1

    .line 460
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lru/stalker/ns/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$schemeTile$25$ru-stalker-ns-SettingsPage()V
    .locals 1

    .line 716
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->busy()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v0}, Lru/stalker/ns/SettingsPage$Host;->openControls()V

    :cond_0
    return-void
.end method

.method reload()V
    .locals 6

    .line 230
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/ns/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/ns/GameSettings;->load(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/ns/SettingsPage;->values:Ljava/util/Map;

    .line 231
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->resSlider:Lru/stalker/ns/SettingsWidgets$SliderView;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 232
    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v2, v2

    if-le v2, v1, :cond_0

    iget-object v2, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v2}, Lru/stalker/ns/SettingsPage$Host;->renderHeight()I

    move-result v2

    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->resIndex(I)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->resHeights:[I

    array-length v3, v3

    sub-int/2addr v3, v1

    int-to-float v3, v3

    div-float/2addr v2, v3

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {v0, v2}, Lru/stalker/ns/SettingsWidgets$SliderView;->setValue(F)V

    .line 233
    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateRes()V

    .line 235
    :cond_1
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->fpsSeg:Lru/stalker/ns/SettingsWidgets$SegView;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "fps_idx"

    const/4 v5, 0x4

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v0, v3, v2}, Lru/stalker/ns/SettingsWidgets$SegView;->setSelected(IZ)V

    .line 236
    :cond_2
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->introSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_3

    iget-object v3, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nointro"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 237
    :cond_3
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->audioSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "audio_safe"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 238
    :cond_4
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->glSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_5

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gl_strict"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 239
    :cond_5
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->reportsSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/ns/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 240
    :cond_6
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->fotoSw:Lru/stalker/ns/SettingsWidgets$SwitchView;

    if-eqz v0, :cond_7

    iget-object v1, p0, Lru/stalker/ns/SettingsPage;->host:Lru/stalker/ns/SettingsPage$Host;

    invoke-interface {v1}, Lru/stalker/ns/SettingsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/ns/GameFiles;->foto(Ljava/io/File;)Z

    move-result v1

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 241
    :cond_7
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->bound:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/ns/SettingsPage$Bound;

    invoke-direct {p0, v1, v2}, Lru/stalker/ns/SettingsPage;->bindValue(Lru/stalker/ns/SettingsPage$Bound;Z)V

    goto :goto_1

    .line 242
    :cond_8
    invoke-direct {p0, v2}, Lru/stalker/ns/SettingsPage;->updateDerived(Z)V

    .line 243
    iget v0, p0, Lru/stalker/ns/SettingsPage;->tab:I

    if-ltz v0, :cond_9

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage;->updateHeader()V

    :cond_9
    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 226
    iget-object v0, p0, Lru/stalker/ns/SettingsPage;->root:Landroid/view/View;

    return-object v0
.end method
