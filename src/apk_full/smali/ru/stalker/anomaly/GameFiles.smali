.class final Lru/stalker/anomaly/GameFiles;
.super Ljava/lang/Object;
.source "GameFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/GameFiles$Progress;
    }
.end annotation


# static fields
.field static final ALL_ARCHIVES:[[Ljava/lang/String;

.field static final DM_MAPS:[[Ljava/lang/String;

.field static final FOREIGN_LEVELS_DB0:J = 0x6400000L

.field static final FPS_DEFAULT:I = 0x4

.field static final FPS_LIMITS:[I

.field static final FPS_NAMES:[Ljava/lang/String;

.field static final FSGAME:Ljava/lang/String; = "fsgame.ltx"

.field static final FULL_ARCHIVES:I

.field private static final GFX:[[[Ljava/lang/String;

.field static final GFX_DEFAULT:I = 0x2

.field static final GFX_NAMES:[Ljava/lang/String;

.field static final LOOK_SMOOTH_DEFAULT:I = 0x32

.field static final MODS_KEEP:Ljava/lang/String; = ".mods_keep"

.field static final MP_LIMITED:[[Ljava/lang/String;

.field static final MP_TYPES:[[Ljava/lang/String;

.field static final OWN_DIR:Ljava/lang/String; = "openxray"

.field static final PREF_FPS:Ljava/lang/String; = "fps_idx"

.field static final PREF_GFX:Ljava/lang/String; = "gfx_idx"

.field static final PREF_GFX_APPLIED:Ljava/lang/String; = "gfx_applied"

.field static final PREF_GPU_OOM_BUMP:Ljava/lang/String; = "gpu_oom_bump"

.field static final PREF_KEEP_GFX:Ljava/lang/String; = "keep_gfx"

.field static final PREF_LANG:Ljava/lang/String; = "game_lang"

.field static final PREF_LANG_WRITTEN:Ljava/lang/String; = "game_lang_written"

.field static final PREF_LOOK_SMOOTH:Ljava/lang/String; = "look_smooth"

.field static final PREF_TEX_CAP_KILLS:Ljava/lang/String; = "tex_cap_kills"

.field static final PREF_TEX_OVER_CAP:Ljava/lang/String; = "tex_over_cap"

.field static final REQUIRED:[[Ljava/lang/String;

.field static final SETTINGS_FILES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final SHARED_MANIFEST:Ljava/lang/String; = ".overlay_manifest.txt"

.field static final SP_ARENAS_RE:Ljava/lang/String; = "zaton|l02_garbage"

.field static final TRACED_TITLE:Ljava/lang/String; = "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

.field static volatile arenaLaunch:Z

.field private static final placementFixed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 54

    .line 25
    const-string v0, "files.db0"

    const-string v1, "db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "configs.db0"

    const-string v10, "db/configs"

    filled-new-array {v10, v0}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "scripts.db0"

    filled-new-array {v10, v0}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "spawns.db0"

    filled-new-array {v10, v0}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "db/levels"

    const-string v6, "levels.db0"

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "db/meshes"

    const-string v7, "meshes.db0"

    filled-new-array {v0, v7}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "db/sounds"

    const-string v8, "sounds.db0"

    filled-new-array {v0, v8}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "db/textures"

    const-string v9, "textures.db0"

    filled-new-array {v0, v9}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array/range {v2 .. v9}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->REQUIRED:[[Ljava/lang/String;

    .line 30
    array-length v0, v0

    sput v0, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    .line 37
    const-string v0, "ai.db0 configs.db0 scripts.db0 spawns.db0"

    filled-new-array {v10, v0}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "files.db0 shaders.db0"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "db/levels"

    const-string v1, "levels.db0 level_jupiter.db0 level_jupiter_underground.db0 level_k00_marsh.db0 level_k01_darkscape.db0 level_k02_trucks_cemetery.db0 level_l01_escape.db0 level_l02_garbage.db0 level_l03u_agr_underground.db0 level_l03_agroprom.db0 level_l04u_labx18.db0 level_l04_darkvalley.db0 level_l05_bar.db0 level_l06_rostok.db0 level_l07_military.db0 level_l08u_brainlab.db0 level_l08_yantar.db0 level_l09_deadcity.db0 level_l10u_bunker.db0 level_l10_limansk.db0 level_l10_radar.db0 level_l10_red_forest.db0 level_l11_hospital.db0 level_l11_pripyat.db0 level_l12u_control_monolith.db0 level_l12u_sarcofag.db0 level_l12_stancia.db0 level_l12_stancia_2.db0 level_l13u_warlab.db0 level_l13_generators.db0 level_labx8.db0 level_pripyat.db0 level_y04_pole.db0 level_zaton.db0"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "db/meshes"

    const-string v1, "anims.db0 meshes.db0 meshes_actors.db0 meshes_dynamics.db0 meshes_weapons.db0"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "db/sounds"

    const-string v1, "sounds.db0 sounds_ambient.db0 sounds_music.db0 sounds_voices.db0"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "db/textures"

    const-string v1, "textures.db0 textures.db1 textures.db2 textures.db3 textures.db4 textures_actors.db0 textures_actors.db1 textures_concrete.db0 textures_concrete.db1 textures_detail.db0 textures_metal.db0 textures_metal.db1 textures_sky.db0 textures_stone.db0 textures_ui.db0 textures_weapons.db0 textures_weapons.db1 textures_weapons.db2"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->ALL_ARCHIVES:[[Ljava/lang/String;

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/16 v2, 0x1e

    const/16 v3, 0x2d

    const/16 v4, 0x3c

    .line 72
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->FPS_LIMITS:[I

    .line 73
    const-string v0, "\u042d\u043a\u0440\u0430\u043d"

    const-string v1, "\u0410\u0432\u0442\u043e"

    const-string v2, "30"

    const-string v3, "45"

    const-string v4, "60"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->FPS_NAMES:[Ljava/lang/String;

    .line 83
    const-string v0, "\u0411\u0430\u043b\u0430\u043d\u0441"

    const-string v1, "\u0412\u044b\u0441\u043e\u043a\u043e"

    const-string v2, "\u042d\u043a\u043e\u043d\u043e\u043c\u043d\u043e"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->GFX_NAMES:[Ljava/lang/String;

    .line 91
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

    move-object/from16 v19, v10

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v10

    move-object/from16 v20, v0

    const-string v0, "r2_soft_water"

    move-object/from16 v21, v11

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v11

    move-object/from16 v22, v0

    const-string v0, "r2_soft_particles"

    move-object/from16 v23, v12

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v12

    move-object/from16 v24, v2

    const-string v2, "1024"

    move-object/from16 v25, v0

    const-string v0, "r2_smap_size"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v26, v0

    const-string v0, "r2_sun_quality"

    move-object/from16 v27, v1

    const-string v1, "st_opt_low"

    move-object/from16 v28, v14

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    move-object/from16 v29, v2

    const-string v2, "2"

    move-object/from16 v30, v0

    const-string v0, "r__tf_aniso"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v31, v2

    const-string v2, "0.8"

    move-object/from16 v32, v0

    const-string v0, "r__detail_density"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v33, v0

    move-object/from16 v34, v6

    move-object v0, v13

    move-object/from16 v35, v15

    move-object/from16 v36, v19

    move-object/from16 v6, v21

    move-object/from16 v37, v23

    move-object/from16 v38, v28

    move-object/from16 v13, v29

    move-object/from16 v15, v31

    move-object/from16 v19, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v2

    move-object/from16 v2, v24

    filled-new-array/range {v2 .. v16}, [[Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v17

    move-object/from16 v4, v27

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v39

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v40

    move-object/from16 v4, v34

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v41

    move-object/from16 v15, v35

    filled-new-array {v15, v4}, [Ljava/lang/String;

    move-result-object v42

    move-object/from16 v5, v36

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v43

    move-object/from16 v6, v37

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v44

    move-object/from16 v8, v19

    move-object/from16 v7, v38

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v45

    move-object/from16 v9, v18

    filled-new-array {v9, v4}, [Ljava/lang/String;

    move-result-object v46

    move-object/from16 v10, v20

    filled-new-array {v10, v4}, [Ljava/lang/String;

    move-result-object v47

    const-string v11, "on"

    move-object/from16 v12, v22

    filled-new-array {v12, v11}, [Ljava/lang/String;

    move-result-object v48

    move-object/from16 v13, v25

    filled-new-array {v13, v11}, [Ljava/lang/String;

    move-result-object v49

    const-string v14, "1536"

    move-object/from16 v16, v2

    move-object/from16 v2, v26

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v50

    move-object/from16 v14, v30

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v51

    const-string v8, "4"

    move-object/from16 v14, v32

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v52

    const-string v8, "0.6"

    move-object/from16 v14, v33

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v53

    filled-new-array/range {v39 .. v53}, [[Ljava/lang/String;

    move-result-object v8

    move-object/from16 v17, v8

    const-string v8, "st_opt_high"

    filled-new-array {v3, v8}, [Ljava/lang/String;

    move-result-object v33

    const-string v3, "st_opt_medium"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v34

    filled-new-array {v1, v11}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array {v15, v11}, [Ljava/lang/String;

    move-result-object v36

    filled-new-array {v5, v11}, [Ljava/lang/String;

    move-result-object v37

    filled-new-array {v6, v11}, [Ljava/lang/String;

    move-result-object v38

    const-string v0, "st_opt_high"

    filled-new-array {v7, v0}, [Ljava/lang/String;

    move-result-object v39

    filled-new-array {v9, v11}, [Ljava/lang/String;

    move-result-object v40

    filled-new-array {v10, v4}, [Ljava/lang/String;

    move-result-object v41

    filled-new-array {v12, v11}, [Ljava/lang/String;

    move-result-object v42

    filled-new-array {v13, v11}, [Ljava/lang/String;

    move-result-object v43

    const-string v0, "2048"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v44

    const-string v0, "st_opt_medium"

    move-object/from16 v1, v30

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v45

    const-string v0, "4"

    move-object/from16 v1, v32

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v46

    const-string v0, "0.3"

    filled-new-array {v14, v0}, [Ljava/lang/String;

    move-result-object v47

    filled-new-array/range {v33 .. v47}, [[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    filled-new-array {v1, v2, v0}, [[[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->GFX:[[[Ljava/lang/String;

    .line 374
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->placementFixed:Ljava/util/Set;

    .line 611
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "configs/localization.ltx"

    const-string v2, "configs/axr_options.ltx"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lru/stalker/anomaly/GameFiles;->SETTINGS_FILES:Ljava/util/Set;

    .line 1394
    const-string v0, "zaton"

    const-string v1, "\u0417\u0430\u0442\u043e\u043d \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "l02_garbage"

    const-string v1, "\u0421\u0432\u0430\u043b\u043a\u0430 \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "mp_pool"

    const-string v1, "\u0411\u0430\u0441\u0441\u0435\u0439\u043d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mp_bath"

    const-string v1, "\u0411\u0430\u043d\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "mp_workshop"

    const-string v1, "\u0426\u0435\u0445"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "mp_close_combat"

    const-string v1, "\u0411\u043b\u0438\u0436\u043d\u0438\u0439 \u0431\u043e\u0439"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "mp_sport_center"

    const-string v1, "\u0421\u043f\u043e\u0440\u0442\u043a\u043e\u043c\u043f\u043b\u0435\u043a\u0441"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "mp_darkvalley"

    const-string v1, "\u0422\u0451\u043c\u043d\u0430\u044f \u0434\u043e\u043b\u0438\u043d\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "mp_agroprom"

    const-string v1, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "mp_lost_village"

    const-string v1, "\u0417\u0430\u0431\u0440\u043e\u0448\u0435\u043d\u043d\u0430\u044f \u0434\u0435\u0440\u0435\u0432\u043d\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "mp_factory"

    const-string v1, "\u0417\u0430\u0432\u043e\u0434"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "mp_atp"

    const-string v1, "\u0410\u0422\u041f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "mp_garbage"

    const-string v1, "\u0421\u0432\u0430\u043b\u043a\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "mp_firestation"

    const-string v1, "\u041f\u043e\u0436\u0430\u0440\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "mp_training_camp"

    const-string v1, "\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043e\u0447\u043d\u044b\u0439 \u043b\u0430\u0433\u0435\u0440\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "mp_rembasa"

    const-string v1, "\u0420\u0435\u043c\u0431\u0430\u0437\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "mp_pripyat"

    const-string v1, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "mp_limansk"

    const-string v1, "\u041b\u0438\u043c\u0430\u043d\u0441\u043a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "mp_military1"

    const-string v1, "\u0410\u0440\u043c\u0435\u0439\u0441\u043a\u0438\u0435 \u0441\u043a\u043b\u0430\u0434\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "mp_railroad"

    const-string v1, "\u0416\u0435\u043b\u0435\u0437\u043d\u0430\u044f \u0434\u043e\u0440\u043e\u0433\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "mp_rostok"

    const-string v1, "\u0420\u043e\u0441\u0442\u043e\u043a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "mp_autostation"

    const-string v1, "\u0410\u0432\u0442\u043e\u0441\u0442\u0430\u043d\u0446\u0438\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v23

    filled-new-array/range {v2 .. v23}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    .line 1405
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

    const-string v3, "cta"

    const-string v4, "\u0417\u0430\u0445\u0432\u0430\u0442 \u0430\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u0430"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    .line 1410
    const-string v0, "zaton"

    const-string v1, "dm,tdm"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "l02_garbage"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "mp_pool"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mp_firestation"

    const-string v1, "dm,tdm,cta"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "mp_rembasa"

    const-string v1, "dm,tdm,ah"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "mp_sport_center"

    const-string v1, "dm,tdm,ah"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameFiles;->MP_LIMITED:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static aimAssistValue(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 1011
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1012
    invoke-static {p0}, Lru/stalker/anomaly/AimSettings;->assistOn(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lru/stalker/anomaly/AimSettings;->assistStrength(Landroid/content/SharedPreferences;)F

    move-result p0

    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "0"

    return-object p0
.end method

.method private static apkStamp(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 1184
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 1185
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

    .line 1187
    :catch_0
    const-string p0, "unknown"

    return-object p0
.end method

.method static applyGamepad(Landroid/content/Context;Ljava/io/File;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1062
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    move-object/from16 v2, p0

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1065
    const-string v1, "gpad_slot_mig"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 1066
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x0

    .line 1067
    const-string v5, "gpad_wpn_next"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1068
    const-string v6, "gpad_next_slot"

    invoke-interface {v1, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1069
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1073
    :cond_1
    invoke-static/range {p1 .. p1}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 1074
    const-string v1, ""

    .line 1075
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1076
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

    .line 1077
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 1078
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_3

    move-object/from16 v17, v1

    move/from16 p0, v2

    goto :goto_4

    .line 1080
    :cond_3
    sget-object v14, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v15, v14

    move/from16 p0, v2

    :goto_1
    if-ge v2, v15, :cond_6

    aget-object v16, v14, v2

    .line 1081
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

    .line 1082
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

    .line 1083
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

    .line 1085
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1086
    sget-object v2, Lru/stalker/anomaly/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v2

    move/from16 v5, p0

    :goto_5
    if-ge v5, v4, :cond_d

    aget-object v6, v2, v5

    .line 1087
    invoke-static {v0, v6}, Lru/stalker/anomaly/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1088
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_b

    invoke-interface {v1, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1089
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

    .line 1093
    :cond_d
    const-string v0, "gpSTART"

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1094
    :cond_e
    const-string v0, "gpLEFT_STICK"

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1095
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1096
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

    .line 1097
    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static applyGraphics(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 974
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 975
    const-string v2, "gfx_v2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 976
    :cond_0
    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/GameFiles;->applyLegacyGraphics(Landroid/content/Context;Ljava/io/File;Landroid/content/SharedPreferences;)V

    .line 977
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

    .line 981
    sget-object p0, Lru/stalker/anomaly/GameFiles;->GFX:[[[Ljava/lang/String;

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

    .line 982
    const-string v5, "gfx_applied"

    const/4 v6, -0x1

    invoke-interface {p2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 983
    invoke-interface {p2, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    .line 984
    const-string v8, "gfx_fix_first"

    if-ne v7, v6, :cond_0

    .line 987
    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 988
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 991
    :cond_0
    invoke-interface {p2, v8, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_2

    if-eqz v2, :cond_1

    if-eq v0, v3, :cond_1

    .line 993
    aget-object v2, p0, v0

    invoke-static {p1, v2}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 994
    :cond_1
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 996
    :cond_2
    const-string v2, "gfx_fix_aniso"

    invoke-interface {p2, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_4

    .line 998
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 999
    const-string v4, "r__tf_aniso 8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "r__tf_aniso 4"

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 1000
    :cond_3
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    if-ne v7, v0, :cond_5

    return-void

    .line 1003
    :cond_5
    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 1004
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static archiveCount(Ljava/io/File;)I
    .locals 1

    if-eqz p0, :cond_1

    .line 334
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 335
    :cond_0
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->countRequired(Ljava/io/File;)I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static archiveProblem(Ljava/io/File;)Ljava/lang/String;
    .locals 22

    .line 266
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 267
    const-string v0, "\u043f\u0443\u0441\u0442\u043e\u0439 \u0444\u0430\u0439\u043b"

    return-object v0

    .line 268
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x8

    .line 271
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

    .line 274
    :cond_1
    invoke-virtual {v2, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 275
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 276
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

    .line 277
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

    .line 282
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

    .line 273
    :cond_4
    :goto_2
    const-string v0, "\u043d\u0435 \u043f\u043e\u0445\u043e\u0436 \u043d\u0430 \u0430\u0440\u0445\u0438\u0432 \u0438\u0433\u0440\u044b"

    goto :goto_3

    :cond_5
    move/from16 v19, v8

    if-eqz v19, :cond_6

    const/4 v0, 0x0

    goto :goto_3

    .line 285
    :cond_6
    const-string v0, "\u043d\u0435\u0442 \u0441\u043f\u0438\u0441\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u2014 \u044d\u0442\u043e \u043d\u0435 \u0430\u0440\u0445\u0438\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 286
    :goto_3
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 268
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

    .line 287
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

    .line 1306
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

    .line 1308
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return p1

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static bindAnomalyKeys(Ljava/io/File;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1158
    invoke-static/range {p0 .. p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 1159
    const-string v1, "custom19"

    const-string v2, "kNUMPAD6"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v3

    const-string v1, "custom18"

    const-string v2, "kNUMPAD7"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v4

    const-string v1, "custom20"

    const-string v2, "kNUMPAD8"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    const-string v1, "custom13"

    const-string v2, "kNUMPAD9"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v6

    const-string v1, "freelook"

    const-string v2, "kF8"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "cam_zoom_in"

    const-string v9, "kT"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "quick_use_1"

    const-string v10, "kF1"

    filled-new-array {v9, v10}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "quick_use_2"

    const-string v11, "kF2"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "quick_use_3"

    const-string v12, "kF3"

    filled-new-array {v11, v12}, [Ljava/lang/String;

    move-result-object v11

    const-string v12, "quick_use_4"

    const-string v13, "kF4"

    filled-new-array {v12, v13}, [Ljava/lang/String;

    move-result-object v12

    const-string v13, "custom6"

    const-string v14, "kNUMPAD0"

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "custom1"

    const-string v15, "kNUMPAD1"

    filled-new-array {v14, v15}, [Ljava/lang/String;

    move-result-object v14

    const-string v15, "custom2"

    move-object/from16 v16, v3

    const-string v3, "kNUMPAD2"

    filled-new-array {v15, v3}, [Ljava/lang/String;

    move-result-object v15

    const-string v3, "custom4"

    move-object/from16 v17, v4

    const-string v4, "kNUMPAD4"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "custom5"

    move-object/from16 v18, v3

    const-string v3, "kNUMPAD5"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v17

    move-object/from16 v17, v3

    move-object/from16 v3, v16

    move-object/from16 v16, v18

    filled-new-array/range {v3 .. v17}, [[Ljava/lang/String;

    move-result-object v3

    .line 1162
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1164
    const-string v5, "bind_sec freelook"

    if-eqz v0, :cond_0

    const-string v6, "\nbind_sec freelook kNUMPAD5"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    filled-new-array {v5, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v2, 0x0

    move v6, v2

    :goto_0
    const/16 v7, 0xf

    if-ge v6, v7, :cond_4

    .line 1165
    aget-object v7, v3, v6

    if-eqz v0, :cond_1

    .line 1167
    aget-object v8, v7, v2

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\nbind "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " k"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    aget-object v9, v7, v2

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\nbind_sec "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    aget-object v9, v7, v2

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "bind "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1168
    invoke-virtual {v0, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_1

    .line 1169
    :cond_1
    aget-object v8, v7, v2

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    aget-object v8, v8, v2

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 1170
    :cond_2
    aget-object v8, v7, v2

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "bind_sec "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    aget-object v7, v7, v9

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 1172
    :cond_4
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    new-array v0, v2, [[Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method static checkArchives(Ljava/io/File;)Ljava/lang/String;
    .locals 25

    move-object/from16 v0, p0

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 150
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 151
    sget-object v4, Lru/stalker/anomaly/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v5, v4

    const/4 v7, 0x0

    :goto_0
    const-string v8, ""

    const-string v9, ", "

    const-string v10, ": "

    const-string v11, "\u2014 "

    const/16 v12, 0xa

    const/16 v13, 0x2f

    if-ge v7, v5, :cond_3

    aget-object v15, v4, v7

    const/16 v16, 0x0

    .line 152
    aget-object v6, v15, v16

    invoke-static {v0, v6}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const/16 v17, 0x1

    aget-object v14, v15, v17

    invoke-static {v6, v14}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_1

    .line 154
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-nez v6, :cond_0

    goto :goto_1

    :cond_0
    move-object v8, v9

    :goto_1
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v15, v16

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v6, v15, v17

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 157
    :cond_1
    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 158
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v15, v16

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    const/16 v16, 0x0

    const/16 v17, 0x1

    .line 160
    const-string v4, "db"

    invoke-static {v0, v4}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_4

    const/4 v4, 0x0

    goto :goto_3

    .line 161
    :cond_4
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    :goto_3
    if-eqz v4, :cond_12

    .line 162
    array-length v6, v4

    move/from16 v7, v16

    :goto_4
    if-ge v7, v6, :cond_12

    aget-object v14, v4, v7

    .line 163
    invoke-virtual {v14}, Ljava/io/File;->isDirectory()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-virtual {v14}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v15

    const/16 v18, 0x0

    goto :goto_5

    :cond_5
    move/from16 v15, v17

    const/16 v18, 0x0

    new-array v5, v15, [Ljava/io/File;

    aput-object v14, v5, v16

    move-object v15, v5

    :goto_5
    if-nez v15, :cond_6

    move-object/from16 v20, v4

    move v4, v13

    :goto_6
    move-object/from16 v24, v3

    const/16 v17, 0x1

    goto/16 :goto_f

    .line 165
    :cond_6
    array-length v5, v15

    move/from16 v13, v16

    :goto_7
    if-ge v13, v5, :cond_11

    aget-object v19, v15, v13

    .line 166
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 167
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_10

    const-string v12, ".*\\.db[0-9a-z]?$"

    invoke-virtual {v0, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_7

    goto/16 :goto_c

    .line 170
    :cond_7
    const-string v12, ".download_"

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 171
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v12

    move-object/from16 v20, v4

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    move/from16 v21, v5

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v12, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 172
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_9

    .line 173
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->deleteOnExit()V

    :cond_8
    :goto_8
    move-object/from16 v24, v3

    goto/16 :goto_d

    .line 175
    :cond_9
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-nez v4, :cond_a

    move-object v4, v8

    goto :goto_9

    :cond_a
    move-object v4, v9

    :goto_9
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_b
    move-object/from16 v20, v4

    move/from16 v21, v5

    .line 180
    sget-object v0, Lru/stalker/anomaly/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v4, v0

    move/from16 v5, v16

    move v12, v5

    :goto_a
    if-ge v12, v4, :cond_d

    aget-object v22, v0, v12

    move-object/from16 v23, v0

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v24, v3

    const/16 v17, 0x1

    aget-object v3, v22, v17

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    move/from16 v5, v17

    :cond_c
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, v23

    move-object/from16 v3, v24

    goto :goto_a

    :cond_d
    move-object/from16 v24, v3

    const/16 v17, 0x1

    if-eqz v5, :cond_e

    goto :goto_b

    .line 182
    :cond_e
    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 183
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2f

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e

    :cond_f
    :goto_b
    const/16 v4, 0x2f

    goto :goto_e

    :cond_10
    :goto_c
    move-object/from16 v24, v3

    move-object/from16 v20, v4

    move/from16 v21, v5

    :goto_d
    const/16 v4, 0x2f

    const/16 v17, 0x1

    :goto_e
    add-int/lit8 v13, v13, 0x1

    const/16 v12, 0xa

    move-object/from16 v0, p0

    move-object/from16 v4, v20

    move/from16 v5, v21

    move-object/from16 v3, v24

    goto/16 :goto_7

    :cond_11
    move-object/from16 v20, v4

    const/16 v4, 0x2f

    goto/16 :goto_6

    :goto_f
    add-int/lit8 v7, v7, 0x1

    const/16 v12, 0xa

    move-object/from16 v0, p0

    move v13, v4

    move-object/from16 v4, v20

    move-object/from16 v3, v24

    goto/16 :goto_4

    :cond_12
    move-object/from16 v24, v3

    const/16 v18, 0x0

    .line 186
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_14

    .line 187
    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_13

    return-object v18

    .line 188
    :cond_13
    invoke-static/range {v24 .. v24}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0435\u043d\u0430: \u043d\u0435 \u0434\u043e\u043a\u0430\u0447\u0430\u043d\u044b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".\n\n\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u00ab\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b\u00bb \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437 \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 191
    :cond_14
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0421 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b \u0447\u0442\u043e-\u0442\u043e \u043d\u0435 \u0442\u0430\u043a, \u0441 \u043d\u0438\u043c\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_15

    const-string v3, "\u041d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    :cond_15
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 194
    :cond_16
    const-string v1, "\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 db \u0438 \u0444\u0430\u0439\u043b fsgame.ltx \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3 \u0432 \u043f\u0430\u043f\u043a\u0443 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ". \u0421\u0431\u043e\u0440\u043a\u0438 \u0438 \u00ab\u043a\u044d\u0448\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0447\u0430\u0441\u0442\u043e \u0431\u044b\u0432\u0430\u044e\u0442 \u043e\u0431\u0440\u0435\u0437\u0430\u043d\u044b \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0434\u0435\u043b\u0430\u043d\u044b \u2014 \u0441 \u043d\u0438\u043c\u0438 \u043f\u043e\u0440\u0442 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442."

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static checkMixed(Ljava/io/File;[Z)Ljava/lang/String;
    .locals 13

    .line 207
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 210
    const-string v1, "db"

    invoke-static {p0, v1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move-object v4, v3

    goto :goto_0

    .line 211
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    :goto_0
    if-eqz v2, :cond_1

    .line 212
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 v1, 0x0

    if-eqz v4, :cond_3

    .line 213
    array-length v2, v4

    move v5, v1

    :goto_1
    if-ge v5, v2, :cond_3

    aget-object v6, v4, v5

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "db/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 214
    :cond_3
    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 215
    array-length v2, v0

    move v4, v1

    :goto_2
    if-ge v4, v2, :cond_b

    aget-object v5, v0, v4

    .line 216
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    move-object v6, p0

    goto :goto_3

    :cond_4
    invoke-static {p0, v5}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    :goto_3
    if-nez v6, :cond_5

    move-object v6, v3

    goto :goto_4

    .line 217
    :cond_5
    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    :goto_4
    if-nez v6, :cond_6

    goto :goto_8

    .line 219
    :cond_6
    array-length v7, v6

    move v8, v1

    :goto_5
    if-ge v8, v7, :cond_a

    aget-object v9, v6, v8

    .line 220
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 221
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_9

    const-string v11, ".*\\.x?db[0-9a-z]?$"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_7

    goto :goto_7

    .line 222
    :cond_7
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    if-eqz v11, :cond_8

    goto :goto_6

    :cond_8
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 223
    :goto_6
    const-string v11, ".*\\(\\d+\\).*"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {p1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_a
    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 226
    :cond_b
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    return-object v3

    .line 227
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0435\u0436\u0430\u0442 \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b. \u0414\u0432\u0438\u0436\u043e\u043a \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0432\u0441\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u043f\u0430\u043f\u043a\u0438 \u043f\u043e\u0434\u0440\u044f\u0434, \u043e\u043d\u0438 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u0434\u0440\u0443\u0433 \u0434\u0440\u0443\u0433\u0430 \u2014 \u0438\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0430\u0435\u0442 \u043f\u0440\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0435 \u0438\u043b\u0438 \u043f\u043e\u0441\u0440\u0435\u0434\u0438 \u0438\u0433\u0440\u044b.\n\n\u041f\u043e\u0432\u0442\u043e\u0440\u043d\u044b\u0435 \u043a\u043e\u043f\u0438\u0438 \u2014 \u00ab(1)\u00bb, \u00ab(2)\u00bb \u043a \u0438\u043c\u0435\u043d\u0438 \u0434\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u0442 \u0431\u0440\u0430\u0443\u0437\u0435\u0440 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u043e\u0432\u044b\u0439 \u043c\u0435\u043d\u0435\u0434\u0436\u0435\u0440 \u043f\u0440\u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u043e\u043c \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0438:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 230
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->lines(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0434\u0430\u043b\u0438\u0442\u0435 \u0438\u0437 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u043f\u043e\u0432\u0442\u043e\u0440\u044b \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 db \u0438 \u0444\u0430\u0439\u043b fsgame.ltx \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b \u0432 \u043d\u043e\u0432\u0443\u044e \u043f\u0443\u0441\u0442\u0443\u044e \u043f\u0430\u043f\u043a\u0443 \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435."

    .line 232
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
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

    .line 1210
    new-array v1, v0, [B

    .line 1212
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/high16 v2, 0x10000

    .line 1213
    :try_start_1
    new-array v2, v2, [B

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move v6, v5

    .line 1215
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_1

    if-ge v6, v0, :cond_0

    rsub-int/lit8 v8, v6, 0x40

    .line 1217
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 1218
    invoke-static {v2, v5, v1, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v6, v8

    .line 1221
    :cond_0
    invoke-virtual {p1, v2, v5, v7}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v7, v7

    add-long/2addr v3, v7

    goto :goto_0

    .line 1224
    :cond_1
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1225
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1226
    :catch_0
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1227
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

    .line 1229
    :cond_4
    new-array p0, v6, [B

    .line 1230
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move p2, v5

    :goto_1
    if-ge p2, v6, :cond_5

    sub-int v0, v6, p2

    .line 1232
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

    .line 1230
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

    .line 1234
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return v5

    :cond_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 1236
    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :catchall_2
    move-exception p2

    .line 1212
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

.method private static countRequired(Ljava/io/File;)I
    .locals 9

    .line 349
    sget-object v0, Lru/stalker/anomaly/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v5, v0, v3

    .line 350
    aget-object v6, v5, v2

    invoke-static {p0, v6}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v8, v5, v7

    invoke-static {v6, v8}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_0

    goto :goto_1

    .line 353
    :cond_0
    aget-object v5, v5, v7

    const-string v7, "levels.db0"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x6400000

    cmp-long v5, v5, v7

    if-lez v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v4
.end method

.method static crashFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 675
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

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

    .line 565
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v1, 0x10000

    .line 566
    new-array v1, v1, [B

    .line 567
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 569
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

    .line 570
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 571
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    return-wide v0

    :catchall_0
    move-exception p0

    .line 567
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

    .line 1348
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1349
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1350
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1352
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method static dmMapExists(Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    .line 1440
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "db/levels/level_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".db0"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    if-eqz p0, :cond_2

    .line 1441
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, "mp"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".db"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method static dmMapName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1454
    sget-object v0, Lru/stalker/anomaly/GameFiles;->DM_MAPS:[[Ljava/lang/String;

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

.method private static extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/anomaly/GameFiles$Progress;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1192
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1193
    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_1

    .line 1203
    :cond_0
    invoke-static {p2}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 1204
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

    invoke-static {p0, v4, v5, p3, p4}, Lru/stalker/anomaly/GameFiles;->extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/anomaly/GameFiles$Progress;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1194
    :cond_1
    :goto_1
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 1198
    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/GameFiles;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/GameFiles;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    .line 1199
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

    .line 1200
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

    invoke-interface {p4, p0}, Lru/stalker/anomaly/GameFiles$Progress;->onProgress(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method static fatalAt(Ljava/lang/String;)I
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 746
    :cond_0
    const-string v0, "FATAL ERROR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    return v0

    .line 747
    :cond_1
    const-string v0, "FATAL EXIT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static findAnywhere(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-gez p2, :cond_0

    goto :goto_3

    .line 317
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    .line 319
    :cond_1
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 320
    :cond_3
    array-length v1, p0

    :goto_1
    if-ge v2, v1, :cond_6

    aget-object v3, p0, v2

    .line 321
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v4, p2, -0x1

    .line 322
    invoke-static {v3, p1, v4}, Lru/stalker/anomaly/GameFiles;->findAnywhere(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_5

    return-object v3

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    return-object v0
.end method

.method static findBaseArchive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 2

    const/16 v0, 0x2f

    .line 261
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 262
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    const/16 v0, 0x2f

    .line 244
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 245
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    move-object p0, v0

    goto :goto_0

    .line 246
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_2

    return-object v0

    .line 248
    :cond_2
    array-length v2, p0

    :goto_1
    if-ge v1, v2, :cond_4

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-object v3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-object v0
.end method

.method static findGameDir(Landroid/content/Context;Z)Ljava/io/File;
    .locals 18

    move-object/from16 v0, p0

    .line 438
    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    .line 439
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 440
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 442
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const-string v4, "mounted"

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-lt v1, v3, :cond_2

    .line 443
    const-class v1, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    if-eqz v0, :cond_6

    .line 444
    invoke-virtual {v0}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/storage/StorageVolume;

    .line 445
    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->isRemovable()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 446
    :cond_1
    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->getDirectory()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 447
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 451
    :cond_2
    invoke-virtual {v0, v5}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    move v3, v6

    :goto_1
    if-ge v3, v1, :cond_6

    aget-object v7, v0, v3

    if-nez v7, :cond_3

    goto :goto_2

    .line 454
    :cond_3
    :try_start_0
    invoke-static {v7}, Landroid/os/Environment;->isExternalStorageRemovable(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 455
    invoke-static {v7}, Landroid/os/Environment;->getExternalStorageState(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_2

    .line 456
    :cond_4
    invoke-static {v7}, Lru/stalker/anomaly/GameFiles;->removableRoot(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 457
    invoke-virtual {v7}, Ljava/io/File;->canRead()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v2, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 463
    :cond_6
    const-string v16, "Download/Stalker Anomaly"

    const-string v17, "Stalker Anomaly"

    const-string v7, "Download/S.T.A.L.K.E.R. Anomaly"

    const-string v8, "S.T.A.L.K.E.R. Anomaly"

    const-string v9, "Download/Anomaly"

    const-string v10, "Anomaly"

    const-string v11, "Games/Anomaly"

    const-string v12, "Download/Anomaly-1.5.3"

    const-string v13, "Anomaly-1.5.3"

    const-string v14, "Download/\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u044f"

    const-string v15, "\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u044f"

    filled-new-array/range {v7 .. v17}, [Ljava/lang/String;

    move-result-object v0

    .line 472
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v3, v5

    move v4, v6

    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    move v8, v6

    :goto_3
    const/16 v9, 0xb

    if-ge v8, v9, :cond_7

    .line 473
    aget-object v9, v0, v8

    .line 474
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 475
    invoke-static {v10}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    .line 476
    sget v11, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-lt v9, v11, :cond_8

    return-object v10

    :cond_8
    if-le v9, v4, :cond_9

    move v4, v9

    move-object v3, v10

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_a
    if-eqz p1, :cond_b

    return-object v3

    .line 481
    :cond_b
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 482
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 483
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 484
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    .line 485
    new-instance v10, Ljava/io/File;

    const-string v11, "Download"

    invoke-direct {v10, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/io/File;

    const-string v12, "Documents"

    invoke-direct {v11, v9, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    filled-new-array {v10, v11, v9}, [Ljava/io/File;

    move-result-object v9

    move v10, v6

    :goto_4
    const/4 v11, 0x3

    if-ge v10, v11, :cond_c

    aget-object v11, v9, v10

    .line 486
    invoke-virtual {v0, v11}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 487
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_d
    move v8, v6

    move v9, v8

    .line 492
    :goto_5
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_16

    const/16 v10, 0x5dc

    if-ge v8, v10, :cond_16

    .line 493
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 494
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 496
    :try_start_1
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    :catch_1
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    .line 497
    :goto_6
    invoke-virtual {v7, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_e

    goto :goto_5

    :cond_e
    add-int/lit8 v8, v8, 0x1

    .line 499
    invoke-static {v10}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v12

    if-le v12, v9, :cond_f

    move-object v5, v10

    move v9, v12

    .line 501
    :cond_f
    sget v13, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-lt v12, v13, :cond_10

    return-object v10

    :cond_10
    const/4 v12, 0x4

    if-lt v11, v12, :cond_12

    :cond_11
    :goto_7
    move-object/from16 p0, v3

    goto :goto_a

    .line 503
    :cond_12
    invoke-virtual {v10}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v12

    if-nez v12, :cond_13

    goto :goto_7

    .line 505
    :cond_13
    array-length v13, v12

    move v14, v6

    :goto_8
    if-ge v14, v13, :cond_11

    aget-object v15, v12, v14

    .line 506
    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 507
    invoke-virtual {v15}, Ljava/io/File;->isDirectory()Z

    move-result v17

    move-object/from16 p0, v3

    if-eqz v17, :cond_15

    const-string v3, "."

    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15

    if-nez v11, :cond_14

    invoke-interface {v2, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    const-string v3, "Android"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    goto :goto_9

    .line 508
    :cond_14
    invoke-virtual {v0, v15}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v11, 0x1

    .line 509
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_15
    :goto_9
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    move-object/from16 v3, p0

    goto :goto_8

    :goto_a
    const/4 v6, 0x0

    move-object/from16 v3, p0

    goto/16 :goto_5

    :cond_16
    move-object/from16 p0, v3

    if-eqz p0, :cond_17

    if-lt v4, v9, :cond_17

    move-object/from16 v3, p0

    goto :goto_b

    :cond_17
    move-object v3, v5

    :goto_b
    return-object v3
.end method

.method static findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 253
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    return-object v0

    .line 255
    :cond_1
    array-length v1, p0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method static fixArchivePlacement(Ljava/io/File;)I
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 383
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 387
    :cond_0
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->looksAnomaly(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_c

    sget-object v2, Lru/stalker/anomaly/GameFiles;->placementFixed:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 388
    :cond_1
    const-string v2, "db"

    invoke-static {v0, v2}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 390
    sget-object v3, Lru/stalker/anomaly/GameFiles;->ALL_ARCHIVES:[[Ljava/lang/String;

    array-length v4, v3

    move v5, v1

    move v6, v5

    :goto_0
    if-ge v5, v4, :cond_b

    aget-object v7, v3, v5

    .line 391
    new-instance v8, Ljava/io/File;

    aget-object v9, v7, v1

    invoke-direct {v8, v0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 392
    aget-object v9, v7, v1

    invoke-static {v0, v9}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    const/4 v10, 0x1

    .line 393
    aget-object v7, v7, v10

    const-string v10, " +"

    invoke-virtual {v7, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v10, v7

    move v11, v1

    :goto_1
    if-ge v11, v10, :cond_a

    aget-object v12, v7, v11

    .line 394
    invoke-static {v9, v12}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v13

    if-eqz v13, :cond_2

    goto/16 :goto_3

    :cond_2
    const/4 v13, 0x3

    .line 395
    invoke-static {v2, v12, v13}, Lru/stalker/anomaly/GameFiles;->findAnywhere(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v13

    if-eqz v13, :cond_9

    .line 396
    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "/openxray/"

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_3

    goto/16 :goto_3

    .line 397
    :cond_3
    const-string v14, "levels.db0"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v14

    const-wide/32 v16, 0x6400000

    cmp-long v12, v14, v16

    if-lez v12, :cond_4

    goto :goto_3

    .line 398
    :cond_4
    new-instance v12, Ljava/io/File;

    if-eqz v9, :cond_5

    move-object v14, v9

    goto :goto_2

    :cond_5
    move-object v14, v8

    :goto_2
    invoke-virtual {v13}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v12, v14, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-virtual {v12}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_6

    goto :goto_3

    .line 400
    :cond_6
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v14

    invoke-virtual {v14}, Ljava/io/File;->isDirectory()Z

    move-result v14

    if-nez v14, :cond_7

    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v14

    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    move-result v14

    if-nez v14, :cond_7

    goto :goto_3

    .line 401
    :cond_7
    invoke-virtual {v13, v12}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v14

    if-eqz v14, :cond_9

    add-int/lit8 v6, v6, 0x1

    if-nez v9, :cond_8

    .line 403
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    .line 404
    :cond_8
    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "archive moved: "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " -> "

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "stalker"

    invoke-static {v13, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_3
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1

    :cond_a
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_b
    return v6

    :cond_c
    :goto_4
    return v1
.end method

.method static fixPatchPlacement(Ljava/io/File;)V
    .locals 13

    if-nez p0, :cond_0

    goto/16 :goto_7

    .line 127
    :cond_0
    const-string v0, "patches"

    invoke-static {p0, v0}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    move-object v3, v2

    goto :goto_0

    .line 128
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 129
    :goto_0
    const-string v4, "xpatch_"

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    array-length v6, v3

    move v7, v5

    :goto_1
    if-ge v7, v6, :cond_3

    aget-object v8, v3, v7

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto/16 :goto_7

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 130
    :cond_3
    const-string v3, "localization"

    invoke-static {p0, v3}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    filled-new-array {v3, p0}, [Ljava/io/File;

    move-result-object v3

    move v6, v5

    :goto_2
    const/4 v7, 0x2

    if-ge v6, v7, :cond_a

    aget-object v7, v3, v6

    if-nez v7, :cond_4

    move-object v7, v2

    goto :goto_3

    .line 131
    :cond_4
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v7

    :goto_3
    if-nez v7, :cond_5

    goto :goto_6

    .line 133
    :cond_5
    array-length v8, v7

    move v9, v5

    :goto_4
    if-ge v9, v8, :cond_9

    aget-object v10, v7, v9

    .line 134
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 135
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-virtual {v11, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_8

    const-string v12, ".db"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_5

    :cond_6
    if-nez v1, :cond_7

    .line 137
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-nez v11, :cond_7

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v11

    if-nez v11, :cond_7

    goto :goto_7

    .line 140
    :cond_7
    new-instance v11, Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v12

    if-nez v12, :cond_8

    invoke-virtual {v10, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_8
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_9
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_a
    :goto_7
    return-void
.end method

.method static foreignLevelsDb0(Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 343
    const-string v0, "db/levels"

    invoke-static {p0, v0}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v0, "levels.db0"

    invoke-static {p0, v0}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 344
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x6400000

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static fpsAuto(Landroid/content/Context;)Z
    .locals 1

    .line 1047
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsValue(Landroid/content/Context;)I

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

    .line 1041
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsValue(Landroid/content/Context;)I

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

    .line 1054
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fpsValue(Landroid/content/Context;)I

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

    .line 1028
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fps_idx"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 1029
    sget-object v0, Lru/stalker/anomaly/GameFiles;->FPS_LIMITS:[I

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

.method private static fsgame()Ljava/lang/String;
    .locals 3

    .line 1127
    sget-boolean v0, Lru/stalker/anomaly/GameFiles;->arenaLaunch:Z

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, "$arch_dir_mobile_mods$  = true|  true|  $arch_dir$|           mobile_mods\\\n"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ";abbreviation           = recurs|notif|  root|                  add|        ext|            description\n$app_data_root$         = true|  false| $fs_root$|            appdata\\\n$arch_dir$              = false| false| $fs_root$|            ..\\db\\\n$arch_dir_configs$      = false| false| $arch_dir$|           configs\\\n$arch_dir_maps$         = false| false| $arch_dir$|           levels\\\n$arch_dir_meshes$       = false| false| $arch_dir$|           meshes\\\n$arch_dir_sounds$       = false| false| $arch_dir$|           sounds\\\n$arch_dir_textures$     = false| false| $arch_dir$|           textures\\\n$arch_dir_resource$     = false| false| $arch_dir$|           mods\\\n$arch_dir_patches$      = false| true|  $arch_dir$|           patches\\\n$arch_dir_addons$       = false| true|  $arch_dir$|           addons\\\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$game_data$             = false| true|  $fs_root$|            gamedata\\\n$game_ai$               = true|  false| $game_data$|          ai\\\n$game_spawn$            = true|  false| $game_data$|          spawns\\\n$game_levels$           = true|  false| $game_data$|          levels\\\n$game_meshes$           = true|  true|  $game_data$|          meshes\\|       *.ogf;*.omf|   Game Object files\n$game_anims$            = true|  true|  $game_data$|          anims\\|        *.anm;*.anms|  Animation files\n$game_dm$               = true|  true|  $game_data$|          meshes\\|       *.dm|          Detail Model files\n$game_shaders$          = true|  true|  $game_data$|          shaders\\\n$game_particles$        = true|  true|  $game_data$|          particles\\|    *.pe;*.pg\n$game_sounds$           = true|  true|  $game_data$|          sounds\\\n$game_textures$         = true|  true|  $game_data$|          textures\\\n$game_config$           = true|  false| $game_data$|          configs\\\n$game_addons$           = true|  false| $game_data$|          addons\\\n$game_weathers$         = true|  false| $game_config$|        environment\\weathers\n$game_weather_effects$  = true|  false| $game_config$|        environment\\weather_effects\n$textures$              = true|  true|  $game_data$|          textures\\\n$level$                 = false| false| $game_levels$\n$game_scripts$          = true|  false| $game_data$|          scripts\\|      *.script|      Game script files\n$logs$                  = true|  false| $app_data_root$|      logs\\\n$screenshots$           = true|  false| $app_data_root$|      screenshots\\\n$game_saves$            = true|  false| $app_data_root$|      savedgames\\|   *.scop;*.scoc\n$downloads$             = false| false| $app_data_root$\n$game_text$             = true|  false| $game_config$|        text\\\n$textures_ui$           = true|  true|  $textures$|           ui\\\n$warfare_presets$       = true|  false| $game_config$|        warfare_presets\\| *.ltx\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static isSpArena(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 1451
    const-string v0, "zaton|l02_garbage"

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
    .locals 17

    move-object/from16 v0, p0

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 294
    sget-object v4, Lru/stalker/anomaly/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const-string v8, ""

    if-ge v7, v5, :cond_8

    aget-object v9, v4, v7

    .line 295
    aget-object v10, v9, v6

    invoke-static {v0, v10}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    const/4 v11, 0x1

    aget-object v12, v9, v11

    invoke-static {v10, v12}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    .line 296
    const-string v12, ", "

    if-nez v10, :cond_3

    .line 299
    aget-object v10, v9, v11

    const/4 v13, 0x4

    invoke-static {v0, v10, v13}, Lru/stalker/anomaly/GameFiles;->findAnywhere(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v10

    if-eqz v10, :cond_1

    .line 300
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-nez v10, :cond_0

    goto :goto_1

    :cond_0
    move-object v8, v12

    :goto_1
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v9, v11

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u2192 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v9, v6

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x2f

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 301
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-nez v10, :cond_2

    goto :goto_2

    :cond_2
    move-object v8, v12

    :goto_2
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v9, v11

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 303
    :cond_3
    aget-object v13, v9, v11

    const-string v14, "levels.db0"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/32 v15, 0x6400000

    cmp-long v13, v13, v15

    if-lez v13, :cond_5

    .line 305
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-nez v9, :cond_4

    goto :goto_3

    :cond_4
    move-object v8, v12

    :goto_3
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "levels.db0 (\u0432 db/levels \u043b\u0435\u0436\u0438\u0442 \u0444\u0430\u0439\u043b \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u2014 \u00ab\u0417\u043e\u0432\u0430\u00bb \u0438\u043b\u0438 \u00ab\u041d\u0435\u0431\u0430\u00bb)"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 306
    :cond_5
    invoke-static {v10}, Lru/stalker/anomaly/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-nez v10, :cond_6

    goto :goto_4

    :cond_6
    move-object v8, v12

    :goto_4
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v9, v11

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 308
    :cond_8
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_9

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u043d\u0435\u0442 "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    move-object v0, v8

    .line 309
    :goto_6
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const-string v4, "; "

    if-lez v1, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    move-object v1, v8

    goto :goto_7

    :cond_a
    move-object v1, v4

    :goto_7
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u043b\u0435\u0436\u0430\u0442 \u043d\u0435 \u0432 \u0442\u043e\u0439 \u043f\u0430\u043f\u043a\u0435, \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0438\u0442\u0435: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 310
    :cond_b
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_8

    :cond_c
    move-object v8, v4

    :goto_8
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_d
    return-object v0
.end method

.method static lastFailure(Ljava/io/File;J)Ljava/lang/String;
    .locals 10

    .line 706
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 707
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 708
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const-wide/16 v3, 0x7d0

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long v7, p1, v3

    cmp-long v2, v5, v7

    if-ltz v2, :cond_0

    .line 709
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 710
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

    .line 712
    :cond_0
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 715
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

    .line 716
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

    .line 717
    invoke-static {p0, v2}, Lru/stalker/anomaly/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "fast exit"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v5

    .line 720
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

    .line 721
    :cond_2
    const-string v2, "\u0418\u0433\u0440\u0430 \u0443\u043f\u0430\u043b\u0430 \u0435\u0449\u0451 \u0434\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0434\u0432\u0438\u0436\u043a\u0430, \u043b\u043e\u0433 \u043d\u0435 \u0443\u0441\u043f\u0435\u043b \u043f\u043e\u044f\u0432\u0438\u0442\u044c\u0441\u044f. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u044d\u0442\u043e \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0435 \u0438\u043b\u0438 \u0447\u0443\u0436\u0438\u0435 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b. \u0415\u0441\u043b\u0438 \u0444\u0430\u0439\u043b\u044b \u0442\u043e\u0447\u043d\u043e \u0441\u0432\u043e\u0438 \u0438 \u0446\u0435\u043b\u044b\u0435 \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u0432\u0435\u0441\u044c \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442 \u0446\u0435\u043b\u0438\u043a\u043e\u043c, \u0441\u043e \u0441\u0442\u0440\u043e\u043a\u0430\u043c\u0438 #00, #01 \u0438 \u0434\u0430\u043b\u044c\u0448\u0435.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-eqz p0, :cond_5

    .line 725
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v8, p1, v3

    cmp-long v2, v6, v8

    if-ltz v2, :cond_5

    const/16 p1, 0x3c

    .line 726
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p1

    .line 727
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_4

    .line 728
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 729
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7

    const-string p1, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u043b\u043e\u0433\u0430:\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x19

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 732
    :cond_5
    new-instance p0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const-string v2, "early.txt"

    invoke-direct {p0, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 733
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long/2addr p1, v3

    cmp-long p1, v6, p1

    if-ltz p1, :cond_7

    const/16 p1, 0x28

    .line 734
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    .line 735
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_6

    .line 736
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 737
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7

    const-string p1, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0440\u0430\u043d\u043d\u0435\u0433\u043e \u0436\u0443\u0440\u043d\u0430\u043b\u0430:\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 740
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

    .line 665
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 668
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 669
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

.method static limitTextures(Ljava/io/File;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 942
    invoke-static {p0, p1, p2, v0}, Lru/stalker/anomaly/GameFiles;->limitTextures(Ljava/io/File;JI)V

    return-void
.end method

.method static limitTextures(Ljava/io/File;JI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 945
    invoke-static {p1, p2}, Lru/stalker/anomaly/GameFiles;->textureFloor(J)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p3

    add-int/2addr p1, p3

    const/4 p3, 0x4

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 946
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p3

    const-string v0, "texture_lod"

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-nez p3, :cond_0

    goto :goto_0

    .line 948
    :cond_0
    :try_start_0
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    if-lt p2, p1, :cond_1

    return-void

    .line 950
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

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

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 238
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

    .line 239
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

    .line 240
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

    .line 1323
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 1325
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 1326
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

    .line 1327
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lru/stalker/anomaly/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_2

    .line 1328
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

    .line 546
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_2

    .line 548
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 549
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

    .line 550
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v2, v3, p2}, Lru/stalker/anomaly/GameFiles;->listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_1

    .line 551
    :cond_1
    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method static locLanguage(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 956
    :cond_0
    const-string v1, "(?m)^\\s*language\\s*=\\s*(\\w+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 957
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x1

    .line 958
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 959
    const-string v1, "rus"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "eng"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_0
    return-object p0
.end method

.method static logsDir(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 660
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "appdata/logs"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static lookSmooth(Landroid/content/Context;)I
    .locals 2

    .line 1036
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "look_smooth"

    const/16 v1, 0x32

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x64

    .line 1037
    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static looksAnomaly(Ljava/io/File;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 364
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 365
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "/openxray/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 366
    :cond_1
    const-string v1, "levels"

    const-string v2, "localization"

    const-string v3, "resources"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    move v2, v0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_3

    aget-object v3, v1, v2

    .line 367
    invoke-static {p0, v3}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 368
    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 369
    array-length v2, v1

    move v4, v0

    :goto_1
    if-ge v4, v2, :cond_5

    aget-object v5, v1, v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "gamedata.db"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    return v0

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 370
    :cond_5
    const-string v1, "db"

    invoke-static {p0, v1}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 371
    const-string v1, "configs.db0"

    invoke-static {p0, v1, v3}, Lru/stalker/anomaly/GameFiles;->findAnywhere(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_6

    const-string v1, "files.db0"

    invoke-static {p0, v1, v3}, Lru/stalker/anomaly/GameFiles;->findAnywhere(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_7

    :cond_6
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_2
    return v0
.end method

.method private static manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 575
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 577
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 578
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

    .line 579
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lru/stalker/anomaly/GameFiles;->manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    goto :goto_2

    .line 580
    :cond_2
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x7c

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->crcOf(Ljava/io/File;)J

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

.method static migrateFpsUnlimited(Landroid/content/SharedPreferences;)V
    .locals 4

    const/4 v0, 0x0

    .line 1021
    const-string v1, "fps_unlimited_1025"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1022
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1023
    const-string v1, "fps_idx"

    const/4 v2, 0x4

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v3, 0x3

    if-ne p0, v3, :cond_1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1024
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static migrateGlStrictOff(Landroid/content/SharedPreferences;)V
    .locals 3

    .line 1016
    const-string v0, "gl_strict_off_1102"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 1017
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

.method static missingArchives(Ljava/io/File;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 63
    sget-object v1, Lru/stalker/anomaly/GameFiles;->ALL_ARCHIVES:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v1, v4

    .line 64
    aget-object v6, v5, v3

    invoke-static {p0, v6}, Lru/stalker/anomaly/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x1

    .line 65
    aget-object v5, v5, v7

    const-string v7, " +"

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    move v8, v3

    :goto_1
    if-ge v8, v7, :cond_1

    aget-object v9, v5, v8

    invoke-static {v6, v9}, Lru/stalker/anomaly/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    if-nez v10, :cond_0

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static mkdirs(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1356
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

    .line 1334
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1335
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1336
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1337
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1338
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1339
    :cond_1
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1341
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

    .line 1343
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method static mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 1421
    sget-object v0, Lru/stalker/anomaly/GameFiles;->MP_LIMITED:[[Ljava/lang/String;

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

.method static mpMapsAll(Ljava/lang/String;)Ljava/util/List;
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

    .line 1434
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1435
    sget-object v1, Lru/stalker/anomaly/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    invoke-static {v6, p0}, Lru/stalker/anomaly/GameFiles;->mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z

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

.method static mpMapsFor(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1427
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1428
    sget-object v1, Lru/stalker/anomaly/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    invoke-static {p0, v6}, Lru/stalker/anomaly/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    aget-object v6, v5, v3

    invoke-static {v6, p1}, Lru/stalker/anomaly/GameFiles;->mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 1416
    sget-object v0, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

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

    .line 418
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 419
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

    .line 420
    :cond_1
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x7

    if-eqz v0, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 421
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

    .line 422
    :cond_3
    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 423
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

    .line 424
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

    .line 425
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 426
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

    .line 427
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

    .line 428
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 429
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p0

    if-nez p0, :cond_9

    .line 430
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 431
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    if-lez v1, :cond_9

    return-object p0

    :cond_9
    return-object v0
.end method

.method static noteGpuOom(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 900
    const-string v1, "GpuMemory"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 901
    :cond_0
    const-string p1, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 902
    const-string p1, "gpu_oom_bump"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    return v0

    .line 904
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "tex_over_cap"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2

    :cond_2
    :goto_0
    return v0
.end method

.method static noteTexOverCapExit(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 5

    .line 919
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 920
    const-string v0, "tex_over_cap"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 921
    :cond_0
    const-string v2, "ok"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "tex_cap_kills"

    if-eqz v2, :cond_2

    .line 922
    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    return v1

    .line 925
    :cond_2
    const-string v2, "killed"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    .line 926
    :cond_3
    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v2, 0x1

    add-int/2addr p1, v2

    const/4 v4, 0x2

    if-ge p1, v4, :cond_4

    .line 928
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1

    .line 931
    :cond_4
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2
.end method

.method static overlayChanged(Landroid/content/Context;Ljava/io/File;)Z
    .locals 10

    .line 615
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 616
    invoke-static {p0, v0}, Lru/stalker/anomaly/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 617
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 619
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_5

    aget-object v3, p0, v2

    .line 620
    const-string v4, "\\|"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 621
    array-length v4, v3

    const/4 v5, 0x3

    if-ne v4, v5, :cond_4

    sget-object v4, Lru/stalker/anomaly/GameFiles;->SETTINGS_FILES:Ljava/util/Set;

    aget-object v5, v3, v1

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 622
    :cond_1
    new-instance v4, Ljava/io/File;

    aget-object v5, v3, v1

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 623
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 624
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const/4 v7, 0x1

    aget-object v8, v3, v7

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v5, v5, v8

    if-nez v5, :cond_3

    invoke-static {v4}, Lru/stalker/anomaly/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v4

    const/4 v6, 0x2

    aget-object v3, v3, v6

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v3, v4, v8

    if-eqz v3, :cond_4

    :cond_3
    return v7

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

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

    .line 633
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 634
    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v2, "gamedata"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 635
    invoke-static {p0, v1}, Lru/stalker/anomaly/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 636
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 638
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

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

    .line 639
    const-string v5, "\\|"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 640
    array-length v5, v4

    const/4 v6, 0x3

    if-ne v5, v6, :cond_4

    sget-object v5, Lru/stalker/anomaly/GameFiles;->SETTINGS_FILES:Ljava/util/Set;

    aget-object v6, v4, v2

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 641
    :cond_1
    new-instance v5, Ljava/io/File;

    aget-object v6, v4, v2

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 642
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 643
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const/4 v8, 0x1

    aget-object v8, v4, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-nez v6, :cond_3

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v5

    const/4 v7, 0x2

    aget-object v7, v4, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-eqz v5, :cond_4

    .line 644
    :cond_3
    aget-object v4, v4, v2

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 645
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

    .line 586
    new-instance v0, Ljava/io/File;

    const-string v1, "files_anomaly"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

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

    .line 561
    new-instance v0, Ljava/io/File;

    const-string v1, "files_anomaly"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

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

    .line 557
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lru/stalker/anomaly/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static overlayShadersComplete(Landroid/content/Context;Ljava/io/File;)Z
    .locals 6

    .line 530
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 531
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 532
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 533
    new-instance v2, Ljava/io/File;

    const-string v3, "shaders"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v0}, Lru/stalker/anomaly/GameFiles;->listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 534
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 536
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

    .line 537
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_2

    goto :goto_1

    .line 539
    :cond_2
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 540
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

    .line 656
    new-instance v0, Ljava/io/File;

    const-string v1, "openxray"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/anomaly/GameFiles$Progress;)V
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    .line 776
    invoke-static/range {p1 .. p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 777
    new-instance v3, Ljava/io/File;

    const-string v4, "gamedata"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 778
    new-instance v4, Ljava/io/File;

    const-string v5, "appdata"

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 779
    new-instance v5, Ljava/io/File;

    const-string v6, "logs"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 780
    new-instance v5, Ljava/io/File;

    const-string v6, "savedgames"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 781
    new-instance v5, Ljava/io/File;

    const-string v6, "screenshots"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 783
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->apkStamp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 784
    new-instance v6, Ljava/io/File;

    const-string v7, ".overlay_stamp"

    invoke-direct {v6, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 787
    new-instance v7, Ljava/io/File;

    const-string v8, "shaders/gl"

    invoke-direct {v7, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 788
    invoke-virtual {v7}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    if-eqz v7, :cond_0

    .line 789
    array-length v7, v7

    const/16 v10, 0x64

    if-le v7, v10, :cond_0

    invoke-static {v0, v3}, Lru/stalker/anomaly/GameFiles;->overlayShadersComplete(Landroid/content/Context;Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    move v7, v9

    .line 790
    :goto_0
    new-instance v10, Ljava/io/File;

    const-string v11, ".mods_keep"

    invoke-direct {v10, v2, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 792
    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-static {v3, v10}, Lru/stalker/anomaly/GameFiles;->restoreUserFiles(Ljava/io/File;Ljava/io/File;)V

    .line 793
    :cond_1
    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v13, "configs/axr_options.ltx"

    if-eqz v11, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_2

    if-nez v7, :cond_5

    .line 794
    :cond_2
    const-string v7, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-interface {v1, v7}, Lru/stalker/anomaly/GameFiles$Progress;->onProgress(Ljava/lang/String;)V

    .line 795
    invoke-static {v0, v3, v10}, Lru/stalker/anomaly/GameFiles;->stashUserFiles(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 797
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 799
    :try_start_0
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-virtual {v7}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v11

    invoke-static {v11}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v11
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_3
    const/4 v11, 0x0

    .line 800
    :goto_1
    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->deleteTree(Ljava/io/File;)V

    .line 801
    filled-new-array {v9}, [I

    move-result-object v14

    .line 802
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v15

    const-string v12, "anomaly/overlay"

    invoke-static {v15, v12, v3, v14, v1}, Lru/stalker/anomaly/GameFiles;->extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/anomaly/GameFiles$Progress;)V

    if-eqz v11, :cond_4

    .line 804
    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 805
    invoke-virtual {v7}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array v7, v9, [Ljava/nio/file/OpenOption;

    invoke-static {v1, v11, v7}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 807
    :cond_4
    invoke-static {v0, v3}, Lru/stalker/anomaly/GameFiles;->writeOverlayManifest(Landroid/content/Context;Ljava/io/File;)V

    .line 808
    invoke-static {v6, v5}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 809
    invoke-static {v3, v10}, Lru/stalker/anomaly/GameFiles;->restoreUserFiles(Ljava/io/File;Ljava/io/File;)V

    .line 812
    :cond_5
    new-instance v1, Ljava/io/File;

    const-string v5, "fsgame.ltx"

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 813
    invoke-static {}, Lru/stalker/anomaly/GameFiles;->fsgame()Ljava/lang/String;

    move-result-object v2

    .line 814
    invoke-static {v1, v2}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 815
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    invoke-static {v1, v2}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 816
    :cond_6
    new-instance v1, Ljava/io/File;

    const-string v2, "user.ltx"

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    .line 818
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v1, :cond_7

    .line 819
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_7

    .line 820
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 821
    const-string v6, "[options]\r\nvideo/hud/show_minimap = true\r\n"

    invoke-static {v5, v6}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 823
    :cond_7
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v5

    long-to-double v5, v5

    const-wide/high16 v10, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v5, v10

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    .line 824
    const-string v7, "launcher_anomaly"

    const/4 v10, 0x4

    invoke-virtual {v0, v7, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    const-wide/16 v15, 0x4

    if-nez v1, :cond_a

    .line 825
    const-string v12, "gfx_idx"

    invoke-interface {v11, v12}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_a

    const-wide/16 v17, 0x6

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    cmp-long v14, v5, v15

    if-gtz v14, :cond_8

    move v14, v9

    goto :goto_2

    :cond_8
    cmp-long v14, v5, v17

    if-gtz v14, :cond_9

    const/4 v14, 0x1

    goto :goto_2

    :cond_9
    const/4 v14, 0x2

    :goto_2
    invoke-interface {v13, v12, v14}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_3

    :cond_a
    const-wide/16 v17, 0x6

    .line 826
    :goto_3
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v14, p2

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "x"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p3

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "vid_mode"

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v19

    .line 829
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->fpsLimit(Landroid/content/Context;)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    const-string v14, "rs_fps_limit"

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v20

    .line 830
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->fpsVSync(Landroid/content/Context;)Z

    move-result v13

    const-string v14, "on"

    move-wide/from16 v27, v15

    const-string v15, "off"

    if-eqz v13, :cond_b

    move-object v13, v14

    goto :goto_4

    :cond_b
    move-object v13, v15

    :goto_4
    const-string v8, "rs_v_sync"

    filled-new-array {v8, v13}, [Ljava/lang/String;

    move-result-object v21

    const-string v8, "rs_refresh_60hz"

    filled-new-array {v8, v15}, [Ljava/lang/String;

    move-result-object v22

    const-string v8, "hud_draw"

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v23

    .line 833
    invoke-virtual {v0, v7, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v13, "keep_gfx"

    .line 834
    invoke-interface {v8, v13, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_c

    const-string v8, "0"

    goto :goto_5

    :cond_c
    const-string v8, "-1"

    :goto_5
    const-string v13, "rs_perf_pressure_force"

    filled-new-array {v13, v8}, [Ljava/lang/String;

    move-result-object v24

    const-string v8, "mobile_aim_assist"

    .line 837
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->aimAssistValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    filled-new-array {v8, v13}, [Ljava/lang/String;

    move-result-object v25

    .line 839
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->lookSmooth(Landroid/content/Context;)I

    move-result v8

    int-to-float v8, v8

    const/high16 v13, 0x42c80000    # 100.0f

    div-float/2addr v8, v13

    const v13, 0x3f4ccccd    # 0.8f

    mul-float/2addr v8, v13

    invoke-static {v8}, Lru/stalker/anomaly/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object v8

    const-string v13, "mouse_smooth"

    filled-new-array {v13, v8}, [Ljava/lang/String;

    move-result-object v26

    filled-new-array/range {v19 .. v26}, [[Ljava/lang/String;

    move-result-object v8

    .line 826
    invoke-static {v12, v8}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 843
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 844
    invoke-static {v8}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v12

    const-string v13, "al_mobile_radius"

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_d

    .line 845
    const-string v12, "350"

    filled-new-array {v13, v12}, [Ljava/lang/String;

    move-result-object v12

    filled-new-array {v12}, [[Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v12}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    :cond_d
    if-nez v1, :cond_11

    cmp-long v1, v5, v27

    if-gtz v1, :cond_e

    move v12, v9

    goto :goto_6

    :cond_e
    cmp-long v1, v5, v17

    if-gtz v1, :cond_f

    const/4 v12, 0x1

    goto :goto_6

    :cond_f
    const/4 v12, 0x2

    .line 849
    :goto_6
    invoke-static {v12}, Lru/stalker/anomaly/GameSettings;->preset(I)Ljava/util/Map;

    move-result-object v1

    .line 850
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v5

    new-array v5, v5, [[Ljava/lang/String;

    .line 852
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v6, v9

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    add-int/lit8 v12, v6, 0x1

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    filled-new-array {v13, v8}, [Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v6

    move v6, v12

    goto :goto_7

    .line 853
    :cond_10
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v5}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 854
    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v5, "gfx_v2"

    const/4 v6, 0x1

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 860
    :cond_11
    new-instance v1, Ljava/io/File;

    const-string v5, "configs/localization.ltx"

    invoke-direct {v1, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 861
    const-string v3, "game_lang_written"

    const/4 v5, 0x0

    invoke-interface {v11, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 862
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->locLanguage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 863
    const-string v8, "rus"

    const-string v12, "game_lang"

    if-eqz v5, :cond_12

    if-eqz v6, :cond_12

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_12

    invoke-interface {v11, v12, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12

    .line 864
    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v12, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 865
    :cond_12
    invoke-interface {v11, v12, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "eng"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    move-object v8, v6

    .line 866
    :cond_13
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v6, "g_language"

    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    const-string v12, "g_language_ltx"

    filled-new-array {v12, v8}, [Ljava/lang/String;

    move-result-object v12

    filled-new-array {v6, v12}, [[Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 867
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[string_table]\r\n        font_prefix                      =\r\n        language                         = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\r\n        no_native_input                  = true\r\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 869
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_14

    .line 870
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 871
    invoke-static {v1, v5}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 873
    :cond_14
    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 875
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "renderer"

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 876
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "renderer_r1"

    filled-new-array {v3, v5}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [[Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/anomaly/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 877
    :cond_15
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->bindAnomalyKeys(Ljava/io/File;)V

    .line 878
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameFiles;->applyGamepad(Landroid/content/Context;Ljava/io/File;)V

    .line 879
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameFiles;->applyGraphics(Landroid/content/Context;Ljava/io/File;)V

    .line 881
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->migrateGamepadY(Landroid/content/Context;Ljava/io/File;)V

    .line 882
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->applyPending(Landroid/content/Context;Ljava/io/File;)V

    .line 883
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->migrateSunShadows(Landroid/content/Context;Ljava/io/File;)V

    .line 884
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->migrateBloomStrength(Landroid/content/Context;Ljava/io/File;)V

    .line 885
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->migrateHudFovDrift(Landroid/content/Context;Ljava/io/File;)V

    .line 887
    invoke-virtual {v0, v7, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 888
    const-string v3, "tex_over_cap"

    invoke-interface {v1, v3, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_16

    .line 889
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v4

    const-string v0, "gpu_oom_bump"

    invoke-interface {v1, v0, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v3, v4, v5, v0}, Lru/stalker/anomaly/GameFiles;->limitTextures(Ljava/io/File;JI)V

    :cond_16
    return-void
.end method

.method static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 1360
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1361
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1362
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

    .line 1364
    invoke-virtual {v0, v2, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_1

    add-int/2addr v4, v5

    goto :goto_0

    .line 1365
    :cond_1
    new-instance p0, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1366
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1361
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

.method private static removableRoot(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 516
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 517
    const-string v0, "data"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Android"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 518
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static restoreUserFiles(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1315
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1316
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1317
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/anomaly/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1318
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

    invoke-static {v2, v3}, Lru/stalker/anomaly/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    .line 1319
    :cond_1
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method private static setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1177
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1178
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, p1, v3

    aget-object v5, v4, v2

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1179
    :cond_0
    invoke-static {p0, v0}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method private static stashUnknownContent(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1295
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1296
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1297
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/anomaly/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1298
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

    .line 1299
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

    .line 1301
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "anomaly/overlay"

    invoke-static {v2, v3, v1}, Lru/stalker/anomaly/GameFiles;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lru/stalker/anomaly/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static stashUserFiles(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 16

    move-object/from16 v0, p1

    .line 1252
    const-string v1, "|"

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 1253
    :cond_0
    invoke-static/range {p0 .. p1}, Lru/stalker/anomaly/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 1254
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1256
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v5, ".overlay_manifest.txt"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v2, :cond_2

    .line 1257
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_3

    .line 1259
    invoke-static/range {p0 .. p2}, Lru/stalker/anomaly/GameFiles;->stashUnknownContent(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    return-void

    .line 1262
    :cond_3
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1263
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

    .line 1264
    const-string v10, "\\|"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1265
    array-length v10, v9

    const/4 v11, 0x3

    if-eq v10, v11, :cond_4

    goto :goto_2

    .line 1266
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

    .line 1268
    :cond_5
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_4

    .line 1269
    :cond_6
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1270
    invoke-static/range {p0 .. p1}, Lru/stalker/anomaly/GameFiles;->overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 1271
    invoke-virtual {v5, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 1272
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1273
    const-string v5, ""

    invoke-static {v0, v5, v4}, Lru/stalker/anomaly/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1274
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1275
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1276
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [J

    if-eqz v9, :cond_8

    .line 1278
    :try_start_1
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v10

    aget-wide v12, v9, v6

    cmp-long v10, v10, v12

    if-nez v10, :cond_8

    invoke-static {v7}, Lru/stalker/anomaly/GameFiles;->crcOf(Ljava/io/File;)J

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

    .line 1280
    const-string v10, "shaders/"

    invoke-virtual {v5, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_3

    :cond_9
    if-eqz v9, :cond_a

    .line 1281
    :try_start_2
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v7}, Lru/stalker/anomaly/GameFiles;->crcOf(Ljava/io/File;)J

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

    .line 1282
    :catch_2
    :cond_a
    new-instance v9, Ljava/io/File;

    move-object/from16 v10, p2

    invoke-direct {v9, v10, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7, v9}, Lru/stalker/anomaly/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_3

    :cond_b
    :goto_4
    return-void
.end method

.method static storageRoot()Ljava/io/File;
    .locals 1

    .line 118
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static tail(Ljava/io/File;I)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_4

    .line 751
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 752
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 753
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

    .line 755
    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 756
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 757
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p1, :cond_1

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 759
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 762
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "\n\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 763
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

    .line 764
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p1

    .line 753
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

    .line 760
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

    .line 751
    :cond_4
    :goto_3
    const-string p0, "\u041b\u043e\u0433\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442 \u2014 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u043b\u0430\u0441\u044c."

    return-object p0
.end method

.method static textureFloor(J)I
    .locals 2

    const-wide/32 v0, 0x100000

    .line 964
    div-long/2addr p0, v0

    const-wide/16 v0, 0x11f8

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    const/4 p0, 0x3

    return p0

    :cond_0
    const-wide/16 v0, 0x2328

    cmp-long p0, p0, v0

    if-gez p0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static totalRam(Landroid/content/Context;)J
    .locals 2

    .line 1101
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1102
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1103
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    return-wide v0
.end method

.method static tracedExplanation(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    .line 693
    const-string v0, "zygote"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 695
    const-string p0, "\u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441 Zygote (\u0438\u0437 \u043d\u0435\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u044e\u0442\u0441\u044f \u0432\u0441\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f)"

    goto :goto_0

    :cond_0
    const-string p0, "\u043f\u043e\u0441\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441"

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0427\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434 \u043f\u043e\u0441\u043b\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u043a \u0438\u0433\u0440\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0438 \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u0438\u043b \u0435\u0451. \u0412 \u043e\u0431\u044b\u0447\u043d\u043e\u043c Android \u0442\u0430\u043a \u043d\u0435 \u0431\u044b\u0432\u0430\u0435\u0442 \u2014 \u0442\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442:\n\u2022 \u043f\u0440\u0430\u0432\u0430 \u0441\u0443\u043f\u0435\u0440\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f (Magisk, KernelSU, APatch) \u0441 \u043c\u043e\u0434\u0443\u043b\u044f\u043c\u0438 Zygisk \u0438\u043b\u0438 LSPosed;\n\u2022 \u043c\u043e\u0434\u0443\u043b\u0438 \u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u044e\u0442 \u0441\u0447\u0451\u0442\u0447\u0438\u043a \u043a\u0430\u0434\u0440\u043e\u0432, \u00ab\u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u044e\u0442\u00bb FPS \u0438\u043b\u0438 \u00ab\u0443\u0441\u043a\u043e\u0440\u044f\u044e\u0442\u00bb \u0438\u0433\u0440\u044b.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c:\n1. \u0414\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0438\u0433\u0440\u0443 \u0432 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f: DenyList \u0432 Magisk \u0438\u043b\u0438 \u00ab\u0438\u0441\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0434\u0443\u043b\u0438\u00bb \u0432 KernelSU/APatch \u2014 \u043f\u0430\u043a\u0435\u0442 ru.stalker.anomaly (\u0438\u0433\u0440\u0430 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0435 ru.stalker.anomaly:game).\n2. \u0418\u043b\u0438 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0442\u0430\u043a\u0438\u0435 \u043c\u043e\u0434\u0443\u043b\u0438, \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u0441\u043d\u043e\u0432\u0430.\n\n\u0418\u0433\u0440\u0430 \u043d\u0430 \u0442\u0430\u043a\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0441\u0430\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u043d\u0435 \u0432\u0438\u0441\u0435\u0442\u044c \u043d\u0430 \u0437\u0430\u0441\u0442\u044b\u0432\u0448\u0435\u043c \u044d\u043a\u0440\u0430\u043d\u0435."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static tracedNote(Ljava/io/File;J)Ljava/lang/String;
    .locals 6

    .line 684
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    const-string v1, "hang.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 685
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

    .line 686
    :cond_0
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 687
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

.method static writeOverlayManifest(Landroid/content/Context;Ljava/io/File;)V
    .locals 8

    .line 591
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 592
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/anomaly/GameFiles;->manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 593
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 597
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, ".overlay_manifest.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 598
    :catch_0
    :try_start_2
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 599
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 600
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v2, 0x0

    .line 601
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

    .line 602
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

    .line 603
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 604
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

    .line 605
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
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

    .line 1372
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1373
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

    .line 1376
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1377
    :try_start_1
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1378
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1379
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1380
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

    .line 1383
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1384
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 1376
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

    .line 1383
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1384
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1385
    :cond_1
    throw p0

    .line 1383
    :catch_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    :goto_2
    if-eqz v1, :cond_3

    goto :goto_3

    .line 1387
    :cond_3
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1388
    :try_start_5
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1389
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1390
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :goto_3
    return-void

    :catchall_3
    move-exception p0

    .line 1387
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
