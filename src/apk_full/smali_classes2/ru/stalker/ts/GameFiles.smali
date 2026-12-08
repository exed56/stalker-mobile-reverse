.class final Lru/stalker/ts/GameFiles;
.super Ljava/lang/Object;
.source "GameFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/ts/GameFiles$Progress;
    }
.end annotation


# static fields
.field static final DM_MAPS:[[Ljava/lang/String;

.field private static final FOREIGN:[[Ljava/lang/String;

.field static final FPS_DEFAULT:I = 0x4

.field static final FPS_LIMITS:[I

.field static final FPS_NAMES:[Ljava/lang/String;

.field static final FSGAME:Ljava/lang/String; = "fsgame.ltx"

.field static final FULL_ARCHIVES:I

.field private static final GFX:[[[Ljava/lang/String;

.field static final GFX_DEFAULT:I = 0x2

.field static final GFX_NAMES:[Ljava/lang/String;

.field private static final GS_ADDON_NAMES:[[Ljava/lang/String;

.field static final GS_DIR:Ljava/lang/String; = "gunslinger"

.field private static final GS_SKIP:[Ljava/lang/String;

.field static final LEVELS_DB0_SIZE:J = 0x29f7d90fL

.field static final LOOK_SMOOTH_DEFAULT:I = 0x32

.field static final MODS_KEEP:Ljava/lang/String; = ".mods_keep"

.field static final MP_FREE_SKINS:I = 0x6

.field static final MP_LIMITED:[[Ljava/lang/String;

.field static final MP_TYPES:[[Ljava/lang/String;

.field static final OTHER_LEVELS_DB0_SIZE:J = 0x28137922L

.field static final OWN_DIR:Ljava/lang/String; = "openxray"

.field static final OWN_DIR_GS:Ljava/lang/String; = "openxray_gs"

.field static final PREF_FPS:Ljava/lang/String; = "fps_idx"

.field static final PREF_GFX:Ljava/lang/String; = "gfx_idx"

.field static final PREF_GFX_APPLIED:Ljava/lang/String; = "gfx_applied"

.field static final PREF_GUNSLINGER:Ljava/lang/String; = "gunslinger_mode"

.field static final PREF_GUNSLINGER_OWN:Ljava/lang/String; = "gunslinger_mode_own"

.field static final PREF_KEEP_GFX:Ljava/lang/String; = "keep_gfx"

.field static final PREF_LOOK_SMOOTH:Ljava/lang/String; = "look_smooth"

.field static final REQUIRED:[[Ljava/lang/String;

.field static final SHARED_MANIFEST:Ljava/lang/String; = ".overlay_manifest.txt"

.field static final SP_ARENAS_RE:Ljava/lang/String; = "zaton|jupiter|pripyat"

.field static final TRACED_TITLE:Ljava/lang/String; = "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

.field static volatile gunslingerChosen:Z


# direct methods
.method static constructor <clinit>()V
    .locals 69

    .line 36
    const-string v12, "shaders/r3/ssao_hdao.ps"

    const-string v13, "shaders/r3/ssao_hdao_new.ps"

    const-string v0, "configs/ui/ui_keybinding.xml"

    const-string v1, "configs/ui/ui_mm_opt.xml"

    const-string v2, "configs/ui/ui_mm_opt_16.xml"

    const-string v3, "scripts/ui_load_dialog.script"

    const-string v4, "scripts/ui_main_menu.script"

    const-string v5, "scripts/ui_mm_mp_gamespy.script"

    const-string v6, "scripts/ui_mm_opt_gameplay.script"

    const-string v7, "scripts/ui_mm_opt_main.script"

    const-string v8, "scripts/ui_mm_opt_video_adv.script"

    const-string v9, "scripts/ui_sleep_dialog.script"

    const-string v10, "scripts/ui_mm_opt_controls.script"

    const-string v11, "shaders/r1/effects_wallmarkblend.s"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->GS_SKIP:[Ljava/lang/String;

    .line 78
    const-string v0, "ammo_762x39"

    const-string v1, "\u041f\u0430\u0442\u0440\u043e\u043d\u044b 7,62\u00d739"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "wpn_sks"

    const-string v1, "\u041a\u0430\u0440\u0430\u0431\u0438\u043d \u0421\u041a\u0421"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "wpn_lr300_unoff"

    const-string v1, "\u041b\u0420-300"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "wpn_rg6_unoff"

    const-string v1, "\u0420\u0413-6"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "unofficial_food"

    const-string v1, "\u041d\u043e\u0432\u0430\u044f \u0435\u0434\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "weakened_burer"

    const-string v1, "\u041e\u0441\u043b\u0430\u0431\u043b\u0435\u043d\u043d\u044b\u0439 \u0431\u044e\u0440\u0435\u0440"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "hardcore_mode"

    const-string v1, "\u0425\u0430\u0440\u0434\u043a\u043e\u0440"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->GS_ADDON_NAMES:[[Ljava/lang/String;

    .line 107
    const-string v0, "zaton"

    const-string v1, "\u0417\u0430\u0442\u043e\u043d \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "jupiter"

    const-string v1, "\u042e\u043f\u0438\u0442\u0435\u0440 \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "pripyat"

    const-string v1, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c \u00b7 16 \u043d\u0430 16"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mp_pool"

    const-string v1, "\u0411\u0430\u0441\u0441\u0435\u0439\u043d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "mp_bath"

    const-string v1, "\u0411\u0430\u043d\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "mp_workshop"

    const-string v1, "\u0426\u0435\u0445"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "mp_close_combat"

    const-string v1, "\u0411\u043b\u0438\u0436\u043d\u0438\u0439 \u0431\u043e\u0439"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "mp_sport_center"

    const-string v1, "\u0421\u043f\u043e\u0440\u0442\u043a\u043e\u043c\u043f\u043b\u0435\u043a\u0441"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "mp_darkvalley"

    const-string v1, "\u0422\u0451\u043c\u043d\u0430\u044f \u0434\u043e\u043b\u0438\u043d\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "mp_agroprom"

    const-string v1, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "mp_lost_village"

    const-string v1, "\u0417\u0430\u0431\u0440\u043e\u0448\u0435\u043d\u043d\u0430\u044f \u0434\u0435\u0440\u0435\u0432\u043d\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "mp_factory"

    const-string v1, "\u0417\u0430\u0432\u043e\u0434"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "mp_atp"

    const-string v1, "\u0410\u0422\u041f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "mp_garbage"

    const-string v1, "\u0421\u0432\u0430\u043b\u043a\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "mp_firestation"

    const-string v1, "\u041f\u043e\u0436\u0430\u0440\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "mp_training_camp"

    const-string v1, "\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043e\u0447\u043d\u044b\u0439 \u043b\u0430\u0433\u0435\u0440\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "mp_rembasa"

    const-string v1, "\u0420\u0435\u043c\u0431\u0430\u0437\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "mp_pripyat"

    const-string v1, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "mp_limansk"

    const-string v1, "\u041b\u0438\u043c\u0430\u043d\u0441\u043a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "mp_military1"

    const-string v1, "\u0410\u0440\u043c\u0435\u0439\u0441\u043a\u0438\u0435 \u0441\u043a\u043b\u0430\u0434\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "mp_railroad"

    const-string v1, "\u0416\u0435\u043b\u0435\u0437\u043d\u0430\u044f \u0434\u043e\u0440\u043e\u0433\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "mp_rostok"

    const-string v1, "\u0420\u043e\u0441\u0442\u043e\u043a"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v23

    const-string v0, "mp_autostation"

    const-string v1, "\u0410\u0432\u0442\u043e\u0441\u0442\u0430\u043d\u0446\u0438\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v24

    filled-new-array/range {v2 .. v24}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    .line 118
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

    sput-object v0, Lru/stalker/ts/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    .line 123
    const-string v0, "zaton"

    const-string v1, "dm,tdm"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "jupiter"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "pripyat"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mp_pool"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "mp_firestation"

    const-string v1, "dm,tdm,cta"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "mp_rembasa"

    const-string v1, "dm,tdm,ah"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "mp_sport_center"

    const-string v1, "dm,tdm,ah"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->MP_LIMITED:[[Ljava/lang/String;

    .line 190
    const-string v0, "xpatch_ts_05.db0"

    const-string v1, "content/patches"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "xpatch_ts_05.db1"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "xpatch_ts_05.db2"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "xpatch_ts_05.db3"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "ai.db"

    const-string v1, "content/resources"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "anims.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "configs.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "levels.db0"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "levels.db1"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "levels.db2"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "levels.db3"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "levels.db4"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "levels.db5"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "meshes.db0"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "meshes.db1"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "meshes.db10"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "meshes.db11"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "meshes.db12"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "meshes.db13"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "meshes.db14"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "meshes.db15"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "meshes.db16"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v23

    const-string v0, "meshes.db17"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v24

    const-string v0, "meshes.db18"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v25

    const-string v0, "meshes.db2"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v26

    const-string v0, "meshes.db3"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v27

    const-string v0, "meshes.db4"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v28

    const-string v0, "meshes.db5"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v29

    const-string v0, "meshes.db6"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v30

    const-string v0, "meshes.db7"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v31

    const-string v0, "meshes.db8"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v32

    const-string v0, "meshes.db9"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v33

    const-string v0, "root.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v34

    const-string v0, "scripts.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v35

    const-string v0, "shaders.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v36

    const-string v0, "sounds.db0"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v37

    const-string v0, "sounds.db1"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v38

    const-string v0, "spawns.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v39

    const-string v0, "textures.db0"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v40

    const-string v0, "textures.db1"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v41

    const-string v0, "textures.db10"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v42

    const-string v0, "textures.db11"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v43

    const-string v0, "textures.db12"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v44

    const-string v0, "textures.db13"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v45

    const-string v0, "textures.db14"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v46

    const-string v0, "textures.db15"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v47

    const-string v0, "textures.db16"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v48

    const-string v0, "textures.db17"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v49

    const-string v0, "textures.db18"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v50

    const-string v0, "textures.db19"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v51

    const-string v0, "textures.db2"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v52

    const-string v0, "textures.db20"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v53

    const-string v0, "textures.db21"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v54

    const-string v0, "textures.db22"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v55

    const-string v0, "textures.db3"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v56

    const-string v0, "textures.db4"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v57

    const-string v0, "textures.db5"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v58

    const-string v0, "textures.db6"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v59

    const-string v0, "textures.db7"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v60

    const-string v0, "textures.db8"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v61

    const-string v0, "textures.db9"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v62

    const-string v0, "xlocalization.db"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v63

    filled-new-array/range {v2 .. v63}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->REQUIRED:[[Ljava/lang/String;

    .line 193
    array-length v0, v0

    sput v0, Lru/stalker/ts/GameFiles;->FULL_ARCHIVES:I

    const/4 v0, -0x1

    const/4 v1, -0x2

    const/16 v2, 0x1e

    const/16 v3, 0x2d

    const/16 v4, 0x3c

    .line 196
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->FPS_LIMITS:[I

    .line 197
    const-string v0, "\u042d\u043a\u0440\u0430\u043d"

    const-string v1, "\u0410\u0432\u0442\u043e"

    const-string v2, "30"

    const-string v3, "45"

    const-string v4, "60"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->FPS_NAMES:[Ljava/lang/String;

    .line 207
    const-string v0, "\u0411\u0430\u043b\u0430\u043d\u0441"

    const-string v1, "\u0412\u044b\u0441\u043e\u043a\u043e"

    const-string v2, "\u042d\u043a\u043e\u043d\u043e\u043c\u043d\u043e"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->GFX_NAMES:[Ljava/lang/String;

    .line 211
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

    move-object/from16 v64, v6

    move-object v0, v13

    move-object/from16 v65, v15

    move-object/from16 v66, v20

    move-object/from16 v6, v22

    move-object/from16 v67, v24

    move-object/from16 v68, v29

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

    move-result-object v35

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v36

    move-object/from16 v4, v64

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v37

    move-object/from16 v15, v65

    filled-new-array {v15, v4}, [Ljava/lang/String;

    move-result-object v38

    move-object/from16 v5, v66

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v39

    move-object/from16 v6, v67

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v40

    move-object/from16 v8, v20

    move-object/from16 v7, v68

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v41

    move-object/from16 v9, v18

    filled-new-array {v9, v4}, [Ljava/lang/String;

    move-result-object v42

    move-object/from16 v10, v21

    move-object/from16 v11, v28

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v43

    move-object/from16 v12, v23

    filled-new-array {v12, v11}, [Ljava/lang/String;

    move-result-object v44

    move-object/from16 v13, v26

    filled-new-array {v13, v11}, [Ljava/lang/String;

    move-result-object v45

    const-string v14, "1536"

    move-object/from16 v16, v2

    move-object/from16 v2, v27

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v46

    move-object/from16 v14, v31

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v47

    const-string v8, "4"

    move-object/from16 v14, v33

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v48

    const-string v8, "0.6"

    move-object/from16 v14, v34

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v49

    filled-new-array/range {v35 .. v49}, [[Ljava/lang/String;

    move-result-object v8

    move-object/from16 v17, v8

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

    const-string v0, "st_opt_high"

    filled-new-array {v7, v0}, [Ljava/lang/String;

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

    const-string v0, "4"

    move-object/from16 v1, v33

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v47

    const-string v0, "0.3"

    filled-new-array {v14, v0}, [Ljava/lang/String;

    move-result-object v48

    filled-new-array/range {v34 .. v48}, [[Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    filled-new-array {v1, v2, v0}, [[[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->GFX:[[[Ljava/lang/String;

    .line 278
    const-string v0, "levels"

    const-string v1, "levels.db2"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "patches"

    const-string v2, "xpatch_10.db"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/ts/GameFiles;->FOREIGN:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static aimAssistValue(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 933
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 934
    invoke-static {p0}, Lru/stalker/ts/AimSettings;->assistOn(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lru/stalker/ts/AimSettings;->assistStrength(Landroid/content/SharedPreferences;)F

    move-result p0

    invoke-static {p0}, Lru/stalker/ts/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "0"

    return-object p0
.end method

.method private static apkStamp(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 1086
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 1087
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

    .line 1089
    :catch_0
    const-string p0, "unknown"

    return-object p0
.end method

.method static appdata(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 178
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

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

    .line 984
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    move-object/from16 v2, p0

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 987
    const-string v1, "gpad_slot_mig"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 988
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x0

    .line 989
    const-string v5, "gpad_wpn_next"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 990
    const-string v6, "gpad_next_slot"

    invoke-interface {v1, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 991
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 995
    :cond_1
    invoke-static/range {p1 .. p1}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 996
    const-string v1, ""

    .line 997
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 998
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

    .line 999
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 1000
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_3

    move-object/from16 v17, v1

    move/from16 p0, v2

    goto :goto_4

    .line 1002
    :cond_3
    sget-object v14, Lru/stalker/ts/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v15, v14

    move/from16 p0, v2

    :goto_1
    if-ge v2, v15, :cond_6

    aget-object v16, v14, v2

    .line 1003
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

    .line 1004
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

    .line 1005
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

    .line 1007
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1008
    sget-object v2, Lru/stalker/ts/GamepadActivity;->ACTIONS:[[Ljava/lang/String;

    array-length v4, v2

    move/from16 v5, p0

    :goto_5
    if-ge v5, v4, :cond_d

    aget-object v6, v2, v5

    .line 1009
    invoke-static {v0, v6}, Lru/stalker/ts/GamepadActivity;->binding(Landroid/content/SharedPreferences;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1010
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_b

    invoke-interface {v1, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1011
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

    .line 1015
    :cond_d
    const-string v0, "gpSTART"

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1016
    :cond_e
    const-string v0, "gpLEFT_STICK"

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1017
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1018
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

    .line 1019
    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static applyGraphics(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 896
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 897
    const-string v2, "gfx_v2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 898
    :cond_0
    invoke-static {p0, p1, v0}, Lru/stalker/ts/GameFiles;->applyLegacyGraphics(Landroid/content/Context;Ljava/io/File;Landroid/content/SharedPreferences;)V

    .line 899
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

    .line 903
    sget-object p0, Lru/stalker/ts/GameFiles;->GFX:[[[Ljava/lang/String;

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

    .line 904
    const-string v5, "gfx_applied"

    const/4 v6, -0x1

    invoke-interface {p2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 905
    invoke-interface {p2, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    .line 906
    const-string v8, "gfx_fix_first"

    if-ne v7, v6, :cond_0

    .line 909
    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 910
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 913
    :cond_0
    invoke-interface {p2, v8, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_2

    if-eqz v2, :cond_1

    if-eq v0, v3, :cond_1

    .line 915
    aget-object v2, p0, v0

    invoke-static {p1, v2}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 916
    :cond_1
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v8, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 918
    :cond_2
    const-string v2, "gfx_fix_aniso"

    invoke-interface {p2, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_4

    .line 920
    invoke-static {p1}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 921
    const-string v4, "r__tf_aniso 8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "r__tf_aniso 4"

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 922
    :cond_3
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    if-ne v7, v0, :cond_5

    return-void

    .line 925
    :cond_5
    aget-object p0, p0, v0

    invoke-static {p1, p0}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 926
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static archiveCount(Ljava/io/File;)I
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 391
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 393
    :cond_0
    sget-object v1, Lru/stalker/ts/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v5, v1, v3

    aget-object v6, v5, v0

    invoke-static {p0, v6}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-static {v6, v5}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v4

    :cond_3
    :goto_1
    return v0
.end method

.method static archiveProblem(Ljava/io/File;)Ljava/lang/String;
    .locals 22

    .line 352
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 353
    const-string v0, "\u043f\u0443\u0441\u0442\u043e\u0439 \u0444\u0430\u0439\u043b"

    return-object v0

    .line 354
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x8

    .line 357
    :try_start_1
    new-array v4, v3, [B
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move v8, v5

    move v9, v8

    :goto_0
    cmp-long v10, v6, v0

    .line 358
    const-string v11, "\u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d (\u0447\u0430\u0441\u0442\u043e \u2014 \u00ab\u043e\u0448\u0438\u0431\u043a\u0430 CRC\u00bb \u043f\u0440\u0438 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0435) \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043f\u0435\u0440\u0435\u043a\u0430\u0447\u0430\u0435\u0442 \u0435\u0433\u043e"

    if-gez v10, :cond_5

    const/16 v10, 0x40

    if-gt v9, v10, :cond_6

    const-wide/16 v12, 0x8

    add-long v14, v6, v12

    cmp-long v10, v14, v0

    if-lez v10, :cond_1

    goto/16 :goto_2

    .line 360
    :cond_1
    :try_start_2
    invoke-virtual {v2, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 361
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 362
    aget-byte v10, v4, v5

    int-to-long v10, v10

    const-wide/16 v14, 0xff

    and-long/2addr v10, v14

    const/16 v16, 0x1

    move/from16 p0, v3

    aget-byte v3, v4, v16

    move-wide/from16 v17, v6

    int-to-long v5, v3

    and-long/2addr v5, v14

    shl-long v5, v5, p0

    or-long/2addr v5, v10

    const/4 v3, 0x2

    aget-byte v3, v4, v3

    int-to-long v10, v3

    and-long/2addr v10, v14

    const/16 v3, 0x10

    shl-long/2addr v10, v3

    or-long/2addr v5, v10

    const/4 v7, 0x3

    aget-byte v7, v4, v7

    int-to-long v10, v7

    and-long/2addr v10, v14

    const/16 v7, 0x18

    shl-long/2addr v10, v7

    or-long/2addr v5, v10

    const/4 v10, 0x4

    .line 363
    aget-byte v10, v4, v10

    int-to-long v10, v10

    and-long/2addr v10, v14

    const/16 v19, 0x5

    move/from16 v20, v3

    aget-byte v3, v4, v19

    move/from16 v21, v7

    move/from16 v19, v8

    int-to-long v7, v3

    and-long/2addr v7, v14

    shl-long v7, v7, p0

    or-long/2addr v7, v10

    const/4 v3, 0x6

    aget-byte v3, v4, v3

    int-to-long v10, v3

    and-long/2addr v10, v14

    shl-long v10, v10, v20

    or-long/2addr v7, v10

    const/4 v3, 0x7

    aget-byte v3, v4, v3

    int-to-long v10, v3

    and-long/2addr v10, v14

    shl-long v10, v10, v21

    or-long/2addr v7, v10

    const-wide/32 v10, 0x7fffffff

    and-long/2addr v5, v10

    const-wide/16 v10, 0x1

    cmp-long v3, v5, v10

    if-eqz v3, :cond_3

    const-wide/16 v10, 0x86

    cmp-long v3, v5, v10

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move/from16 v16, v19

    :cond_3
    :goto_1
    add-long/2addr v7, v12

    add-long v6, v17, v7

    cmp-long v3, v6, v0

    if-lez v3, :cond_4

    sub-long/2addr v6, v0

    const-wide/32 v0, 0xfffff

    add-long/2addr v6, v0

    const/16 v0, 0x14

    shr-long v0, v6, v0

    .line 368
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043e\u0431\u0440\u0435\u0437\u0430\u043d, \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u041c\u0411 \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u043d \u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 372
    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    return-object v0

    :cond_4
    add-int/lit8 v9, v9, 0x1

    const/4 v5, 0x0

    move/from16 v3, p0

    move/from16 v8, v16

    goto/16 :goto_0

    :cond_5
    move/from16 v19, v8

    if-eqz v19, :cond_6

    const/4 v11, 0x0

    :cond_6
    :goto_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    return-object v11

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 354
    :try_start_4
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception v0

    .line 373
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

    .line 1208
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

    .line 1210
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
    .locals 17

    move-object/from16 v0, p0

    .line 242
    invoke-static {v0}, Lru/stalker/ts/CocFiles;->active(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lru/stalker/ts/CocFiles;->problem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 243
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 245
    sget-object v3, Lru/stalker/ts/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const-string v7, ": "

    const-string v8, "\u2014 "

    const/16 v9, 0xa

    const/16 v10, 0x2f

    if-ge v6, v4, :cond_4

    aget-object v11, v3, v6

    .line 246
    aget-object v12, v11, v5

    invoke-static {v0, v12}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v12

    const/4 v13, 0x1

    aget-object v14, v11, v13

    invoke-static {v12, v14}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v12

    if-nez v12, :cond_2

    .line 248
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-nez v7, :cond_1

    const-string v7, ""

    goto :goto_1

    :cond_1
    const-string v7, ", "

    :goto_1
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v7, v11, v5

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v7, v11, v13

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 251
    :cond_2
    invoke-static {v12}, Lru/stalker/ts/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 252
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v8, v11, v5

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 255
    :cond_4
    const-string v3, "content/patches"

    const-string v4, "content/language"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    move v6, v5

    :goto_3
    const/4 v11, 0x0

    const/4 v12, 0x2

    if-ge v6, v12, :cond_a

    aget-object v12, v3, v6

    .line 256
    invoke-static {v0, v12}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v13

    if-nez v13, :cond_5

    goto :goto_4

    .line 257
    :cond_5
    invoke-virtual {v13}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    :goto_4
    if-nez v11, :cond_6

    goto :goto_7

    .line 259
    :cond_6
    array-length v13, v11

    move v14, v5

    :goto_5
    if-ge v14, v13, :cond_9

    aget-object v15, v11, v14

    .line 260
    invoke-virtual {v15}, Ljava/io/File;->isFile()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v9, ".db"

    invoke-virtual {v5, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_6

    .line 261
    :cond_7
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 262
    invoke-static {v15}, Lru/stalker/ts/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 263
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_8
    :goto_6
    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x0

    const/16 v9, 0xa

    goto :goto_5

    :cond_9
    :goto_7
    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x0

    const/16 v9, 0xa

    goto :goto_3

    .line 267
    :cond_a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_b

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_b

    return-object v11

    .line 268
    :cond_b
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0421 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b \u0447\u0442\u043e-\u0442\u043e \u043d\u0435 \u0442\u0430\u043a, \u0441 \u043d\u0438\u043c\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f.\n\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_c

    const-string v4, "\u041d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    :cond_c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_d

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 271
    :cond_d
    const-string v1, "\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 content \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u00abTrue Stalker\u00bb \u0432 \u043f\u0430\u043f\u043a\u0443 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u0421\u0431\u043e\u0440\u043a\u0438 \u0438 \u00ab\u043a\u044d\u0448\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0447\u0430\u0441\u0442\u043e \u0431\u044b\u0432\u0430\u044e\u0442 \u043e\u0431\u0440\u0435\u0437\u0430\u043d\u044b \u0438\u043b\u0438 \u043f\u0435\u0440\u0435\u0434\u0435\u043b\u0430\u043d\u044b \u2014 \u0441 \u043d\u0438\u043c\u0438 \u043f\u043e\u0440\u0442 \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442."

    .line 273
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static checkMixed(Ljava/io/File;[Z)Ljava/lang/String;
    .locals 20

    .line 293
    invoke-static/range {p0 .. p0}, Lru/stalker/ts/CocFiles;->active(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 294
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 295
    const-string v3, "content/patches"

    const-string v4, "content/language"

    const-string v5, "content/resources"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    :goto_0
    const/4 v7, 0x3

    if-ge v5, v7, :cond_b

    .line 296
    aget-object v7, v3, v5

    .line 297
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    move-object/from16 v8, p0

    move-object v9, v8

    goto :goto_1

    :cond_1
    move-object/from16 v8, p0

    invoke-static {v8, v7}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    :goto_1
    if-nez v9, :cond_2

    move-object v9, v1

    goto :goto_2

    .line 298
    :cond_2
    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    :goto_2
    if-nez v9, :cond_4

    :cond_3
    move-object/from16 v18, v0

    move-object/from16 v16, v1

    const/16 v17, 0x0

    goto/16 :goto_9

    .line 300
    :cond_4
    array-length v10, v9

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v10, :cond_3

    aget-object v12, v9, v11

    .line 301
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 302
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_a

    const-string v14, ".*\\.x?db[0-9a-z]?$"

    invoke-virtual {v13, v14}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_5

    goto/16 :goto_7

    .line 303
    :cond_5
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    const-string v15, "/"

    if-eqz v14, :cond_6

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v1

    goto :goto_4

    :cond_6
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v16, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 304
    :goto_4
    const-string v1, ".*\\(\\d+\\).*"

    invoke-virtual {v13, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    :cond_7
    sget-object v1, Lru/stalker/ts/GameFiles;->FOREIGN:[[Ljava/lang/String;

    array-length v14, v1

    const/4 v4, 0x0

    const/16 v17, 0x0

    :goto_5
    if-ge v4, v14, :cond_9

    aget-object v18, v1, v4

    const/16 v19, 0x1

    aget-object v6, v18, v17

    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    aget-object v6, v18, v19

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v18, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_8
    move-object/from16 v18, v0

    :goto_6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v18

    goto :goto_5

    :cond_9
    move-object/from16 v18, v0

    goto :goto_8

    :cond_a
    :goto_7
    move-object/from16 v18, v0

    move-object/from16 v16, v1

    const/16 v17, 0x0

    :goto_8
    const/16 v19, 0x1

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v16

    move-object/from16 v0, v18

    goto/16 :goto_3

    :goto_9
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, v16

    move-object/from16 v0, v18

    goto/16 :goto_0

    :cond_b
    const/16 v17, 0x0

    const/16 v19, 0x1

    move-object/from16 v8, p0

    move-object/from16 v18, v0

    move-object/from16 v16, v1

    .line 308
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    return-object v16

    .line 309
    :cond_c
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v8}, Lru/stalker/ts/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v0

    sget v1, Lru/stalker/ts/GameFiles;->FULL_ARCHIVES:I

    if-ge v0, v1, :cond_d

    move/from16 v6, v19

    goto :goto_a

    :cond_d
    move/from16 v6, v17

    :goto_a
    aput-boolean v6, p1, v17

    if-eqz v6, :cond_e

    .line 312
    invoke-static {v2}, Lru/stalker/ts/GameFiles;->lines(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e\u0445\u043e\u0436\u0435, \u0432\u044b\u0431\u0440\u0430\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u2014 \u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb. \u041b\u0430\u0443\u043d\u0447\u0435\u0440\u0443 \u00abTrue Stalker\u00bb \u043d\u0443\u0436\u043d\u044b \u0444\u0430\u0439\u043b\u044b \u0441\u0432\u043e\u0435\u0439 \u0438\u0433\u0440\u044b: \u0430\u0440\u0445\u0438\u0432\u044b \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb \u043e\u043d \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u043d\u0435 \u043c\u043e\u0436\u0435\u0442.\n\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435 \u043f\u0430\u043f\u043a\u0443 \u00abTrue Stalker\u00bb \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 content \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b \u0432 \u043d\u043e\u0432\u0443\u044e \u043f\u0443\u0441\u0442\u0443\u044e \u043f\u0430\u043f\u043a\u0443."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 314
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0435\u0436\u0430\u0442 \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b. \u0414\u0432\u0438\u0436\u043e\u043a \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0432\u0441\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u043f\u0430\u043f\u043a\u0438 \u043f\u043e\u0434\u0440\u044f\u0434, \u043e\u043d\u0438 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u044e\u0442 \u0434\u0440\u0443\u0433 \u0434\u0440\u0443\u0433\u0430 \u2014 \u0438\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0430\u0435\u0442 \u043f\u0440\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0435 \u0438\u043b\u0438 \u043f\u043e\u0441\u0440\u0435\u0434\u0438 \u0438\u0433\u0440\u044b.\n\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 316
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v3, 0xa

    if-nez v1, :cond_f

    const-string v1, "\u0424\u0430\u0439\u043b\u044b \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb \u2014 \u0443 \u00abTrue Stalker\u00bb \u0442\u0430\u043a\u0438\u0445 \u043d\u0435\u0442:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lru/stalker/ts/GameFiles;->lines(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 317
    :cond_f
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    .line 318
    const-string v1, "\u041f\u043e\u0432\u0442\u043e\u0440\u043d\u044b\u0435 \u043a\u043e\u043f\u0438\u0438 \u2014 \u00ab(1)\u00bb, \u00ab(2)\u00bb \u043a \u0438\u043c\u0435\u043d\u0438 \u0434\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u0442 \u0431\u0440\u0430\u0443\u0437\u0435\u0440 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u043e\u0432\u044b\u0439 \u043c\u0435\u043d\u0435\u0434\u0436\u0435\u0440 \u043f\u0440\u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u043d\u043e\u043c \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0438:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    invoke-static/range {v18 .. v18}, Lru/stalker/ts/GameFiles;->lines(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 320
    :cond_10
    const-string v1, "\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u043a\u0430\u0436\u0434\u043e\u0439 \u0438\u0433\u0440\u0435 \u2014 \u0441\u0432\u043e\u044f \u043f\u0430\u043f\u043a\u0430. \u0423\u0434\u0430\u043b\u0438\u0442\u0435 \u0438\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u043f\u043e\u0432\u0442\u043e\u0440\u044b \u0438 \u0444\u0430\u0439\u043b\u044b \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 content \u0437\u0430\u043d\u043e\u0432\u043e \u0438\u0437 \u0441\u0432\u043e\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b \u0432 \u043d\u043e\u0432\u0443\u044e \u043f\u0443\u0441\u0442\u0443\u044e \u043f\u0430\u043f\u043a\u0443 \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0435."

    .line 321
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static coopMode(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 99
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslinger(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 100
    :cond_0
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslingerAddons(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "gs"

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gs:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static coopModeGs(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 104
    const-string v0, "gs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "gs:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x40

    .line 1112
    new-array v1, v0, [B

    .line 1114
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/high16 v2, 0x10000

    .line 1115
    :try_start_1
    new-array v2, v2, [B

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move v6, v5

    .line 1117
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_1

    if-ge v6, v0, :cond_0

    rsub-int/lit8 v8, v6, 0x40

    .line 1119
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 1120
    invoke-static {v2, v5, v1, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v6, v8

    .line 1123
    :cond_0
    invoke-virtual {p1, v2, v5, v7}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v7, v7

    add-long/2addr v3, v7

    goto :goto_0

    .line 1126
    :cond_1
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1127
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1128
    :catch_0
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1129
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

    .line 1131
    :cond_4
    new-array p0, v6, [B

    .line 1132
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move p2, v5

    :goto_1
    if-ge p2, v6, :cond_5

    sub-int v0, v6, p2

    .line 1134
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

    .line 1132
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

    .line 1136
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return v5

    :cond_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 1138
    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    invoke-static {p1, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    :catchall_2
    move-exception p2

    .line 1114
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

    .line 682
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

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

    .line 576
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/high16 v1, 0x10000

    .line 577
    new-array v1, v1, [B

    .line 578
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 580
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

    .line 581
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 582
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    return-wide v0

    :catchall_0
    move-exception p0

    .line 578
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

    .line 1250
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1251
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1252
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lru/stalker/ts/GameFiles;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1254
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method static dmMapAvailable(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 168
    sget-object v0, Lru/stalker/ts/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-static {p0, v5}, Lru/stalker/ts/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    aget-object p0, v4, v2

    return-object p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static dmMapExists(Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    .line 153
    invoke-static {p1}, Lru/stalker/ts/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v3, "levels"

    invoke-direct {v0, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "levels.db0"

    invoke-direct {p1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    if-eqz p0, :cond_2

    .line 154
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

    .line 173
    sget-object v0, Lru/stalker/ts/GameFiles;->DM_MAPS:[[Ljava/lang/String;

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

.method private static extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/ts/GameFiles$Progress;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1094
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1095
    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_1

    .line 1105
    :cond_0
    invoke-static {p2}, Lru/stalker/ts/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 1106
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

    invoke-static {p0, v4, v5, p3, p4}, Lru/stalker/ts/GameFiles;->extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/ts/GameFiles$Progress;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1096
    :cond_1
    :goto_1
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/ts/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 1100
    invoke-static {p0, p1, p2}, Lru/stalker/ts/GameFiles;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p0, p1, p2}, Lru/stalker/ts/GameFiles;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_2

    .line 1101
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

    .line 1102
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

    invoke-interface {p4, p0}, Lru/stalker/ts/GameFiles$Progress;->onProgress(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method static fatalAt(Ljava/lang/String;)I
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 753
    :cond_0
    const-string v0, "FATAL ERROR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    return v0

    .line 754
    :cond_1
    const-string v0, "FATAL EXIT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    const/16 v0, 0x2f

    .line 333
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-lez v0, :cond_2

    .line 335
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v3, p1, v1

    invoke-static {p0, v3}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0

    :cond_2
    if-nez p0, :cond_3

    move-object p0, v2

    goto :goto_1

    .line 338
    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_1
    if-nez p0, :cond_4

    return-object v2

    .line 340
    :cond_4
    array-length v0, p0

    :goto_2
    if-ge v1, v0, :cond_6

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    return-object v3

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    return-object v2
.end method

.method static findGameDir(Landroid/content/Context;Z)Ljava/io/File;
    .locals 17

    .line 485
    invoke-static/range {p0 .. p0}, Lru/stalker/ts/GameFiles;->gameStorageRoots(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 486
    const-string v10, "Download/Stalker CoP"

    const-string v11, "Stalker CoP"

    const-string v1, "Download/TrueStalker"

    const-string v2, "TrueStalker"

    const-string v3, "Download/True Stalker"

    const-string v4, "True Stalker"

    const-string v5, "Download/Call of Pripyat"

    const-string v6, "Call of Pripyat"

    const-string v7, "Games/Call of Pripyat"

    const-string v8, "Download/\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    const-string v9, "\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    .line 495
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v3

    move v6, v4

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    move v8, v4

    :goto_0
    const/16 v9, 0xb

    if-ge v8, v9, :cond_0

    aget-object v9, v1, v8

    .line 496
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 497
    invoke-static {v10}, Lru/stalker/ts/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    .line 498
    sget v11, Lru/stalker/ts/GameFiles;->FULL_ARCHIVES:I

    if-lt v9, v11, :cond_1

    return-object v10

    :cond_1
    if-le v9, v6, :cond_2

    move v6, v9

    move-object v5, v10

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    return-object v5

    .line 502
    :cond_4
    new-instance v1, Ljava/util/ArrayDeque;

    invoke-direct {v1}, Ljava/util/ArrayDeque;-><init>()V

    .line 503
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    .line 504
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 505
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    new-instance v10, Ljava/io/File;

    const-string v11, "Download"

    invoke-direct {v10, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/io/File;

    const-string v12, "Documents"

    invoke-direct {v11, v9, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    filled-new-array {v10, v11, v9}, [Ljava/io/File;

    move-result-object v9

    move v10, v4

    :goto_1
    const/4 v11, 0x3

    if-ge v10, v11, :cond_5

    aget-object v11, v9, v10

    .line 506
    invoke-virtual {v1, v11}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 507
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_6
    move v8, v4

    move v9, v8

    .line 511
    :goto_2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_f

    const/16 v10, 0x5dc

    if-ge v8, v10, :cond_f

    .line 512
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 513
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 515
    :try_start_0
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    .line 516
    :goto_3
    invoke-virtual {v7, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_7

    goto :goto_2

    :cond_7
    add-int/lit8 v8, v8, 0x1

    .line 518
    invoke-static {v10}, Lru/stalker/ts/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v12

    if-le v12, v9, :cond_8

    move-object v3, v10

    move v9, v12

    .line 520
    :cond_8
    sget v13, Lru/stalker/ts/GameFiles;->FULL_ARCHIVES:I

    if-lt v12, v13, :cond_9

    return-object v10

    :cond_9
    const/4 v12, 0x4

    if-lt v11, v12, :cond_b

    :cond_a
    :goto_4
    move-object/from16 p1, v3

    goto :goto_7

    .line 522
    :cond_b
    invoke-virtual {v10}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v12

    if-nez v12, :cond_c

    goto :goto_4

    .line 524
    :cond_c
    array-length v13, v12

    move v14, v4

    :goto_5
    if-ge v14, v13, :cond_a

    aget-object v15, v12, v14

    .line 525
    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 526
    invoke-virtual {v15}, Ljava/io/File;->isDirectory()Z

    move-result v16

    move-object/from16 p1, v3

    if-eqz v16, :cond_e

    const-string v3, "."

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    if-nez v11, :cond_d

    invoke-interface {v0, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const-string v3, "Android"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_6

    .line 527
    :cond_d
    invoke-virtual {v1, v15}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v11, 0x1

    .line 528
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_e
    :goto_6
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, p1

    const/4 v4, 0x0

    goto :goto_5

    :goto_7
    move-object/from16 v3, p1

    const/4 v4, 0x0

    goto/16 :goto_2

    :cond_f
    if-eqz v5, :cond_10

    if-lt v6, v9, :cond_10

    goto :goto_8

    :cond_10
    move-object v5, v3

    :goto_8
    return-object v5
.end method

.method private static findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 345
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    return-object v0

    .line 347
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

.method static fpsAuto(Landroid/content/Context;)Z
    .locals 1

    .line 969
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsValue(Landroid/content/Context;)I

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

    .line 963
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsValue(Landroid/content/Context;)I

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

    .line 976
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fpsValue(Landroid/content/Context;)I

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

    .line 950
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "fps_idx"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 951
    sget-object v0, Lru/stalker/ts/GameFiles;->FPS_LIMITS:[I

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

.method private static fsgame(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 1032
    const-string p0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "$arch_dir_gunslinger$   = false| false| $fs_root$|            ..\\"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\\\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1033
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ";abbreviation           = recurs|notif|  root|                  add|        ext|            description\n$app_data_root$         = true|  false| $fs_root$|            appdata\\\n$arch_dir$              = false| false| $fs_root$\n$game_arch_mp$          = false| false| $fs_root$|            ..\\mp\\\n$arch_dir_resources$    = false| false| $fs_root$|            ..\\content\\resources\\\n$arch_dir_patches$      = false| true|  $fs_root$|            ..\\content\\patches\\\n$arch_dir_language$     = false| true|  $fs_root$|            ..\\content\\language\\\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "$game_data$             = false| true|  $fs_root$|            gamedata\\\n$game_ai$               = true|  false| $game_data$|          ai\\\n$game_spawn$            = true|  false| $game_data$|          spawns\\\n$game_levels$           = true|  false| $game_data$|          levels\\\n$game_meshes$           = true|  true|  $game_data$|          meshes\\|       *.ogf;*.omf|   Game Object files\n$game_anims$            = true|  true|  $game_data$|          anims\\|        *.anm;*.anms|  Animation files\n$game_dm$               = true|  true|  $game_data$|          meshes\\|       *.dm|          Detail Model files\n$game_shaders$          = true|  true|  $game_data$|          shaders\\\n$game_sounds$           = true|  true|  $game_data$|          sounds\\\n$game_textures$         = true|  true|  $game_data$|          textures\\\n$game_config$           = true|  false| $game_data$|          configs\\\n$game_weathers$         = true|  false| $game_config$|        environment\\weathers\n$game_weather_effects$  = true|  false| $game_config$|        environment\\weather_effects\n$textures$              = true|  true|  $game_data$|          textures\\\n$level$                 = false| false| $game_levels$\n$game_scripts$          = true|  false| $game_data$|          scripts\\|      *.script|      Game script files\n$logs$                  = true|  false| $app_data_root$|      logs\\\n$screenshots$           = true|  false| $app_data_root$|      screenshots\\\n$game_saves$            = true|  false| $app_data_root$|      savedgames\\\n$downloads$             = false| false| $app_data_root$\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fsgameFile(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 189
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "fsgame.ltx"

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

    .line 468
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 469
    invoke-static {}, Lru/stalker/ts/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 470
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 471
    const-class v1, Landroid/os/storage/StorageManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/storage/StorageManager;

    if-eqz p0, :cond_2

    .line 473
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

    .line 474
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

    .line 475
    :cond_1
    invoke-virtual {v1}, Landroid/os/storage/StorageVolume;->getDirectory()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 476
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

.method static gunslinger(Ljava/io/File;)Z
    .locals 1

    .line 63
    sget-boolean v0, Lru/stalker/ts/CocFiles;->chosen:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lru/stalker/ts/GameFiles;->gunslingerChosen:Z

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslingerStatus(Ljava/io/File;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static gunslingerAddonNames(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    if-eqz p0, :cond_5

    .line 86
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 87
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 88
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p0, v3

    .line 89
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u00ab"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 90
    sget-object v8, Lru/stalker/ts/GameFiles;->GS_ADDON_NAMES:[[Ljava/lang/String;

    array-length v9, v8

    move v10, v2

    :goto_1
    if-ge v10, v9, :cond_2

    aget-object v11, v8, v10

    aget-object v12, v11, v2

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    const/4 v5, 0x1

    aget-object v5, v11, v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 91
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_3

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    :cond_3
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 94
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :cond_5
    :goto_2
    const-string p0, "\u0431\u0435\u0437 \u0434\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439"

    return-object p0
.end method

.method static gunslingerAddons(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 68
    :cond_0
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslingerDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    .line 69
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 70
    :goto_1
    new-instance p0, Ljava/util/TreeSet;

    invoke-direct {p0}, Ljava/util/TreeSet;-><init>()V

    if-eqz v0, :cond_3

    .line 71
    array-length v1, v0

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 72
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 73
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "guns_mod_"

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, ".db"

    invoke-virtual {v4, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x3

    const/16 v5, 0x9

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 75
    :cond_3
    const-string v0, ","

    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static gunslingerDir(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 46
    const-string v0, "gunslinger"

    invoke-static {p0, v0}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static gunslingerStatus(Ljava/io/File;)I
    .locals 6

    .line 50
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslingerDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 51
    :cond_0
    const-string v0, "guns_data_plaintext.db"

    invoke-static {p0, v0}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x4

    .line 53
    new-array v2, v1, [B

    .line 54
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    :try_start_1
    invoke-virtual {v3, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result p0

    const/4 v4, 0x1

    if-ne p0, v1, :cond_2

    aget-byte p0, v2, v0

    const/16 v1, 0x4d

    if-ne p0, v1, :cond_2

    aget-byte p0, v2, v4

    const/16 v1, 0x53

    if-ne p0, v1, :cond_2

    const/4 p0, 0x2

    aget-byte v1, v2, p0

    const/16 v5, 0x43

    if-ne v1, v5, :cond_2

    const/4 v1, 0x3

    aget-byte v1, v2, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v2, 0x46

    if-ne v1, v2, :cond_2

    .line 56
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    return p0

    :cond_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return v4

    :catchall_0
    move-exception p0

    .line 54
    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return v0
.end method

.method static hasForeign(Ljava/io/File;)Z
    .locals 7

    .line 282
    sget-object v0, Lru/stalker/ts/GameFiles;->FOREIGN:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-static {p0, v5}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-static {v5, v4}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_0

    return v6

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static hiddenGunslingerSaves(Ljava/io/File;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 182
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslinger(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 183
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, "openxray_gs"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "appdata"

    invoke-direct {v2, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "savedgames"

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 185
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_2

    aget-object v3, p0, v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".sav"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2

    :cond_3
    :goto_1
    return v0
.end method

.method static isSpArena(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 164
    const-string v0, "zaton|jupiter|pripyat"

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
    .locals 11

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 380
    sget-object v2, Lru/stalker/ts/GameFiles;->REQUIRED:[[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, ""

    if-ge v5, v3, :cond_4

    aget-object v7, v2, v5

    .line 381
    aget-object v8, v7, v4

    invoke-static {p0, v8}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    const/4 v9, 0x1

    aget-object v10, v7, v9

    invoke-static {v8, v10}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    .line 382
    const-string v10, ", "

    if-nez v8, :cond_1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    :cond_0
    move-object v6, v10

    :goto_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v7, v9

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 383
    :cond_1
    invoke-static {v8}, Lru/stalker/ts/GameFiles;->archiveProblem(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-nez v8, :cond_2

    goto :goto_2

    :cond_2
    move-object v6, v10

    :goto_2
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v7, v9

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 385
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
    move-object p0, v6

    .line 386
    :goto_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_5

    :cond_6
    const-string v6, "; "

    :goto_5
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 713
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 714
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 715
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const-wide/16 v3, 0x7d0

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sub-long v7, p1, v3

    cmp-long v2, v5, v7

    if-ltz v2, :cond_0

    .line 716
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 717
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

    .line 719
    :cond_0
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 722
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

    .line 723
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

    .line 724
    invoke-static {p0, v2}, Lru/stalker/ts/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "fast exit"

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v5

    .line 727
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

    .line 728
    :cond_2
    const-string v2, "\u0418\u0433\u0440\u0430 \u0443\u043f\u0430\u043b\u0430 \u0435\u0449\u0451 \u0434\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0434\u0432\u0438\u0436\u043a\u0430, \u043b\u043e\u0433 \u043d\u0435 \u0443\u0441\u043f\u0435\u043b \u043f\u043e\u044f\u0432\u0438\u0442\u044c\u0441\u044f. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u044d\u0442\u043e \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0435 \u0438\u043b\u0438 \u0447\u0443\u0436\u0438\u0435 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b. \u0415\u0441\u043b\u0438 \u0444\u0430\u0439\u043b\u044b \u0442\u043e\u0447\u043d\u043e \u0441\u0432\u043e\u0438 \u0438 \u0446\u0435\u043b\u044b\u0435 \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u0432\u0435\u0441\u044c \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442 \u0446\u0435\u043b\u0438\u043a\u043e\u043c, \u0441\u043e \u0441\u0442\u0440\u043e\u043a\u0430\u043c\u0438 #00, #01 \u0438 \u0434\u0430\u043b\u044c\u0448\u0435.\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-eqz p0, :cond_5

    .line 732
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v8, p1, v3

    cmp-long v2, v6, v8

    if-ltz v2, :cond_5

    const/16 p1, 0x3c

    .line 733
    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p1

    .line 734
    invoke-static {p1}, Lru/stalker/ts/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_4

    .line 735
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 736
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7

    const-string p1, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u043b\u043e\u0433\u0430:\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x19

    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 739
    :cond_5
    new-instance p0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const-string v2, "early.txt"

    invoke-direct {p0, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 740
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long/2addr p1, v3

    cmp-long p1, v6, p1

    if-ltz p1, :cond_7

    const/16 p1, 0x28

    .line 741
    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0

    .line 742
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_6

    .line 743
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 744
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_7

    const-string p1, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0440\u0430\u043d\u043d\u0435\u0433\u043e \u0436\u0443\u0440\u043d\u0430\u043b\u0430:\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 747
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

    .line 672
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 675
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 676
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

    .line 877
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
    const-wide/16 v2, 0x1b58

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

    .line 883
    :cond_6
    invoke-static {p0}, Lru/stalker/ts/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    const-string p2, "texture_lod"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_7

    goto :goto_2

    .line 885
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

    .line 887
    :cond_8
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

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

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 327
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

    .line 328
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

    .line 329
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

    .line 1225
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 1227
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 1228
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

    .line 1229
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lru/stalker/ts/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_2

    .line 1230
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

    .line 557
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_2

    .line 559
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 560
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

    .line 561
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v2, v3, p2}, Lru/stalker/ts/GameFiles;->listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_1

    .line 562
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

    .line 667
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "appdata/logs"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static lookSmooth(Landroid/content/Context;)I
    .locals 2

    .line 958
    const-string v0, "launcher_ts"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "look_smooth"

    const/16 v1, 0x32

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v0, 0x64

    .line 959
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

    .line 586
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_3

    .line 588
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p0, v1

    .line 589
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

    .line 590
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v2, v3, p2}, Lru/stalker/ts/GameFiles;->manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    goto :goto_2

    .line 591
    :cond_2
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x7c

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lru/stalker/ts/GameFiles;->crcOf(Ljava/io/File;)J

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

    .line 943
    const-string v1, "fps_unlimited_1025"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 944
    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 945
    const-string v1, "fps_idx"

    const/4 v2, 0x4

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v3, 0x3

    if-ne p0, v3, :cond_1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 946
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static migrateGlStrictOff(Landroid/content/SharedPreferences;)V
    .locals 3

    .line 938
    const-string v0, "gl_strict_off_1102"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 939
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

    .line 1258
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

    .line 1236
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1237
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1238
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1239
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1240
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1241
    :cond_1
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1243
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

    .line 1245
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method static mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 134
    sget-object v0, Lru/stalker/ts/GameFiles;->MP_LIMITED:[[Ljava/lang/String;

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

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    sget-object v1, Lru/stalker/ts/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    invoke-static {v6, p0}, Lru/stalker/ts/GameFiles;->mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 141
    sget-object v1, Lru/stalker/ts/GameFiles;->DM_MAPS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    invoke-static {p0, v6}, Lru/stalker/ts/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    aget-object v6, v5, v3

    invoke-static {v6, p1}, Lru/stalker/ts/GameFiles;->mpMapSupports(Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 129
    sget-object v0, Lru/stalker/ts/GameFiles;->MP_TYPES:[[Ljava/lang/String;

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

    .line 407
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 408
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

    .line 409
    :cond_1
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x7

    if-eqz v0, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 410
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

    .line 411
    :cond_3
    invoke-static {}, Lru/stalker/ts/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 412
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

    .line 413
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

    .line 414
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 415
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

    .line 416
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

    .line 417
    :cond_8
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p0

    if-nez p0, :cond_9

    .line 419
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 420
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    if-lez v1, :cond_9

    return-object p0

    :cond_9
    return-object v0
.end method

.method static overlayChanged(Landroid/content/Context;Ljava/io/File;)Z
    .locals 10

    .line 622
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 623
    invoke-static {p0, v0}, Lru/stalker/ts/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 624
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return v1

    .line 626
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_5

    aget-object v3, p0, v2

    .line 627
    const-string v4, "\\|"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 628
    array-length v4, v3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_1

    goto :goto_1

    .line 629
    :cond_1
    new-instance v4, Ljava/io/File;

    aget-object v5, v3, v1

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 630
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 631
    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const/4 v7, 0x1

    aget-object v8, v3, v7

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v5, v5, v8

    if-nez v5, :cond_4

    invoke-static {v4}, Lru/stalker/ts/GameFiles;->crcOf(Ljava/io/File;)J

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

    .line 640
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 641
    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v2, "gamedata"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 642
    invoke-static {p0, v1}, Lru/stalker/ts/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 643
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 645
    :cond_0
    :try_start_0
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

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

    .line 646
    const-string v5, "\\|"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 647
    array-length v5, v4

    const/4 v6, 0x3

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 648
    :cond_1
    new-instance v5, Ljava/io/File;

    aget-object v6, v4, v2

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 649
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 650
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const/4 v8, 0x1

    aget-object v8, v4, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-nez v6, :cond_3

    invoke-static {v5}, Lru/stalker/ts/GameFiles;->crcOf(Ljava/io/File;)J

    move-result-wide v5

    const/4 v7, 0x2

    aget-object v7, v4, v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-eqz v5, :cond_4

    .line 651
    :cond_3
    aget-object v4, v4, v2

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 652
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

    .line 597
    new-instance v0, Ljava/io/File;

    const-string v1, "files_ts"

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

    .line 572
    new-instance v0, Ljava/io/File;

    const-string v1, "files_ts"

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

    .line 568
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lru/stalker/ts/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static overlayShadersComplete(Landroid/content/Context;Ljava/io/File;)Z
    .locals 6

    .line 541
    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 542
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 543
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 544
    new-instance v2, Ljava/io/File;

    const-string v3, "shaders"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v0}, Lru/stalker/ts/GameFiles;->listTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 545
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return v1

    .line 547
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

    .line 548
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_2

    goto :goto_1

    .line 550
    :cond_2
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 551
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

    .line 663
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/ts/CocFiles;->active(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "openxray_coc"

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->gunslinger(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "openxray_gs"

    goto :goto_0

    :cond_1
    const-string v1, "openxray"

    :goto_0
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/ts/GameFiles$Progress;)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    .line 783
    invoke-static {v1}, Lru/stalker/ts/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 784
    invoke-static {v1}, Lru/stalker/ts/GameFiles;->gunslinger(Ljava/io/File;)Z

    move-result v4

    .line 785
    new-instance v5, Ljava/io/File;

    const-string v6, "gamedata"

    invoke-direct {v5, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 786
    invoke-static {v1}, Lru/stalker/ts/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    .line 787
    new-instance v7, Ljava/io/File;

    const-string v8, "logs"

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/ts/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 788
    new-instance v7, Ljava/io/File;

    const-string v8, "savedgames"

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/ts/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 789
    new-instance v7, Ljava/io/File;

    const-string v9, "screenshots"

    invoke-direct {v7, v6, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/ts/GameFiles;->mkdirs(Ljava/io/File;)V

    .line 791
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/ts/CloudSaves;->normalizeNames(Ljava/io/File;)I

    .line 793
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->apkStamp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 794
    new-instance v8, Ljava/io/File;

    const-string v9, ".overlay_stamp"

    invoke-direct {v8, v3, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 797
    new-instance v9, Ljava/io/File;

    const-string v10, "shaders/gl"

    invoke-direct {v9, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 798
    invoke-virtual {v9}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v9, :cond_0

    .line 799
    array-length v9, v9

    const/16 v12, 0x64

    if-le v9, v12, :cond_0

    invoke-static {v0, v5}, Lru/stalker/ts/GameFiles;->overlayShadersComplete(Landroid/content/Context;Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_0

    move v9, v10

    goto :goto_0

    :cond_0
    move v9, v11

    .line 800
    :goto_0
    new-instance v12, Ljava/io/File;

    const-string v13, ".mods_keep"

    invoke-direct {v12, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 802
    invoke-virtual {v12}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v8}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v5, v12}, Lru/stalker/ts/GameFiles;->restoreUserFiles(Ljava/io/File;Ljava/io/File;)V

    .line 803
    :cond_1
    invoke-static {v8}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    if-nez v9, :cond_5

    .line 804
    :cond_2
    const-string v3, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-interface {v2, v3}, Lru/stalker/ts/GameFiles$Progress;->onProgress(Ljava/lang/String;)V

    .line 805
    invoke-static {v0, v5, v12}, Lru/stalker/ts/GameFiles;->stashUserFiles(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 806
    invoke-static {v5}, Lru/stalker/ts/GameFiles;->deleteTree(Ljava/io/File;)V

    .line 807
    filled-new-array {v11}, [I

    move-result-object v3

    .line 808
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v9

    const-string v13, "ts/overlay"

    invoke-static {v9, v13, v5, v3, v2}, Lru/stalker/ts/GameFiles;->extractTree(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;[ILru/stalker/ts/GameFiles$Progress;)V

    if-eqz v4, :cond_3

    .line 809
    sget-object v2, Lru/stalker/ts/GameFiles;->GS_SKIP:[Ljava/lang/String;

    array-length v3, v2

    move v9, v11

    :goto_1
    if-ge v9, v3, :cond_3

    aget-object v13, v2, v9

    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v5, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 810
    :cond_3
    invoke-static {v1}, Lru/stalker/ts/CocFiles;->active(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v0, v1, v5}, Lru/stalker/ts/CocFiles;->overlay(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    .line 811
    :cond_4
    invoke-static {v0, v5}, Lru/stalker/ts/GameFiles;->writeOverlayManifest(Landroid/content/Context;Ljava/io/File;)V

    .line 812
    invoke-static {v8, v7}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 813
    invoke-static {v5, v12}, Lru/stalker/ts/GameFiles;->restoreUserFiles(Ljava/io/File;Ljava/io/File;)V

    .line 816
    :cond_5
    invoke-static {v1}, Lru/stalker/ts/GameFiles;->fsgameFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    if-eqz v4, :cond_6

    .line 817
    invoke-static {v1}, Lru/stalker/ts/GameFiles;->gunslingerDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_6
    const/4 v3, 0x0

    :goto_2
    invoke-static {v3}, Lru/stalker/ts/GameFiles;->fsgame(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 818
    invoke-static {v1}, Lru/stalker/ts/CocFiles;->active(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 819
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 820
    const-string v7, "\n"

    invoke-virtual {v3, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v7, v3

    move v8, v11

    :goto_3
    if-ge v8, v7, :cond_a

    aget-object v9, v3, v8

    .line 821
    const-string v12, "$arch_dir"

    invoke-virtual {v9, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "$game_arch_mp$"

    invoke-virtual {v9, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_7

    goto :goto_4

    .line 823
    :cond_7
    const-string v12, "$game_data$"

    invoke-virtual {v9, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_8

    const-string v12, "$arch_dir$ = true| false| $fs_root$| ..\\"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 824
    invoke-static {v1}, Lru/stalker/ts/CocFiles;->dir(Ljava/io/File;)Ljava/io/File;

    move-result-object v12

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\\\n"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 825
    :cond_8
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0xa

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_9
    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 827
    :cond_a
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 829
    :cond_b
    invoke-static {v1}, Lru/stalker/ts/CocFiles;->active(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_c

    invoke-static {v1, v3}, Lru/stalker/ts/GameFiles;->withShopPacks(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 830
    :cond_c
    invoke-static {v2, v3}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 831
    invoke-static {v2}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {v2, v3}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 832
    :cond_d
    new-instance v1, Ljava/io/File;

    const-string v2, "user.ltx"

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    .line 833
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v7

    long-to-double v7, v7

    const-wide/high16 v12, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v7, v12

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    .line 834
    const-string v3, "launcher_ts"

    const/4 v5, 0x4

    invoke-virtual {v0, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    const-wide/16 v15, 0x4

    if-nez v1, :cond_10

    .line 835
    const-string v12, "gfx_idx"

    invoke-interface {v9, v12}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_10

    const-wide/16 v17, 0x6

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    cmp-long v14, v7, v15

    if-gtz v14, :cond_e

    move v14, v11

    goto :goto_5

    :cond_e
    cmp-long v14, v7, v17

    if-gtz v14, :cond_f

    move v14, v10

    goto :goto_5

    :cond_f
    const/4 v14, 0x2

    :goto_5
    invoke-interface {v13, v12, v14}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_6

    :cond_10
    const-wide/16 v17, 0x6

    .line 836
    :goto_6
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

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

    .line 839
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->fpsLimit(Landroid/content/Context;)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    const-string v14, "rs_fps_limit"

    filled-new-array {v14, v13}, [Ljava/lang/String;

    move-result-object v20

    .line 840
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->fpsVSync(Landroid/content/Context;)Z

    move-result v13

    const-string v14, "off"

    if-eqz v13, :cond_11

    const-string v13, "on"

    goto :goto_7

    :cond_11
    move-object v13, v14

    :goto_7
    move-wide/from16 v26, v15

    const-string v15, "rs_v_sync"

    filled-new-array {v15, v13}, [Ljava/lang/String;

    move-result-object v21

    const-string v13, "rs_refresh_60hz"

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v22

    .line 842
    invoke-virtual {v0, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v5, "keep_gfx"

    .line 843
    invoke-interface {v3, v5, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_12

    const-string v3, "0"

    goto :goto_8

    :cond_12
    const-string v3, "-1"

    :goto_8
    const-string v5, "rs_perf_pressure_force"

    filled-new-array {v5, v3}, [Ljava/lang/String;

    move-result-object v23

    const-string v3, "mobile_aim_assist"

    .line 846
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->aimAssistValue(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/String;

    move-result-object v24

    .line 848
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->lookSmooth(Landroid/content/Context;)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v3, v5

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v5

    invoke-static {v3}, Lru/stalker/ts/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object v3

    const-string v5, "mouse_smooth"

    filled-new-array {v5, v3}, [Ljava/lang/String;

    move-result-object v25

    filled-new-array/range {v19 .. v25}, [[Ljava/lang/String;

    move-result-object v3

    .line 836
    invoke-static {v12, v3}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    if-nez v1, :cond_16

    cmp-long v1, v7, v26

    if-gtz v1, :cond_13

    move v12, v11

    goto :goto_9

    :cond_13
    cmp-long v1, v7, v17

    if-gtz v1, :cond_14

    move v12, v10

    goto :goto_9

    :cond_14
    const/4 v12, 0x2

    .line 853
    :goto_9
    invoke-static {v12}, Lru/stalker/ts/GameSettings;->preset(I)Ljava/util/Map;

    move-result-object v1

    .line 854
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    new-array v3, v3, [[Ljava/lang/String;

    .line 856
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    add-int/lit8 v7, v11, 0x1

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    filled-new-array {v8, v5}, [Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v11

    move v11, v7

    goto :goto_a

    .line 857
    :cond_15
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v3}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 858
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "gfx_v2"

    invoke-interface {v1, v3, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 861
    :cond_16
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lru/stalker/ts/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "renderer"

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    .line 862
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "renderer_r3"

    filled-new-array {v3, v5}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [[Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/ts/GameFiles;->setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V

    .line 863
    :cond_17
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/ts/GameFiles;->applyGamepad(Landroid/content/Context;Ljava/io/File;)V

    .line 864
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/ts/GameFiles;->applyGraphics(Landroid/content/Context;Ljava/io/File;)V

    .line 866
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/ts/GameSettings;->migrateGamepadY(Landroid/content/Context;Ljava/io/File;)V

    .line 867
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/ts/GameSettings;->applyPending(Landroid/content/Context;Ljava/io/File;)V

    .line 868
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/ts/GameSettings;->migrateSunShadows(Landroid/content/Context;Ljava/io/File;)V

    .line 869
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/ts/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v2

    invoke-static {v1, v2, v3, v4}, Lru/stalker/ts/GameFiles;->limitTextures(Ljava/io/File;JZ)V

    return-void
.end method

.method static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 6

    .line 1262
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1263
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1264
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

    .line 1266
    invoke-virtual {v0, v2, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_1

    add-int/2addr v4, v5

    goto :goto_0

    .line 1267
    :cond_1
    new-instance p0, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1268
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1263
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

.method static restoreLevelsDb0(Ljava/io/File;)Ljava/lang/String;
    .locals 11

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    if-eqz p0, :cond_d

    .line 433
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_5

    .line 434
    :cond_1
    const-string v1, "levels"

    invoke-static {p0, v1}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "levels.db0"

    invoke-static {v2, v3}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v0

    .line 435
    :cond_2
    invoke-static {}, Lru/stalker/ts/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 436
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object v5, p0

    :goto_0
    if-eqz v5, :cond_4

    .line 438
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-gt v6, v7, :cond_3

    goto :goto_1

    .line 437
    :cond_3
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    goto :goto_0

    .line 441
    :cond_4
    :goto_1
    new-instance v5, Ljava/io/File;

    const-string v6, "Download"

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 442
    new-instance v5, Ljava/io/File;

    const-string v6, "Documents"

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 443
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 444
    const-string v5, "db"

    invoke-static {v4, v5}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {v4, v1}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {v4, v3}, Lru/stalker/ts/GameFiles;->findIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 445
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x6400000

    cmp-long v5, v5, v7

    if-gez v5, :cond_6

    goto :goto_2

    .line 446
    :cond_6
    invoke-static {p0, v1}, Lru/stalker/ts/GameFiles;->findDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_7

    .line 447
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 448
    :cond_7
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 449
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/32 v9, 0x29f7d90f

    cmp-long v7, v7, v9

    if-nez v7, :cond_c

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-eqz v5, :cond_c

    :cond_8
    invoke-virtual {v4, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 450
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_9

    move-object v1, v0

    goto :goto_3

    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    :goto_3
    if-nez p0, :cond_a

    goto :goto_4

    .line 451
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    :goto_4
    if-eqz v0, :cond_b

    .line 452
    array-length v0, v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_b

    if-eqz v1, :cond_b

    .line 453
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 454
    array-length p0, p0

    if-nez p0, :cond_b

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 456
    :cond_b
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "levels.db0 restored: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " -> "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "stalker"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412\u0435\u0440\u043d\u0443\u043b\u0438 \u043d\u0430 \u043c\u0435\u0441\u0442\u043e \u0444\u0430\u0439\u043b levels/levels.db0: \u0435\u0433\u043e \u0443\u043d\u0451\u0441 \u0432 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u043b\u0430\u0443\u043d\u0447\u0435\u0440 Anomaly \u043f\u0440\u0438 \u043f\u043e\u0438\u0441\u043a\u0435 \u0441\u0432\u043e\u0435\u0439 \u043f\u0430\u043f\u043a\u0438."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 459
    :cond_c
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/32 v9, 0x28137922

    cmp-long v5, v7, v9

    if-eqz v5, :cond_5

    .line 460
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    .line 461
    invoke-virtual {v6}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0424\u0430\u0439\u043b\u0430 levels/levels.db0 \u043d\u0435\u0442, \u043d\u043e \u043f\u043e\u0445\u043e\u0436\u0438\u0439 \u043b\u0435\u0436\u0438\u0442 \u0432 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u2014 \u0435\u0433\u043e \u043c\u043e\u0433 \u0443\u043d\u0435\u0441\u0442\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 Anomaly. \u0415\u0441\u043b\u0438 \u044d\u0442\u043e \u0444\u0430\u0439\u043b \u044d\u0442\u043e\u0439 \u0438\u0433\u0440\u044b, \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0438\u0442\u0435 \u0435\u0433\u043e \u0432 "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    :goto_5
    return-object v0
.end method

.method private static restoreUserFiles(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1217
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1218
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1219
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/ts/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1220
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

    invoke-static {v2, v3}, Lru/stalker/ts/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    .line 1221
    :cond_1
    invoke-static {p1}, Lru/stalker/ts/GameFiles;->deleteTree(Ljava/io/File;)V

    return-void
.end method

.method private static setUserSettings(Ljava/io/File;[[Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1065
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1066
    const-string v0, "rs_fullscreen on\nrs_always_active on\nmouse_sens 0.12\n"

    .line 1067
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1068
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

    .line 1069
    :cond_2
    array-length v0, p1

    move v2, v3

    :goto_1
    if-ge v2, v0, :cond_6

    aget-object v4, p1, v2

    move v5, v3

    move v6, v5

    .line 1071
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    const-string v8, " "

    const/4 v9, 0x1

    if-ge v5, v7, :cond_4

    .line 1072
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

    .line 1073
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

    .line 1077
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

    .line 1079
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1080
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

    .line 1081
    :cond_7
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static stashUnknownContent(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 1197
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1198
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1199
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/ts/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1200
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

    .line 1201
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

    .line 1203
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "ts/overlay"

    invoke-static {v2, v3, v1}, Lru/stalker/ts/GameFiles;->assetExists(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lru/stalker/ts/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private static stashUserFiles(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .locals 16

    move-object/from16 v0, p1

    .line 1154
    const-string v1, "|"

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 1155
    :cond_0
    invoke-static/range {p0 .. p1}, Lru/stalker/ts/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 1156
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1158
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v5, ".overlay_manifest.txt"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v2, :cond_2

    .line 1159
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-static {v3}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_3

    .line 1161
    invoke-static/range {p0 .. p2}, Lru/stalker/ts/GameFiles;->stashUnknownContent(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    return-void

    .line 1164
    :cond_3
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1165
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

    .line 1166
    const-string v10, "\\|"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 1167
    array-length v10, v9

    const/4 v11, 0x3

    if-eq v10, v11, :cond_4

    goto :goto_2

    .line 1168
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

    .line 1170
    :cond_5
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    goto/16 :goto_4

    .line 1171
    :cond_6
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1172
    invoke-static/range {p0 .. p1}, Lru/stalker/ts/GameFiles;->overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 1173
    invoke-virtual {v5, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 1174
    :cond_7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1175
    const-string v5, ""

    invoke-static {v0, v5, v4}, Lru/stalker/ts/GameFiles;->listRel(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    .line 1176
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1177
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1178
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [J

    if-eqz v9, :cond_8

    .line 1180
    :try_start_1
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v10

    aget-wide v12, v9, v6

    cmp-long v10, v10, v12

    if-nez v10, :cond_8

    invoke-static {v7}, Lru/stalker/ts/GameFiles;->crcOf(Ljava/io/File;)J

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

    .line 1182
    const-string v10, "shaders/"

    invoke-virtual {v5, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_3

    :cond_9
    if-eqz v9, :cond_a

    .line 1183
    :try_start_2
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v7}, Lru/stalker/ts/GameFiles;->crcOf(Ljava/io/File;)J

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

    .line 1184
    :catch_2
    :cond_a
    new-instance v9, Ljava/io/File;

    move-object/from16 v10, p2

    invoke-direct {v9, v10, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7, v9}, Lru/stalker/ts/GameFiles;->moveFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_3

    :cond_b
    :goto_4
    return-void
.end method

.method static storageRoot()Ljava/io/File;
    .locals 1

    .line 238
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static tail(Ljava/io/File;I)Ljava/lang/String;
    .locals 5

    if-eqz p0, :cond_4

    .line 758
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 759
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 760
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

    .line 762
    :cond_1
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 763
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 764
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p1, :cond_1

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 766
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 769
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "\n\n"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 770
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

    .line 771
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p1

    .line 760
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

    .line 767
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

    .line 758
    :cond_4
    :goto_3
    const-string p0, "\u041b\u043e\u0433\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442 \u2014 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u043b\u0430\u0441\u044c."

    return-object p0
.end method

.method static totalRam(Landroid/content/Context;)J
    .locals 2

    .line 1023
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1024
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1025
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    return-wide v0
.end method

.method static tracedExplanation(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    .line 700
    const-string v0, "zygote"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 702
    const-string p0, "\u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441 Zygote (\u0438\u0437 \u043d\u0435\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u044e\u0442\u0441\u044f \u0432\u0441\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f)"

    goto :goto_0

    :cond_0
    const-string p0, "\u043f\u043e\u0441\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441"

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0427\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434 \u043f\u043e\u0441\u043b\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u043a \u0438\u0433\u0440\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0441\u044f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0438 \u0437\u0430\u043c\u043e\u0440\u043e\u0437\u0438\u043b \u0435\u0451. \u0412 \u043e\u0431\u044b\u0447\u043d\u043e\u043c Android \u0442\u0430\u043a \u043d\u0435 \u0431\u044b\u0432\u0430\u0435\u0442 \u2014 \u0442\u0430\u043a \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442:\n\u2022 \u043f\u0440\u0430\u0432\u0430 \u0441\u0443\u043f\u0435\u0440\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u0435\u043b\u044f (Magisk, KernelSU, APatch) \u0441 \u043c\u043e\u0434\u0443\u043b\u044f\u043c\u0438 Zygisk \u0438\u043b\u0438 LSPosed;\n\u2022 \u043c\u043e\u0434\u0443\u043b\u0438 \u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u044e\u0442 \u0441\u0447\u0451\u0442\u0447\u0438\u043a \u043a\u0430\u0434\u0440\u043e\u0432, \u00ab\u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u044e\u0442\u00bb FPS \u0438\u043b\u0438 \u00ab\u0443\u0441\u043a\u043e\u0440\u044f\u044e\u0442\u00bb \u0438\u0433\u0440\u044b.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c:\n1. \u0414\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0438\u0433\u0440\u0443 \u0432 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f: DenyList \u0432 Magisk \u0438\u043b\u0438 \u00ab\u0438\u0441\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0434\u0443\u043b\u0438\u00bb \u0432 KernelSU/APatch \u2014 \u043f\u0430\u043a\u0435\u0442 ru.stalker.cop (\u0438\u0433\u0440\u0430 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0435 ru.stalker.cop:game).\n2. \u0418\u043b\u0438 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0442\u0430\u043a\u0438\u0435 \u043c\u043e\u0434\u0443\u043b\u0438, \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u043e \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u0441\u043d\u043e\u0432\u0430.\n\n\u0418\u0433\u0440\u0430 \u043d\u0430 \u0442\u0430\u043a\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0441\u0430\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u043d\u0435 \u0432\u0438\u0441\u0435\u0442\u044c \u043d\u0430 \u0437\u0430\u0441\u0442\u044b\u0432\u0448\u0435\u043c \u044d\u043a\u0440\u0430\u043d\u0435."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static tracedNote(Ljava/io/File;J)Ljava/lang/String;
    .locals 6

    .line 691
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/ts/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    const-string v1, "hang.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 692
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

    .line 693
    :cond_0
    invoke-static {v0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 694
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

    .line 1300
    new-instance v0, Ljava/io/File;

    const-string v1, "db/mobile_mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 1301
    :cond_0
    const-string p0, "\n$arch_dir"

    invoke-virtual {p1, p0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0xa

    add-int/lit8 p0, p0, 0x1

    .line 1303
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    if-gez p0, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 p0, p0, 0x1

    const/4 v0, 0x0

    .line 1306
    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "$arch_dir_mobile_mods$  = true|  false| $fs_root$|            ..\\db\\mobile_mods\\\n"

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

    .line 602
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 603
    const-string v1, ""

    invoke-static {p1, v1, v0}, Lru/stalker/ts/GameFiles;->manifestWalk(Ljava/io/File;Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 604
    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->overlayManifest(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 608
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, ".overlay_manifest.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 609
    :catch_0
    :try_start_2
    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->overlayHistory(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 610
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 611
    invoke-static {p0}, Lru/stalker/ts/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v2, 0x0

    .line 612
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

    .line 613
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

    .line 614
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 615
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

    .line 616
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/ts/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V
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

    .line 1274
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 1275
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

    .line 1278
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1279
    :try_start_1
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1280
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1281
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1282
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

    .line 1285
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1286
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 1278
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

    .line 1285
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1286
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1287
    :cond_1
    throw p0

    .line 1285
    :catch_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    :goto_2
    if-eqz v1, :cond_3

    goto :goto_3

    .line 1289
    :cond_3
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1290
    :try_start_5
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1291
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1292
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    :goto_3
    return-void

    :catchall_3
    move-exception p0

    .line 1289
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
