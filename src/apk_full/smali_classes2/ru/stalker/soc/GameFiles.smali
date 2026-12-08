.class final Lru/stalker/soc/GameFiles;
.super Ljava/lang/Object;
.source "GameFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/GameFiles$Progress;
    }
.end annotation


# static fields
.field static final FOTO_DIR:Ljava/lang/String; = "foto"

.field private static final FOTO_SKIP:[Ljava/lang/String;

.field static final FPS_DEFAULT:I = 0x4

.field static final FPS_LIMITS:[I

.field static final FPS_NAMES:[Ljava/lang/String;

.field static final FSGAME:Ljava/lang/String; = "fsgame_native.ltx"

.field static final FSGAME_FOTO:Ljava/lang/String; = "fsgame_foto.ltx"

.field private static final GFX:[[[Ljava/lang/String;

.field static final GFX_DEFAULT:I = 0x2

.field static final GFX_NAMES:[Ljava/lang/String;

.field static final LOOK_SMOOTH_DEFAULT:I = 0x32

.field static final MODS_KEEP:Ljava/lang/String; = ".mods_keep"

.field static final MP_FREE_SKINS:I = 0xc

.field static final MP_LIMITED:[[Ljava/lang/String;

.field static final MP_MAPS:[[Ljava/lang/String;

.field static final MP_TYPES:[[Ljava/lang/String;

.field static final OWN_DIR:Ljava/lang/String; = "openxray"

.field static final OWN_DIR_FOTO:Ljava/lang/String; = "openxray_foto"

.field static final PREF_FOTO:Ljava/lang/String; = "foto_mode"

.field static final PREF_FPS:Ljava/lang/String; = "fps_idx"

.field static final PREF_GFX:Ljava/lang/String; = "gfx_idx"

.field static final PREF_GFX_APPLIED:Ljava/lang/String; = "gfx_applied"

.field static final PREF_KEEP_GFX:Ljava/lang/String; = "keep_gfx"

.field static final PREF_LOOK_SMOOTH:Ljava/lang/String; = "look_smooth"

.field static final SHARED_MANIFEST:Ljava/lang/String; = ".overlay_manifest.txt"

.field static final SP_ARENAS_RE:Ljava/lang/String; = "l02_garbage|l03_agroprom|l05_bar"

.field static final TRACED_TITLE:Ljava/lang/String; = "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

.field static volatile fotoChosen:Z


# direct methods
.method static constructor <clinit>()V
    .locals 55

    .line 48
    const-string v0, "scripts/ui_main_menu.script"

    const-string v1, "scripts/ui_load_dialog.script"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->FOTO_SKIP:[Ljava/lang/String;

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/16 v2, 0x1e

    const/16 v3, 0x2d

    const/16 v4, 0x3c

    .line 146
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->FPS_LIMITS:[I

    .line 147
    const-string v0, "\u042d\u043a\u0440\u0430\u043d"

    const-string v1, "\u0410\u0432\u0442\u043e"

    const-string v2, "30"

    const-string v3, "45"

    const-string v4, "60"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->FPS_NAMES:[Ljava/lang/String;

    .line 157
    const-string v0, "\u0411\u0430\u043b\u0430\u043d\u0441"

    const-string v1, "\u0412\u044b\u0441\u043e\u043a\u043e"

    const-string v2, "\u042d\u043a\u043e\u043d\u043e\u043c\u043d\u043e"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->GFX_NAMES:[Ljava/lang/String;

    .line 161
    const-string v0, "r2_ssao"

    const-string v1, "st_opt_off"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "r2_sun_shafts"

    move-object v4, v3

    filled-new-array {v4, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "r2_dof_enable"

    const-string v6, "off"

    move-object v7, v4

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v4

    const-string v8, "r2_volumetric_lights"

    move-object v9, v5

    filled-new-array {v8, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v10, "r3_volumetric_smoke"

    filled-new-array {v10, v6}, [Ljava/lang/String;

    move-result-object v11

    const-string v12, "r3_dynamic_wet_surfaces"

    move-object v13, v7

    filled-new-array {v12, v6}, [Ljava/lang/String;

    move-result-object v7

    const-string v14, "r3_water_refl"

    move-object v15, v8

    filled-new-array {v14, v1}, [Ljava/lang/String;

    move-result-object v8

    move-object/from16 v17, v0

    const-string v0, "r2_steep_parallax"

    move-object/from16 v16, v9

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v9

    move-object/from16 v18, v0

    const-string v0, "r2_ls_bloom_fast"

    move-object/from16 v19, v1

    const-string v1, "on"

    move-object/from16 v20, v10

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    move-object/from16 v21, v0

    const-string v0, "r2_soft_water"

    move-object/from16 v22, v11

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v11

    move-object/from16 v23, v0

    const-string v0, "r2_soft_particles"

    move-object/from16 v24, v12

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v12

    move-object/from16 v25, v2

    const-string v2, "1024"

    move-object/from16 v26, v0

    const-string v0, "r2_smap_size"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v27, v0

    const-string v0, "r2_sun_quality"

    move-object/from16 v28, v1

    const-string v1, "st_opt_low"

    move-object/from16 v29, v14

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    move-object/from16 v30, v2

    const-string v2, "2"

    move-object/from16 v31, v0

    const-string v0, "r__tf_aniso"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v32, v2

    const-string v2, "0.8"

    move-object/from16 v33, v0

    const-string v0, "r__detail_density"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v34, v0

    move-object/from16 v35, v6

    move-object v0, v13

    move-object/from16 v36, v15

    move-object/from16 v37, v20

    move-object/from16 v6, v22

    move-object/from16 v38, v24

    move-object/from16 v39, v29

    move-object/from16 v13, v30

    move-object/from16 v15, v32

    move-object/from16 v20, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v2

    move-object/from16 v2, v25

    filled-new-array/range {v2 .. v16}, [[Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v17

    move-object/from16 v4, v19

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v40

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v41

    move-object/from16 v4, v35

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v42

    move-object/from16 v15, v36

    filled-new-array {v15, v4}, [Ljava/lang/String;

    move-result-object v43

    move-object/from16 v5, v37

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v44

    move-object/from16 v6, v38

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v45

    move-object/from16 v8, v20

    move-object/from16 v7, v39

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v46

    move-object/from16 v9, v18

    filled-new-array {v9, v4}, [Ljava/lang/String;

    move-result-object v47

    move-object/from16 v10, v21

    move-object/from16 v11, v28

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v48

    move-object/from16 v12, v23

    filled-new-array {v12, v11}, [Ljava/lang/String;

    move-result-object v49

    move-object/from16 v13, v26

    filled-new-array {v13, v11}, [Ljava/lang/String;

    move-result-object v50

    const-string v14, "1536"

    move-object/from16 v16, v2

    move-object/from16 v2, v27

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v51

    move-object/from16 v14, v31

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v52

    const-string v8, "4"

    move-object/from16 v14, v33

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v53

    move-object/from16 v17, v8

    const-string v8, "0.6"

    move-object/from16 v14, v34

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v54

    filled-new-array/range {v40 .. v54}, [[Ljava/lang/String;

    move-result-object v8

    move-object/from16 v18, v8

    const-string v8, "st_opt_high"

    filled-new-array {v3, v8}, [Ljava/lang/String;

    move-result-object v34

    const-string v3, "st_opt_medium"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array {v1, v11}, [Ljava/lang/String;

    move-result-object v36

    filled-new-array {v15, v11}, [Ljava/lang/String;

    move-result-object v37

    filled-new-array {v5, v11}, [Ljava/lang/String;

    move-result-object v38

    filled-new-array {v6, v11}, [Ljava/lang/String;

    move-result-object v39

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v40

    filled-new-array {v9, v11}, [Ljava/lang/String;

    move-result-object v41

    filled-new-array {v10, v4}, [Ljava/lang/String;

    move-result-object v42

    filled-new-array {v12, v11}, [Ljava/lang/String;

    move-result-object v43

    filled-new-array {v13, v11}, [Ljava/lang/String;

    move-result-object v44

    const-string v0, "2048"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v45

    const-string v0, "st_opt_medium"

    move-object/from16 v1, v31

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v46

    move-object/from16 v1, v17

    move-object/from16 v0, v33

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v47

    const-string v0, "0.3"

    filled-new-array {v14, v0}, [Ljava/lang/String;

    move-result-object v48

    filled-new-array/range {v34 .. v48}, [[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v16

    move-object/from16 v2, v18

    filled-new-array {v1, v2, v0}, [[[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->GFX:[[[Ljava/lang/String;

    .line 1149
    const-string v0, "l02_garbage"

    const-string v1, "\u0421\u0432\u0430\u043b\u043a\u0430 \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "l03_agroprom"

    const-string v1, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "l05_bar"

    const-string v1, "\u0411\u0430\u0440 \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mp_pool"

    const-string v1, "\u0411\u0430\u0441\u0441\u0435\u0439\u043d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "mp_workshop"

    const-string v1, "\u0426\u0435\u0445"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "mp_darkvalley"

    const-string v1, "\u0422\u0451\u043c\u043d\u0430\u044f \u0434\u043e\u043b\u0438\u043d\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "mp_agroprom"

    const-string v1, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "mp_lost_village"

    const-string v1, "\u0417\u0430\u0431\u0440\u043e\u0448\u0435\u043d\u043d\u0430\u044f \u0434\u0435\u0440\u0435\u0432\u043d\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "mp_factory"

    const-string v1, "\u0417\u0430\u0432\u043e\u0434"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "mp_atp"

    const-string v1, "\u0410\u0422\u041f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "mp_railroad"

    const-string v1, "\u0416\u0435\u043b\u0435\u0437\u043d\u0430\u044f \u0434\u043e\u0440\u043e\u0433\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "mp_rostok"

    const-string v1, "\u0420\u043e\u0441\u0442\u043e\u043a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "mp_military_1"

    const-string v1, "\u0410\u0440\u043c\u0435\u0439\u0441\u043a\u0438\u0435 \u0441\u043a\u043b\u0430\u0434\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    filled-new-array/range {v2 .. v14}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->MP_MAPS:[[Ljava/lang/String;

    .line 1157
    const-string v0, "dm"

    const-string v1, "\u0411\u043e\u0439 \u043d\u0430\u0441\u043c\u0435\u0440\u0442\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "tdm"

    const-string v2, "\u041a\u043e\u043c\u0430\u043d\u0434\u043d\u044b\u0439 \u0431\u043e\u0439"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "ah"

    const-string v3, "\u041e\u0445\u043e\u0442\u0430 \u0437\u0430 \u0430\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u0430\u043c\u0438"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    .line 1160
    const-string v0, "l02_garbage"

    const-string v1, "dm,tdm"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "l03_agroprom"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "l05_bar"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "mp_pool"

    filled-new-array {v4, v1}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v2, v3, v1}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/GameFiles;->MP_LIMITED:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static aimAssistValue(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 797
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 798
    invoke-static {p0}, Lru/stalker/soc/AimSettings;->assistOn(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lru/stalker/soc/AimSettings;->assistStrength(Landroid/content/SharedPreferences;)F

    move-result p0

    invoke-static {p0}, Lru/stalker/soc/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "0"

    return-object p0
.end method

.method private static apkStamp(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 939
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 940
    iget v0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    iget-wide v1, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 942
    :catch_0
    const-string p0, "unknown"

    return-object p0
.end method

.method static appdata(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 100
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "appdata"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static applyGamepad(Landroid/content/Context;Ljava/io/File;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 848
    const-string v0, "launcher"

    const/4 v1, 0x4

    move-object/from16 v2, p0

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 851
    const-string v1, "gpad_slot_mig"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 852
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x0

    .line 853
    const-string v5, "gpad_wpn_next"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 854
    const-string v6, "gpad_next_slot"

    invoke-interface {v1, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 855
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 859
    :cond_1
    invoke-static/range {p1 .. p1}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 860
    const-string v1, ""

    .line 861
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 862
    const-string v5, "\n"

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v5, v1

    move v6, v2

    :goto_0
    const-string v7, "unbind_gpad "

    const-string v8, "unbind_gpad scores"

    const-string v9, " "

    const-string v10, "bind_gpad "

    const-string v11, "unbind_gpad enter"

    if-ge v6, v5, :cond_a

    aget-object v12, v1, v6

    .line 863
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 864
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_3

    move-object/from16 v17, v1

    move/from16 p0, v2

    goto :goto_4

    .line 866
    :cond_3
    sget-object v14, Lru/stalker/soc/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v15, v14

    move/from16 p0, v2

    :goto_1
    if-ge v2, v15, :cond_6

    aget-object v16, v14, v2

    .line 867
    aget-object v4, v16, p0

    move-object/from16 v17, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    aget-object v1, v16, p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, v17

    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    const/4 v1, 0x1

    goto :goto_3

    :cond_6
    move-object/from16 v17, v1

    move/from16 v1, p0

    .line 868
    :goto_3
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_7
    const/4 v1, 0x1

    :cond_8
    if-nez v1, :cond_9

    .line 869
    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    add-int/lit8 v6, v6, 0x1

    const/4 v4, 0x1

    move/from16 v2, p0

    move-object/from16 v1, v17

    goto :goto_0

    :cond_a
    move/from16 p0, v2

    .line 871
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 872
    sget-object v2, Lru/stalker/soc/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v2

    move/from16 v5, p0

    :goto_5
    if-ge v5, v4, :cond_d

    aget-object v6, v2, v5

    .line 873
    invoke-static {v0, v6}, Lru/stalker/soc/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 874
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_b

    invoke-interface {v1, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 875
    :cond_b
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_c

    aget-object v6, v6, p0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_6

    :cond_c
    aget-object v6, v6, p0

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_6
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 879
    :cond_d
    const-string v0, "gpSTART"

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 880
    :cond_e
    const-string v0, "gpLEFT_STICK"

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 881
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 882
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 883
    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static applyGraphics(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 760
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 761
    const-string v2, "gfx_v2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 762
    :cond_0
    invoke-static {p0, p1, v0}, Lru/stalker/soc/GameFiles;->applyLegacyGraphics(Landroid/content/Context;Ljava/io/File;Landroid/content/SharedPreferences;)V

    .line 763
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x1

    invoke-interface {p0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static applyLegacyGraphics(Landroid/content/Context;Ljava/io/File;Landroid/content/SharedPreferences;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 767
    sget-object p0, Lru/stalker/soc/GameFiles;->GFX:[[[Ljava/lang/String;

    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const-string v2, "gfx_idx"

    const/4 v3, 0x2

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v4, 0x0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 768
    const-string v5, "gfx_applied"

    const/4 v6, -0x1

    invoke-interface {p2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 769
    invoke-interface {p2, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    .line 770
    const-string v8, "gfx_fix_first"

    if-ne v7, v6, :cond_1

    if-eqz v2, :cond_0

    if-eq v0, v3, :cond_0

    .line 773
    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lru/stalker/soc/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 774
    :cond_0
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 777
    :cond_1
    invoke-interface {p2, v8, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_3

    if-eqz v2, :cond_2

    if-eq v0, v3, :cond_2

    .line 779
    aget-object v2, p0, v0

    invoke-static {p1, v2}, Lru/stalker/soc/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 780
    :cond_2
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 782
    :cond_3
    const-string v2, "gfx_fix_aniso"

    invoke-interface {p2, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_5

    .line 784
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 785
    const-string v4, "r__tf_aniso 8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v6, "r__tf_aniso 4"

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 786
    :cond_4
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    if-ne v7, v0, :cond_6

    return-void

    .line 789
    :cond_6
    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lru/stalker/soc/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 790
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static archiveCount(Ljava/io/File;)I
    .locals 12

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 273
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/16 v1, 0xc

    .line 276
    new-array v2, v1, [Z

    .line 278
    array-length v3, p0

    move v4, v0

    :goto_1
    if-ge v0, v3, :cond_4

    aget-object v5, p0, v0

    .line 279
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 280
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v7, v1, :cond_3

    const/4 v10, 0x0

    const/16 v11, 0xb

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "gamedata.db"

    invoke-virtual/range {v6 .. v11}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_2

    :cond_2
    const/16 v7, 0xb

    .line 281
    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    const-string v7, "0123456789ab"

    invoke-virtual {v7, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_3

    .line 282
    aget-boolean v7, v2, v6

    if-nez v7, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_3

    const/4 v5, 0x1

    .line 283
    aput-boolean v5, v2, v6

    add-int/lit8 v4, v4, 0x1

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return v4
.end method

.method private static archiveProblem(Ljava/io/File;)Ljava/lang/String;
    .locals 22

    .line 246
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 247
    const-string v0, "\u043f\u0443\u0441\u0442\u043e\u0439 \u0444\u0430\u0439\u043b"

    return-object v0

    .line 248
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x8

    .line 251
    :try_start_1
    new-array v4, v3, [B

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move v8, v5

    move v9, v8

    :goto_0
    cmp-long v10, v6, v0

    if-gez v10, :cond_5

    const/16 v10, 0x40

    if-gt v9, v10, :cond_4

    const-wide/16 v10, 0x8

    add-long v12, v6, v10

    cmp-long v12, v12, v0

    if-lez v12, :cond_1

    goto/16 :goto_2

    .line 254
    :cond_1
    invoke-virtual {v2, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 255
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 256
    aget-byte v12, v4, v5

    int-to-long v12, v12

    const-wide/16 v14, 0xff

    and-long/2addr v12, v14

    const/16 v16, 0x1

    move/from16 p0, v3

    aget-byte v3, v4, v16

    move-wide/from16 v17, v6

    int-to-long v5, v3

    and-long/2addr v5, v14

    shl-long v5, v5, p0

    or-long/2addr v5, v12

    const/4 v3, 0x2

    aget-byte v3, v4, v3

    int-to-long v12, v3

    and-long/2addr v12, v14

    const/16 v3, 0x10

    shl-long/2addr v12, v3

    or-long/2addr v5, v12

    const/4 v7, 0x3

    aget-byte v7, v4, v7

    int-to-long v12, v7

    and-long/2addr v12, v14

    const/16 v7, 0x18

    shl-long/2addr v12, v7

    or-long/2addr v5, v12

    const/4 v12, 0x4

    .line 257
    aget-byte v12, v4, v12

    int-to-long v12, v12

    and-long/2addr v12, v14

    const/16 v19, 0x5

    move/from16 v20, v3

    aget-byte v3, v4, v19

    move/from16 v21, v7

    move/from16 v19, v8

    int-to-long v7, v3

    and-long/2addr v7, v14

    shl-long v7, v7, p0

    or-long/2addr v7, v12

    const/4 v3, 0x6

    aget-byte v3, v4, v3

    int-to-long v12, v3

    and-long/2addr v12, v14

    shl-long v12, v12, v20

    or-long/2addr v7, v12

    const/4 v3, 0x7

    aget-byte v3, v4, v3

    int-to-long v12, v3

    and-long/2addr v12, v14

    shl-long v12, v12, v21

    or-long/2addr v7, v12

    const-wide/32 v12, 0x7fffffff

    and-long/2addr v5, v12

    const-wide/16 v12, 0x1

    cmp-long v3, v5, v12

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move/from16 v16, v19

    :goto_1
    add-long/2addr v7, v10

    add-long v6, v17, v7

    cmp-long v3, v6, v0

    if-lez v3, :cond_3

    sub-long/2addr v6, v0

    const-wide/32 v0, 0xfffff

    add-long/2addr v6, v0

    const/16 v0, 0x14

    shr-long v0, v6, v0

    .line 262
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043e\u0431\u0440\u0435\u0437\u0430\u043d, \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u041c\u0411 \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u043d \u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x0

    move/from16 v3, p0

    move/from16 v8, v16

    goto/16 :goto_0

    .line 253
    :cond_4
    :goto_2
    const-string v0, "\u043d\u0435 \u043f\u043e\u0445\u043e\u0436 \u043d\u0430 \u0430\u0440\u0445\u0438\u0432 \u0438\u0433\u0440\u044b"

    goto :goto_3

    :cond_5
    move/from16 v19, v8

    if-eqz v19, :cond_6

    const/4 v0, 0x0

    goto :goto_3

    .line 265
    :cond_6
    const-string v0, "\u043d\u0435\u0442 \u0441\u043f\u0438\u0441\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u2014 \u044d\u0442\u043e \u043d\u0435 \u0430\u0440\u0445\u0438\u0432 \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 266
    :goto_3
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 248
    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 267
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u043d\u0435 \u0447\u0438\u0442\u0430\u0435\u0442\u0441\u044f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 1061
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const/4 p1, 0x1

    if-eqz p0, :cond_0

    .line 1063
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return p1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static checkArchives(Ljava/io/File;)Ljava/lang/String;
    .locals 10

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0xc

    .line 201
    const-string v5, ": "

    const-string v6, "\u2014 "

    const/16 v7, 0xa

    if-ge v3, v4, :cond_3

    .line 202
    const-string v4, "0123456789ab"

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "gamedata.db"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 203
    invoke-static {p0, v4}, Lru/stalker/soc/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-nez v8, :cond_1

    .line 205
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_0

    const-string v5, ""

    goto :goto_1

    :cond_0
    const-string v5, ", "

    :goto_1
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 208
    :cond_1
    invoke-static {v8}, Lru/stalker/soc/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 209
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 212
    :cond_3
    const-string v3, "gamedata.dbc"

    const-string v4, "gamedata.dbd"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    :goto_3
    const/4 v4, 0x0

    const/4 v8, 0x2

    if-ge v2, v8, :cond_6

    aget-object v8, v3, v2

    .line 213
    invoke-static {p0, v8}, Lru/stalker/soc/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-nez v8, :cond_4

    goto :goto_4

    .line 214
    :cond_4
    invoke-static {v8}, Lru/stalker/soc/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    :goto_4
    if-eqz v4, :cond_5

    .line 215
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 217
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_7

    return-object v4

    .line 218
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b \u0447\u0442\u043e-\u0442\u043e \u043d\u0435 \u0442\u0430\u043a, \u0441 \u043d\u0438\u043c\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f.\n\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 219
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_8

    const-string v3, "\u041d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_9

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 221
    :cond_9
    const-string v0, "\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u044d\u0442\u0438 \u0444\u0430\u0439\u043b\u044b \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb \u0432\u0435\u0440\u0441\u0438\u0438 1.0004 \u0438\u043b\u0438 1.0006 \u0432 \u043f\u0430\u043f\u043a\u0443 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ". \u0421\u0431\u043e\u0440\u043a\u0438 \u0438 \u00ab\u043a\u044d\u0448\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0447\u0430\u0441\u0442\u043e \u0431\u044b\u0432\u0430\u044e\u0442 \u043e\u0431\u0440\u0435\u0437\u0430\u043d\u044b \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0434\u0435\u043b\u0430\u043d\u044b \u2014 \u0441 \u043d\u0438\u043c\u0438 \u043f\u043e\u0440\u0442 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442."

    .line 223
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static checkMixed(Ljava/io/File;[Z)Ljava/lang/String;
    .locals 9

    .line 109
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 110
    const-string v0, ""

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 111
    aget-object v0, v0, v1

    .line 112
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v2, p0

    goto :goto_0

    :cond_0
    invoke-static {p0, v0}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    :goto_0
    const/4 v3, 0x0

    if-nez v2, :cond_1

    move-object v2, v3

    goto :goto_1

    .line 113
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    :goto_1
    if-nez v2, :cond_2

    goto :goto_5

    .line 115
    :cond_2
    array-length v4, v2

    :goto_2
    if-ge v1, v4, :cond_6

    aget-object v5, v2, v1

    .line 116
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 117
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_5

    const-string v7, ".*\\.x?db[0-9a-z]?$"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_4

    .line 118
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    if-eqz v7, :cond_4

    goto :goto_3

    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 119
    :goto_3
    const-string v7, ".*\\(\\d+\\).*"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 122
    :cond_6
    :goto_5
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object v3

    .line 123
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0435\u0436\u0430\u0442 \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b. \u0414\u0432\u0438\u0436\u043e\u043a \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0432\u0441\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u043f\u0430\u043f\u043a\u0438 \u043f\u043e\u0434\u0440\u044f\u0434, \u043e\u043d\u0438 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u0434\u0440\u0443\u0433 \u0434\u0440\u0443\u0433\u0430 \u2014 \u0438\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0430\u0435\u0442 \u043f\u0440\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0435 \u0438\u043b\u0438 \u043f\u043e\u0441\u0440\u0435\u0434\u0438 \u0438\u0433\u0440\u044b.\n\n\u041f\u043e\u0432\u0442\u043e\u0440\u043d\u044b\u0435 \u043a\u043e\u043f\u0438\u0438 \u2014 \u00ab(1)\u00bb, \u00ab(2)\u00bb \u043a \u0438\u043c\u0435\u043d\u0438 \u0434\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u0442 \u0431\u0440\u0430\u0443\u0437\u0435\u0440 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u043e\u0432\u044b\u0439 \u043c\u0435\u043d\u0435\u0434\u0436\u0435\u0440 \u043f\u0440\u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u043e\u043c \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0438:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->lines(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0434\u0430\u043b\u0438\u0442\u0435 \u0438\u0437 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u043f\u043e\u0432\u0442\u043e\u0440\u044b \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0444\u0430\u0439\u043b\u044b gamedata.db* \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b \u0432 \u043d\u043e\u0432\u0443\u044e \u043f\u0443\u0441\u0442\u0443\u044e \u043f\u0430\u043f\u043a\u0443 \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435."

    .line 128
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x40

    .line 965
    new-array v1, v0, [B

    .line 967
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/high16 v2, 0x10000

    .line 968
    :try_start_1
    new-array v2, v2, [B

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move v6, v5

    .line 970
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_1

    if-ge v6, v0, :cond_0

    rsub-int/lit8 v8, v6, 0x40

    .line 972
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 973
    invoke-static {v2, v5, v1, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v6, v8

    .line 976
    :cond_0
    invoke-virtual {p1, v2, v5, v7}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v7, v7

    add-long/2addr v3, v7

    goto :goto_0

    .line 979
    :cond_1
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 980
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 981
    :catch_0
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 982
    :cond_2
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide p0

    cmp-long p0, p0, v3

    if-eqz p0, :cond_3

    return v5

    :cond_3
    if-nez v6, :cond_4

    const/4 p0, 0x1

    return p0

    .line 984
    :cond_4
    new-array p0, v6, [B

    .line 985
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move p2, v5

    :goto_1
    if-ge p2, v6, :cond_5

    sub-int v0, v6, p2

    .line 987
    :try_start_4
    invoke-virtual {p1, p0, p2, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-lez v0, :cond_5

    add-int/2addr p2, v0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 985
    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    :cond_5
    if-eq p2, v6, :cond_6

    .line 989
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return v5

    :cond_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 991
    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :catchall_2
    move-exception p2

    .line 967
    :try_start_6
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :try_start_7
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    move-exception p1

    if-eqz p0, :cond_7

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw p1
.end method

.method static crashFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 551
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "crash.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static crcOf(Ljava/io/File;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 445
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v1, 0x10000

    .line 446
    new-array v1, v1, [B

    .line 447
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 449
    :goto_0
    :try_start_0
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result p0

    if-lez p0, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, p0}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 450
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 451
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    return-wide v0

    :catchall_0
    move-exception p0

    .line 447
    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static deleteTree(Ljava/io/File;)V
    .locals 4

    .line 1103
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1104
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1105
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lru/stalker/soc/GameFiles;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1107
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method static dmMapName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1190
    sget-object v0, Lru/stalker/soc/GameFiles;->MP_MAPS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 p0, 0x1

    aget-object p0, v4, p0

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private static extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/soc/GameFiles$Progress;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 947
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 948
    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_1

    .line 958
    :cond_0
    invoke-static {p2}, Lru/stalker/soc/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 959
    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_4

    aget-object v3, v0, v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v4, v5, p3, p4}, Lru/stalker/soc/GameFiles;->extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/soc/GameFiles$Progress;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 949
    :cond_1
    :goto_1
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 953
    invoke-static {p0, p1, p2}, Lru/stalker/soc/GameFiles;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0, p1, p2}, Lru/stalker/soc/GameFiles;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    .line 954
    :cond_2
    new-instance p0, Ljava/io/IOException;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0424\u0430\u0439\u043b \u0434\u0432\u0438\u0436\u043a\u0430 \u0437\u0430\u043f\u0438\u0441\u0430\u043b\u0441\u044f \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 955
    :cond_3
    :goto_2
    aget p0, p3, v1

    add-int/lit8 p0, p0, 0x1

    aput p0, p3, v1

    rem-int/lit8 p1, p0, 0x32

    if-nez p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a: \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u0434\u0432\u0438\u0436\u043a\u0430 (\u0433\u043e\u0442\u043e\u0432\u043e \u0444\u0430\u0439\u043b\u043e\u0432: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")\u2026"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p4, p0}, Lru/stalker/soc/GameFiles$Progress;->onProgress(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method static fatalAt(Ljava/lang/String;)I
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 622
    :cond_0
    const-string v0, "FATAL ERROR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    return v0

    .line 623
    :cond_1
    const-string v0, "FATAL EXIT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 140
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 142
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static findGameDir(Landroid/content/Context;Z)Ljava/io/File;
    .locals 17

    .line 354
    invoke-static/range {p0 .. p0}, Lru/stalker/soc/GameFiles;->gameStorageRoots(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 355
    const-string v8, "Download/S.T.A.L.K.E.R. Shadow of Chernobyl"

    const-string v9, "S.T.A.L.K.E.R. Shadow of Chernobyl"

    const-string v1, "Download/Stalker"

    const-string v2, "Stalker"

    const-string v3, "STALKER"

    const-string v4, "Games/Stalker"

    const-string v5, "OpenXRay"

    const-string v6, "Download/S.T.A.L.K.E.R"

    const-string v7, "S.T.A.L.K.E.R"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    .line 364
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v3

    move v6, v4

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/16 v8, 0xc

    if-eqz v7, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    move v9, v4

    :goto_0
    const/16 v10, 0x9

    if-ge v9, v10, :cond_0

    aget-object v10, v1, v9

    .line 365
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v7, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 366
    invoke-static {v11}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v10

    if-lt v10, v8, :cond_1

    return-object v11

    :cond_1
    if-le v10, v6, :cond_2

    move v6, v10

    move-object v5, v11

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    return-object v5

    .line 371
    :cond_4
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 372
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    .line 373
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 374
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    new-instance v11, Ljava/io/File;

    const-string v12, "Download"

    invoke-direct {v11, v10, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Ljava/io/File;

    const-string v13, "Documents"

    invoke-direct {v12, v10, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    filled-new-array {v11, v12, v10}, [Ljava/io/File;

    move-result-object v10

    move v11, v4

    :goto_1
    const/4 v12, 0x3

    if-ge v11, v12, :cond_5

    aget-object v12, v10, v11

    .line 375
    invoke-virtual {v1, v12}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 376
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_6
    move v9, v4

    move v10, v9

    .line 380
    :goto_2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_f

    const/16 v11, 0x5dc

    if-ge v9, v11, :cond_f

    .line 381
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    .line 382
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 384
    :try_start_0
    invoke-virtual {v11}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v13
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v13

    .line 385
    :goto_3
    invoke-virtual {v7, v13}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_7

    goto :goto_2

    :cond_7
    add-int/lit8 v9, v9, 0x1

    .line 387
    invoke-static {v11}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v13

    if-le v13, v10, :cond_8

    move-object v3, v11

    move v10, v13

    :cond_8
    if-lt v13, v8, :cond_9

    return-object v11

    :cond_9
    const/4 v13, 0x4

    if-lt v12, v13, :cond_b

    :cond_a
    :goto_4
    move-object/from16 p1, v3

    goto :goto_7

    .line 391
    :cond_b
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v13

    if-nez v13, :cond_c

    goto :goto_4

    .line 393
    :cond_c
    array-length v14, v13

    move v15, v4

    :goto_5
    if-ge v15, v14, :cond_a

    aget-object v4, v13, v15

    .line 394
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 395
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v16

    move-object/from16 p1, v3

    if-eqz v16, :cond_e

    const-string v3, "."

    invoke-virtual {v8, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    if-nez v12, :cond_d

    invoke-interface {v0, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const-string v3, "Android"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_6

    .line 396
    :cond_d
    invoke-virtual {v1, v4}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v12, 0x1

    .line 397
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_e
    :goto_6
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, p1

    const/4 v4, 0x0

    const/16 v8, 0xc

    goto :goto_5

    :goto_7
    move-object/from16 v3, p1

    const/4 v4, 0x0

    const/16 v8, 0xc

    goto/16 :goto_2

    :cond_f
    if-eqz v5, :cond_10

    if-lt v6, v10, :cond_10

    goto :goto_8

    :cond_10
    move-object v5, v3

    :goto_8
    return-object v5
.end method

.method private static findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 239
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 241
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static foto(Ljava/io/File;)Z
    .locals 1

    .line 71
    sget-boolean v0, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fotoStatus(Ljava/io/File;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static fotoDir(Ljava/io/File;)Ljava/io/File;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_0
    const-string v0, "foto"

    invoke-static {p0, v0}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static fotoLiteDir(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 75
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fotoDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 76
    :cond_0
    const-string v1, "lite"

    invoke-static {p0, v1}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    .line 77
    const-string v1, "foto_weather_lite.db"

    invoke-static {p0, v1}, Lru/stalker/soc/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object p0

    :cond_1
    return-object v0
.end method

.method static fotoStatus(Ljava/io/File;)I
    .locals 3

    .line 56
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fotoDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 57
    const-string v1, "foto_base.db"

    invoke-static {p0, v1}, Lru/stalker/soc/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, ".mod.json"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v2, 0x1

    if-eqz p0, :cond_1

    .line 62
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-static {v1}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "complete"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_1

    :catch_0
    return v0

    :cond_1
    return v2

    :cond_2
    :goto_0
    return v0
.end method

.method static fpsAuto(Landroid/content/Context;)Z
    .locals 1

    .line 833
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsValue(Landroid/content/Context;)I

    move-result p0

    const/4 v0, -0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static fpsLimit(Landroid/content/Context;)I
    .locals 1

    .line 827
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsValue(Landroid/content/Context;)I

    move-result p0

    const/4 v0, -0x2

    if-ne p0, v0, :cond_0

    const/16 p0, 0x1f4

    return p0

    :cond_0
    if-gtz p0, :cond_1

    const/16 p0, 0x1f5

    :cond_1
    return p0
.end method

.method static fpsVSync(Landroid/content/Context;)Z
    .locals 1

    .line 840
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fpsValue(Landroid/content/Context;)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static fpsValue(Landroid/content/Context;)I
    .locals 2

    .line 814
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fps_idx"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 815
    sget-object v0, Lru/stalker/soc/GameFiles;->FPS_LIMITS:[I

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method private static fsgame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 895
    const-string v0, ""

    const-string v1, "\\\n"

    if-nez p1, :cond_0

    move-object v2, v0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "$arch_dir_foto$         = false| false| $fs_root$|            "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    goto :goto_1

    .line 896
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "$arch_dir_foto_lite$    = false| false| $fs_root$|            "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\\"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, ";abbreviation           = recurs|notif|  root|                  add|        ext|            description\n; \u0420\u043e\u0434\u043d\u043e\u0439 \u0434\u0432\u0438\u0436\u043e\u043a OpenXRay (S.T.A.L.K.E.R. \u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f 1.0004). \u041f\u0438\u0448\u0435\u0442\u0441\u044f \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u043e\u043c \u043f\u0440\u0438 \u043a\u0430\u0436\u0434\u043e\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435.\n$app_data_root$         = true|  false| $fs_root$|            "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\\appdata\\\n$game_data$             = false| true|  $fs_root$|            "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\\gamedata\\\n$arch_dir$              = false| false| $fs_root$\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "$game_ai$               = true|  false| $game_data$|          ai\\\n$game_spawn$            = true|  false| $game_data$|          spawns\\\n$game_levels$           = true|  false| $game_data$|          levels\\\n$game_meshes$           = true|  true|  $game_data$|          meshes\\|       *.ogf;*.omf|   Game Object files\n$game_anims$            = true|  true|  $game_data$|          anims\\|        *.anm;*.anms|  Animation files\n$game_dm$               = true|  true|  $game_data$|          meshes\\|       *.dm|          Detail Model files\n$game_shaders$          = true|  true|  $game_data$|          shaders\\\n$game_sounds$           = true|  true|  $game_data$|          sounds\\\n$game_textures$         = true|  true|  $game_data$|          textures\\\n$game_config$           = true|  false| $game_data$|          config\\\n$textures$              = true|  true|  $game_data$|          textures\\\n$level$                 = false| false| $game_levels$\n$game_scripts$          = true|  false| $game_data$|          scripts\\|      *.script|      Game script files\n$logs$                  = true|  false| $app_data_root$|      logs\\\n$screenshots$           = true|  false| $app_data_root$|      screenshots\\\n$game_saves$            = true|  false| $app_data_root$|      savedgames\\\n$downloads$             = false| false| $app_data_root$\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fsgameFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 98
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "fsgame_foto.ltx"

    goto :goto_0

    :cond_0
    const-string v1, "fsgame_native.ltx"

    :goto_0
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static gameStorageRoots(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 337
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 338
    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 340
    const-class v1, Landroid/os/storage/StorageManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/storage/StorageManager;

    if-eqz p0, :cond_2

    .line 342
    invoke-virtual {p0}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/storage/StorageVolume;

    .line 343
    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->isRemovable()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "mounted"

    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 344
    :cond_1
    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->getDirectory()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 345
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static isSpArena(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 1171
    const-string v0, "l02_garbage|l03_agroprom|l05_bar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static lackSummary(Ljava/io/File;)Ljava/lang/String;
    .locals 7

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xc

    .line 324
    const-string v4, ""

    if-ge v2, v3, :cond_4

    .line 325
    const-string v3, "0123456789ab"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "gamedata.db"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 326
    invoke-static {p0, v3}, Lru/stalker/soc/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 327
    const-string v6, ", "

    if-nez v5, :cond_1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    move-object v4, v6

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 328
    :cond_1
    invoke-static {v5}, Lru/stalker/soc/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_2

    goto :goto_2

    :cond_2
    move-object v4, v6

    :goto_2
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 330
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_5

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u043d\u0435\u0442 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_5
    move-object p0, v4

    .line 331
    :goto_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    :cond_6
    const-string v4, "; "

    :goto_5
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_7
    return-object p0
.end method

.method static lastFailure(Ljava/io/File;J)Ljava/lang/String;
    .locals 10

    .line 582
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 583
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 584
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const-wide/16 v3, 0x7d0

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long v7, p1, v3

    cmp-long v2, v5, v7

    if-ltz v2, :cond_0

    .line 585
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 586
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 588
    :cond_0
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 591
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v5, 0x0

    if-lez v2, :cond_1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v8, p1, v3

    cmp-long v2, v6, v8

    if-ltz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "signal "

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 592
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "uncaught exception"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "process exit("

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x6

    .line 593
    invoke-static {p0, v2}, Lru/stalker/soc/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "fast exit"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v5

    .line 596
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_3

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v8, p1, v3

    cmp-long v2, v6, v8

    if-gez v2, :cond_3

    .line 597
    :cond_2
    const-string v2, "\u0418\u0433\u0440\u0430 \u0443\u043f\u0430\u043b\u0430 \u0435\u0449\u0451 \u0434\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0434\u0432\u0438\u0436\u043a\u0430, \u043b\u043e\u0433 \u043d\u0435 \u0443\u0441\u043f\u0435\u043b \u043f\u043e\u044f\u0432\u0438\u0442\u044c\u0441\u044f. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u044d\u0442\u043e \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0435 \u0438\u043b\u0438 \u0447\u0443\u0436\u0438\u0435 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b. \u0415\u0441\u043b\u0438 \u0444\u0430\u0439\u043b\u044b \u0442\u043e\u0447\u043d\u043e \u0441\u0432\u043e\u0438 \u0438 \u0446\u0435\u043b\u044b\u0435 \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u0432\u0435\u0441\u044c \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442 \u0446\u0435\u043b\u0438\u043a\u043e\u043c, \u0441\u043e \u0441\u0442\u0440\u043e\u043a\u0430\u043c\u0438 #00, #01 \u0438 \u0434\u0430\u043b\u044c\u0448\u0435.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-eqz p0, :cond_5

    .line 601
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v8, p1, v3

    cmp-long v2, v6, v8

    if-ltz v2, :cond_5

    const/16 p1, 0x3c

    .line 602
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p1

    .line 603
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_4

    .line 604
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 605
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7

    const-string p1, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u043b\u043e\u0433\u0430:\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x19

    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 608
    :cond_5
    new-instance p0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const-string v2, "early.txt"

    invoke-direct {p0, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 609
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long/2addr p1, v3

    cmp-long p1, v6, p1

    if-ltz p1, :cond_7

    const/16 p1, 0x28

    .line 610
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    .line 611
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_6

    .line 612
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 613
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7

    const-string p1, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0440\u0430\u043d\u043d\u0435\u0433\u043e \u0436\u0443\u0440\u043d\u0430\u043b\u0430:\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 616
    :cond_7
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_8

    return-object v5

    :cond_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static lastLog(Ljava/io/File;)Ljava/io/File;
    .locals 8

    .line 541
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 544
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 545
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".log"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v0, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_2

    :cond_1
    move-object v0, v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method static limitTextures(Ljava/io/File;JZ)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/32 v0, 0x100000

    .line 731
    div-long/2addr p1, v0

    const-wide/16 v0, 0xce4

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const-wide/16 v3, 0x125c

    const/4 v5, 0x0

    if-gez v0, :cond_0

    move v6, v2

    goto :goto_0

    :cond_0
    cmp-long v6, p1, v3

    if-gez v6, :cond_1

    move v6, v1

    goto :goto_0

    :cond_1
    move v6, v5

    :goto_0
    if-eqz p3, :cond_5

    if-gez v0, :cond_2

    const/4 v1, 0x3

    goto :goto_1

    :cond_2
    cmp-long p3, p1, v3

    if-gez p3, :cond_3

    move v1, v2

    goto :goto_1

    :cond_3
    const-wide/16 v2, 0x1f40

    cmp-long p1, p1, v2

    if-gez p1, :cond_4

    goto :goto_1

    :cond_4
    move v1, v5

    :goto_1
    move v6, v1

    :cond_5
    if-nez v6, :cond_6

    goto :goto_3

    .line 741
    :cond_6
    invoke-static {p0}, Lru/stalker/soc/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    const-string p2, "texture_lod"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_7

    goto :goto_2

    .line 743
    :cond_7
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    if-lt v5, v6, :cond_8

    :goto_3
    return-void

    .line 745
    :cond_8
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    return-void
.end method

.method private static lines(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 134
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xa

    if-ge v1, v2, :cond_0

    if-ge v1, v3, :cond_0

    const-string v2, "\u2014 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 135
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v3, :cond_1

    const-string v1, "\u2026 \u0438 \u0435\u0449\u0451 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v3

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 136
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1078
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 1080
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 1081
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1082
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lru/stalker/soc/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_2

    .line 1083
    :cond_2
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    return-void
.end method

.method private static listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 426
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_2

    .line 428
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 429
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 430
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v2, v3, p2}, Lru/stalker/soc/GameFiles;->listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_1

    .line 431
    :cond_1
    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method static logsDir(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 536
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "appdata/logs"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static lookSmooth(Landroid/content/Context;)I
    .locals 2

    .line 822
    const-string v0, "launcher"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "look_smooth"

    const/16 v1, 0x32

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x64

    .line 823
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 455
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 457
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 458
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 459
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lru/stalker/soc/GameFiles;->manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    goto :goto_2

    .line 460
    :cond_2
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x7c

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    return-void
.end method

.method static manualSpawn(Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 229
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    filled-new-array {v0, p0}, [Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_3

    aget-object v2, p0, v0

    .line 230
    const-string v3, "gamedata"

    invoke-static {v2, v3}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_0

    move-object v2, v1

    goto :goto_1

    .line 231
    :cond_0
    const-string v3, "spawns"

    invoke-static {v2, v3}, Lru/stalker/soc/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    :goto_1
    if-nez v2, :cond_1

    goto :goto_2

    .line 232
    :cond_1
    const-string v1, "all.spawn"

    invoke-static {v2, v1}, Lru/stalker/soc/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    :goto_2
    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method static migrateFpsUnlimited(Landroid/content/SharedPreferences;)V
    .locals 4

    const/4 v0, 0x0

    .line 807
    const-string v1, "fps_unlimited_1025"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 808
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 809
    const-string v1, "fps_idx"

    const/4 v2, 0x4

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v3, 0x3

    if-ne p0, v3, :cond_1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 810
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static migrateGlStrictOff(Landroid/content/SharedPreferences;)V
    .locals 3

    .line 802
    const-string v0, "gl_strict_off_1102"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 803
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v2, 0x1

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "gl_strict"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static mkdirs(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1111
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private static moveFile(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1089
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1090
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1091
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1092
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1093
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1094
    :cond_1
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1096
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/nio/file/CopyOption;

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, p1, v1}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 1098
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method static mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 1179
    sget-object v0, Lru/stalker/soc/GameFiles;->MP_LIMITED:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    aget-object v6, v5, v2

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    aget-object p0, v5, v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v4
.end method

.method static mpMapsFor(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1184
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1185
    sget-object v1, Lru/stalker/soc/GameFiles;->MP_MAPS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    invoke-static {v6, p0}, Lru/stalker/soc/GameFiles;->mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    aget-object v5, v5, v3

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method static mpTypeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1174
    sget-object v0, Lru/stalker/soc/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 p0, 0x1

    aget-object p0, v4, p0

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method static normalizeDir(Ljava/lang/String;)Ljava/io/File;
    .locals 6

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 302
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 303
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 304
    :cond_1
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x7

    if-eqz v0, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 305
    :cond_2
    :goto_0
    const-string v0, "//"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "/"

    if-eqz v3, :cond_3

    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 306
    :cond_3
    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 307
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 308
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_6

    .line 309
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 310
    :cond_6
    const-string v3, "/sdcard/"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 311
    :cond_7
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v1, :cond_8

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 312
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 313
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p0

    if-nez p0, :cond_9

    .line 314
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 315
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    if-lez v1, :cond_9

    return-object p0

    :cond_9
    return-object v0
.end method

.method static overlayChanged(Landroid/content/Context;Ljava/io/File;)Z
    .locals 10

    .line 491
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 492
    invoke-static {p0, v0}, Lru/stalker/soc/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 493
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 495
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_5

    aget-object v3, p0, v2

    .line 496
    const-string v4, "\\|"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 497
    array-length v4, v3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_1

    goto :goto_1

    .line 498
    :cond_1
    new-instance v4, Ljava/io/File;

    aget-object v5, v3, v1

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 499
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 500
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const/4 v7, 0x1

    aget-object v8, v3, v7

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v5, v5, v8

    if-nez v5, :cond_4

    invoke-static {v4}, Lru/stalker/soc/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v4

    const/4 v6, 0x2

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v3, v4, v8

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return v7

    :catch_0
    :cond_5
    return v1
.end method

.method static overlayChangedFiles(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 509
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 510
    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v2, "gamedata"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 511
    invoke-static {p0, v1}, Lru/stalker/soc/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 512
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 514
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_5

    aget-object v4, p0, v3

    .line 515
    const-string v5, "\\|"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 516
    array-length v5, v4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 517
    :cond_1
    new-instance v5, Ljava/io/File;

    aget-object v6, v4, v2

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 518
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 519
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const/4 v8, 0x1

    aget-object v8, v4, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-nez v6, :cond_3

    invoke-static {v5}, Lru/stalker/soc/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v5

    const/4 v7, 0x2

    aget-object v7, v4, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-eqz v5, :cond_4

    .line 520
    :cond_3
    aget-object v4, v4, v2

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 521
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v5, 0x14

    if-lt v4, v5, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    :cond_5
    :goto_2
    return-object v0
.end method

.method private static overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;
    .locals 3

    .line 466
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "overlay_known_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".txt"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;
    .locals 3

    .line 441
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "overlay_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".txt"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static overlayManifestPath(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 437
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lru/stalker/soc/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static overlayShadersComplete(Landroid/content/Context;Ljava/io/File;)Z
    .locals 6

    .line 410
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 411
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 412
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 413
    new-instance v2, Ljava/io/File;

    const-string v3, "shaders"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v0}, Lru/stalker/soc/GameFiles;->listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 414
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 416
    :cond_1
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_4

    aget-object v4, p0, v3

    const/16 v5, 0x7c

    .line 417
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_2

    goto :goto_1

    .line 419
    :cond_2
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 420
    const-string v5, "shaders/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    return v2

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method static ownDir(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 532
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "openxray_foto"

    goto :goto_0

    :cond_0
    const-string v1, "openxray"

    :goto_0
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/soc/GameFiles$Progress;)V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    .line 652
    invoke-static {v1}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v3

    .line 653
    invoke-static {v1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 654
    new-instance v5, Ljava/io/File;

    const-string v6, "gamedata"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 655
    new-instance v6, Ljava/io/File;

    const-string v7, "appdata"

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v3, :cond_0

    .line 656
    invoke-static/range {p0 .. p1}, Lru/stalker/soc/GameFiles;->seedFotoSettings(Landroid/content/Context;Ljava/io/File;)V

    .line 657
    :cond_0
    new-instance v7, Ljava/io/File;

    const-string v8, "logs"

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 658
    new-instance v7, Ljava/io/File;

    const-string v8, "savedgames"

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 659
    new-instance v7, Ljava/io/File;

    const-string v9, "screenshots"

    invoke-direct {v7, v6, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 661
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/soc/CloudSaves;->normalizeNames(Ljava/io/File;)I

    .line 663
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->apkStamp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 664
    new-instance v8, Ljava/io/File;

    const-string v9, ".overlay_stamp"

    invoke-direct {v8, v4, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 667
    new-instance v9, Ljava/io/File;

    const-string v10, "shaders/gl"

    invoke-direct {v9, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 668
    invoke-virtual {v9}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v9, :cond_1

    .line 669
    array-length v9, v9

    const/16 v12, 0x64

    if-le v9, v12, :cond_1

    invoke-static {v0, v5}, Lru/stalker/soc/GameFiles;->overlayShadersComplete(Landroid/content/Context;Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_1

    move v9, v10

    goto :goto_0

    :cond_1
    move v9, v11

    .line 670
    :goto_0
    new-instance v12, Ljava/io/File;

    const-string v13, ".mods_keep"

    invoke-direct {v12, v4, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 672
    invoke-virtual {v12}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v8}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v5, v12}, Lru/stalker/soc/GameFiles;->restoreUserFiles(Ljava/io/File;Ljava/io/File;)V

    .line 673
    :cond_2
    invoke-static {v8}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    if-nez v9, :cond_5

    .line 674
    :cond_3
    const-string v4, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-interface {v2, v4}, Lru/stalker/soc/GameFiles$Progress;->onProgress(Ljava/lang/String;)V

    .line 675
    invoke-static {v0, v5, v12}, Lru/stalker/soc/GameFiles;->stashUserFiles(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 676
    invoke-static {v5}, Lru/stalker/soc/GameFiles;->deleteTree(Ljava/io/File;)V

    .line 677
    filled-new-array {v11}, [I

    move-result-object v4

    .line 678
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    const-string v13, "soc/overlay"

    invoke-static {v9, v13, v5, v4, v2}, Lru/stalker/soc/GameFiles;->extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/soc/GameFiles$Progress;)V

    if-eqz v3, :cond_4

    .line 679
    sget-object v2, Lru/stalker/soc/GameFiles;->FOTO_SKIP:[Ljava/lang/String;

    array-length v4, v2

    move v9, v11

    :goto_1
    if-ge v9, v4, :cond_4

    aget-object v13, v2, v9

    .line 680
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v5, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 681
    :cond_4
    invoke-static {v0, v5}, Lru/stalker/soc/GameFiles;->writeOverlayManifest(Landroid/content/Context;Ljava/io/File;)V

    .line 682
    invoke-static {v8, v7}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 683
    invoke-static {v5, v12}, Lru/stalker/soc/GameFiles;->restoreUserFiles(Ljava/io/File;Ljava/io/File;)V

    .line 686
    :cond_5
    new-instance v2, Ljava/io/File;

    const-string v4, "user.ltx"

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v7, p2

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "x"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p3

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "vid_mode"

    filled-new-array {v7, v5}, [Ljava/lang/String;

    move-result-object v12

    .line 691
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->fpsLimit(Landroid/content/Context;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "rs_fps_limit"

    filled-new-array {v7, v5}, [Ljava/lang/String;

    move-result-object v13

    .line 692
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->fpsVSync(Landroid/content/Context;)Z

    move-result v5

    const-string v7, "off"

    if-eqz v5, :cond_6

    const-string v5, "on"

    goto :goto_2

    :cond_6
    move-object v5, v7

    :goto_2
    const-string v8, "rs_v_sync"

    filled-new-array {v8, v5}, [Ljava/lang/String;

    move-result-object v14

    const-string v5, "rs_refresh_60hz"

    filled-new-array {v5, v7}, [Ljava/lang/String;

    move-result-object v15

    .line 694
    const-string v5, "launcher"

    const/4 v7, 0x4

    invoke-virtual {v0, v5, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v9, "keep_gfx"

    .line 695
    invoke-interface {v8, v9, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    const-string v9, "0"

    if-eqz v8, :cond_7

    move-object v8, v9

    goto :goto_3

    :cond_7
    const-string v8, "-1"

    :goto_3
    const-string v11, "rs_perf_pressure_force"

    filled-new-array {v11, v8}, [Ljava/lang/String;

    move-result-object v16

    const-string v8, "soc_aim_assist"

    .line 698
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->aimAssistValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v17

    .line 700
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->lookSmooth(Landroid/content/Context;)I

    move-result v8

    int-to-float v8, v8

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v8, v11

    const v11, 0x3f4ccccd    # 0.8f

    mul-float/2addr v8, v11

    invoke-static {v8}, Lru/stalker/soc/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object v8

    const-string v11, "mouse_smooth"

    filled-new-array {v11, v8}, [Ljava/lang/String;

    move-result-object v18

    const-string v8, "wpn_aim_toggle"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v19

    filled-new-array/range {v12 .. v19}, [[Ljava/lang/String;

    move-result-object v8

    .line 686
    invoke-static {v2, v8}, Lru/stalker/soc/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 705
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lru/stalker/soc/GameFiles;->applyGamepad(Landroid/content/Context;Ljava/io/File;)V

    .line 706
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lru/stalker/soc/GameFiles;->applyGraphics(Landroid/content/Context;Ljava/io/File;)V

    .line 708
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lru/stalker/soc/GameSettings;->migrateGamepadY(Landroid/content/Context;Ljava/io/File;)V

    .line 709
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lru/stalker/soc/GameSettings;->migrateSocImage(Landroid/content/Context;Ljava/io/File;)V

    .line 710
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lru/stalker/soc/GameSettings;->applyPending(Landroid/content/Context;Ljava/io/File;)V

    .line 711
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lru/stalker/soc/GameSettings;->migrateSunShadows(Landroid/content/Context;Ljava/io/File;)V

    .line 712
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 713
    invoke-virtual {v0, v5, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/soc/CrashReporter;->gpu(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v5

    .line 712
    invoke-static {v0, v2, v5}, Lru/stalker/soc/GameSettings;->ensureRenderer(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    .line 714
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/soc/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v7

    invoke-static {v2, v7, v8, v3}, Lru/stalker/soc/GameFiles;->limitTextures(Ljava/io/File;JZ)V

    const/4 v0, 0x0

    if-eqz v3, :cond_8

    .line 717
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lru/stalker/soc/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/GameSettings;->nearestPreset(Ljava/util/Map;)I

    move-result v2

    if-gt v2, v10, :cond_8

    .line 718
    invoke-static {v1}, Lru/stalker/soc/GameFiles;->fotoLiteDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    goto :goto_4

    :cond_8
    move-object v2, v0

    .line 719
    :goto_4
    new-instance v4, Ljava/io/File;

    if-eqz v3, :cond_9

    const-string v5, "fsgame_foto.ltx"

    goto :goto_5

    :cond_9
    const-string v5, "fsgame_native.ltx"

    :goto_5
    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v3, :cond_b

    .line 720
    invoke-static {v1}, Lru/stalker/soc/GameFiles;->fotoDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_6
    const-string v2, "openxray_foto"

    invoke-static {v2, v3, v0}, Lru/stalker/soc/GameFiles;->fsgame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_b
    const-string v2, "openxray"

    invoke-static {v2, v0, v0}, Lru/stalker/soc/GameFiles;->fsgame(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 721
    :goto_7
    invoke-static {v1, v0}, Lru/stalker/soc/GameFiles;->withShopPacks(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 722
    invoke-static {v4, v0}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 723
    invoke-static {v4}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-static {v4, v0}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 1115
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1116
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1117
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int p0, v2

    new-array v2, p0, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p0, :cond_1

    sub-int v5, p0, v4

    .line 1119
    invoke-virtual {v0, v2, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_1

    add-int/2addr v4, v5

    goto :goto_0

    .line 1120
    :cond_1
    new-instance p0, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1121
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1116
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return-object v1
.end method

.method private static restoreUserFiles(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1070
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1071
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1072
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/soc/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1073
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lru/stalker/soc/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    .line 1074
    :cond_1
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method static seedFotoSettings(Landroid/content/Context;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    const-string v2, "openxray_foto"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "appdata"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 86
    new-instance v1, Ljava/io/File;

    const-string v2, "user.ltx"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, "openxray"

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "appdata/user.ltx"

    invoke-direct {v2, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 87
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_2

    .line 88
    :cond_0
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 89
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 90
    invoke-static {v1, p1}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    :cond_2
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide p0

    const-wide/32 v2, 0x100000

    div-long/2addr p0, v2

    const-wide/16 v2, 0x1f40

    cmp-long p0, p0, v2

    if-ltz p0, :cond_3

    goto :goto_2

    .line 92
    :cond_3
    invoke-static {v1}, Lru/stalker/soc/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "r__tf_aniso"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const/4 v0, 0x4

    if-nez p0, :cond_4

    goto :goto_1

    .line 94
    :cond_4
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    const/4 p0, 0x2

    if-le v0, p0, :cond_5

    .line 95
    const-string p0, "2"

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [[Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lru/stalker/soc/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method private static setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 918
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 919
    const-string v0, "rs_fullscreen on\nrs_always_active on\nmouse_sens 0.12\n"

    .line 920
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 921
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 922
    :cond_2
    array-length v0, p1

    move v2, v3

    :goto_1
    if-ge v2, v0, :cond_6

    aget-object v4, p1, v2

    move v5, v3

    move v6, v5

    .line 924
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    const-string v8, " "

    const/4 v9, 0x1

    if-ge v5, v7, :cond_4

    .line 925
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    aget-object v10, v4, v3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 926
    aget-object v6, v4, v3

    aget-object v7, v4, v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v6, v9

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    if-nez v6, :cond_5

    .line 930
    aget-object v5, v4, v3

    aget-object v4, v4, v9

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 932
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 933
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 934
    :cond_7
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static stashUnknownContent(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1050
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1051
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1052
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/soc/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1053
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1054
    const-string v2, "sounds/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "textures/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "meshes/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 1056
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "soc/overlay"

    invoke-static {v2, v3, v1}, Lru/stalker/soc/GameFiles;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lru/stalker/soc/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static stashUserFiles(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 16

    move-object/from16 v0, p1

    .line 1007
    const-string v1, "|"

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 1008
    :cond_0
    invoke-static/range {p0 .. p1}, Lru/stalker/soc/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 1009
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1011
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v5, ".overlay_manifest.txt"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v2, :cond_2

    .line 1012
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_3

    .line 1014
    invoke-static/range {p0 .. p2}, Lru/stalker/soc/GameFiles;->stashUnknownContent(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    return-void

    .line 1017
    :cond_3
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1018
    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v5, v2

    const/4 v6, 0x0

    move v7, v6

    :goto_1
    const/4 v8, 0x1

    if-ge v7, v5, :cond_5

    aget-object v9, v2, v7

    .line 1019
    const-string v10, "\\|"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1020
    array-length v10, v9

    const/4 v11, 0x3

    if-eq v10, v11, :cond_4

    goto :goto_2

    .line 1021
    :cond_4
    :try_start_0
    aget-object v10, v9, v6

    aget-object v11, v9, v8

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    const/4 v13, 0x2

    aget-object v9, v9, v13

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    new-array v9, v13, [J

    aput-wide v11, v9, v6

    aput-wide v14, v9, v8

    invoke-interface {v3, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 1023
    :cond_5
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_4

    .line 1024
    :cond_6
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1025
    invoke-static/range {p0 .. p1}, Lru/stalker/soc/GameFiles;->overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 1026
    invoke-virtual {v5, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 1027
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1028
    const-string v5, ""

    invoke-static {v0, v5, v4}, Lru/stalker/soc/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1029
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1030
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1031
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [J

    if-eqz v9, :cond_8

    .line 1033
    :try_start_1
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v10

    aget-wide v12, v9, v6

    cmp-long v10, v10, v12

    if-nez v10, :cond_8

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v10

    aget-wide v12, v9, v8
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    cmp-long v10, v10, v12

    if-nez v10, :cond_8

    goto :goto_3

    :catch_1
    :cond_8
    if-eqz v9, :cond_9

    .line 1035
    const-string v10, "shaders/"

    invoke-virtual {v5, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_3

    :cond_9
    if-eqz v9, :cond_a

    .line 1036
    :try_start_2
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v9, :cond_a

    goto :goto_3

    .line 1037
    :catch_2
    :cond_a
    new-instance v9, Ljava/io/File;

    move-object/from16 v10, p2

    invoke-direct {v9, v10, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7, v9}, Lru/stalker/soc/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_3

    :cond_b
    :goto_4
    return-void
.end method

.method static storageRoot()Ljava/io/File;
    .locals 1

    .line 188
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static tail(Ljava/io/File;I)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_4

    .line 627
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 628
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 629
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 631
    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 632
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 633
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p1, :cond_1

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 635
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 638
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "\n\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 640
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p1

    .line 629
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 636
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 627
    :cond_4
    :goto_3
    const-string p0, "\u041b\u043e\u0433\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442 \u2014 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u043b\u0430\u0441\u044c."

    return-object p0
.end method

.method static totalRam(Landroid/content/Context;)J
    .locals 2

    .line 749
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 750
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 751
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    return-wide v0
.end method

.method static tracedExplanation(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    .line 569
    const-string v0, "zygote"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 571
    const-string p0, "\u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441 Zygote (\u0438\u0437 \u043d\u0435\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u044e\u0442\u0441\u044f \u0432\u0441\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f)"

    goto :goto_0

    :cond_0
    const-string p0, "\u043f\u043e\u0441\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441"

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0427\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434 \u043f\u043e\u0441\u043b\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u043a \u0438\u0433\u0440\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0438 \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u0438\u043b \u0435\u0451. \u0412 \u043e\u0431\u044b\u0447\u043d\u043e\u043c Android \u0442\u0430\u043a \u043d\u0435 \u0431\u044b\u0432\u0430\u0435\u0442 \u2014 \u0442\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442:\n\u2022 \u043f\u0440\u0430\u0432\u0430 \u0441\u0443\u043f\u0435\u0440\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f (Magisk, KernelSU, APatch) \u0441 \u043c\u043e\u0434\u0443\u043b\u044f\u043c\u0438 Zygisk \u0438\u043b\u0438 LSPosed;\n\u2022 \u043c\u043e\u0434\u0443\u043b\u0438 \u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u044e\u0442 \u0441\u0447\u0451\u0442\u0447\u0438\u043a \u043a\u0430\u0434\u0440\u043e\u0432, \u00ab\u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u044e\u0442\u00bb FPS \u0438\u043b\u0438 \u00ab\u0443\u0441\u043a\u043e\u0440\u044f\u044e\u0442\u00bb \u0438\u0433\u0440\u044b.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c:\n1. \u0414\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0438\u0433\u0440\u0443 \u0432 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f: DenyList \u0432 Magisk \u0438\u043b\u0438 \u00ab\u0438\u0441\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0434\u0443\u043b\u0438\u00bb \u0432 KernelSU/APatch \u2014 \u043f\u0430\u043a\u0435\u0442 ru.stalker.soc (\u0438\u0433\u0440\u0430 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0435 ru.stalker.soc:game).\n2. \u0418\u043b\u0438 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0442\u0430\u043a\u0438\u0435 \u043c\u043e\u0434\u0443\u043b\u0438, \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u0441\u043d\u043e\u0432\u0430.\n\n\u0418\u0433\u0440\u0430 \u043d\u0430 \u0442\u0430\u043a\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0441\u0430\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u043d\u0435 \u0432\u0438\u0441\u0435\u0442\u044c \u043d\u0430 \u0437\u0430\u0441\u0442\u044b\u0432\u0448\u0435\u043c \u044d\u043a\u0440\u0430\u043d\u0435."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static tracedNote(Ljava/io/File;J)Ljava/lang/String;
    .locals 6

    .line 560
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    const-string v1, "hang.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 561
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    const-wide/16 v4, 0x7d0

    sub-long/2addr p1, v4

    cmp-long p0, v2, p1

    if-gez p0, :cond_0

    goto :goto_0

    .line 562
    :cond_0
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 563
    const-string p1, "OpenXRay TRACED"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v1
.end method

.method static withShopPacks(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_3

    .line 1199
    new-instance v0, Ljava/io/File;

    const-string v1, "db/mobile_mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 1200
    :cond_0
    const-string p0, "\n$arch_dir"

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0xa

    add-int/lit8 p0, p0, 0x1

    .line 1202
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-gez p0, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 p0, p0, 0x1

    const/4 v0, 0x0

    .line 1205
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$arch_dir_mobile_mods$  = true|  false| $fs_root$|            db\\mobile_mods\\\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    return-object p1
.end method

.method static writeOverlayManifest(Landroid/content/Context;Ljava/io/File;)V
    .locals 8

    .line 471
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 472
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/soc/GameFiles;->manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 473
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 477
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, ".overlay_manifest.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 478
    :catch_0
    :try_start_2
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 479
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 480
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v2, 0x0

    .line 481
    const-string v3, "\n"

    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v1, v5

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_0

    invoke-virtual {p1, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 482
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {p1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 483
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 484
    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 485
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    return-void
.end method

.method static writeText(Ljava/io/File;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1127
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1128
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1131
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1132
    :try_start_1
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1133
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1134
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1135
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    array-length v4, p1

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    array-length v4, p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    const/4 v1, 0x1

    .line 1138
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1139
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 1131
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    .line 1138
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1139
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1140
    :cond_1
    throw p0

    .line 1138
    :catch_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    :goto_2
    if-eqz v1, :cond_3

    goto :goto_3

    .line 1142
    :cond_3
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1143
    :try_start_5
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1144
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1145
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :goto_3
    return-void

    :catchall_3
    move-exception p0

    .line 1142
    :try_start_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method
