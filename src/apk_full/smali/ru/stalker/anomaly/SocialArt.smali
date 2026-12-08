.class final Lru/stalker/anomaly/SocialArt;
.super Ljava/lang/Object;
.source "SocialArt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SocialArt$Nine;
    }
.end annotation


# static fields
.field static final ALL_PORTRAITS:I = 0xe6

.field static final AMBER:I = -0x1776c4

.field static final AMBER_HI:I = -0x54981

.field private static final AVATARS:[I

.field static final CARD:[I

.field static final CLAN_COLORS:[I

.field static final CLAN_FRAMES:[I

.field static final CLAN_FRAME_NAMES:[Ljava/lang/String;

.field static final COND:Landroid/graphics/Typeface;

.field static final COND_IT:Landroid/graphics/Typeface;

.field static final COND_REG:Landroid/graphics/Typeface;

.field static final CREAM:I = -0x1c2c14

.field static final CUSTOM_BASE:I = 0x186a0

.field static final DIM:I = -0x73798c

.field static final FACTIONS:[Ljava/lang/String;

.field static final FACTION_COLORS:[I

.field static final FACTION_NAMES:[Ljava/lang/String;

.field private static final FACTION_RES:[I

.field static final GREEN:I = -0x942395

.field static final INK:I = -0xe5edfa

.field static final INPUT:[I

.field private static final MEDAL_FALLBACK:[[Ljava/lang/String;

.field static final PORTRAITS:I = 0xe6

.field static final RANK_FROM:[I

.field static final RANK_NAMES:[Ljava/lang/String;

.field static final RED:I = -0x1aacc1

.field static final RES_PKG:Ljava/lang/String;

.field static final SYMBOLS:[I

.field static final TEAL:I = -0xad2738

.field static final TEXT:I = -0x3c4438

.field static final TOPBAR:[I

.field static final WINDOW:[I

.field static final YELLOW:I = -0x1f4bab

.field private static final avIo:Ljava/util/concurrent/ExecutorService;

.field private static final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final customs:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final dr:Landroid/graphics/RectF;

.field private static final loading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sr:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 53

    const/4 v0, 0x1

    .line 28
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 29
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    sput-object v2, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    .line 30
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->COND_IT:Landroid/graphics/Typeface;

    .line 38
    const-string v8, "bandits"

    const-string v9, "monolith"

    const-string v1, "loner"

    const-string v2, "duty"

    const-string v3, "freedom"

    const-string v4, "clearsky"

    const-string v5, "mercs"

    const-string v6, "scientists"

    const-string v7, "military"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->FACTIONS:[Ljava/lang/String;

    .line 39
    const-string v8, "\u0411\u0430\u043d\u0434\u0438\u0442\u044b"

    const-string v9, "\u041c\u043e\u043d\u043e\u043b\u0438\u0442"

    const-string v1, "\u041e\u0434\u0438\u043d\u043e\u0447\u043a\u0438"

    const-string v2, "\u0414\u043e\u043b\u0433"

    const-string v3, "\u0421\u0432\u043e\u0431\u043e\u0434\u0430"

    const-string v4, "\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e"

    const-string v5, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    const-string v6, "\u0423\u0447\u0451\u043d\u044b\u0435"

    const-string v7, "\u0412\u043e\u0435\u043d\u043d\u044b\u0435"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->FACTION_NAMES:[Ljava/lang/String;

    const/16 v0, 0x9

    .line 40
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lru/stalker/anomaly/SocialArt;->FACTION_COLORS:[I

    .line 41
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lru/stalker/anomaly/SocialArt;->FACTION_RES:[I

    const/16 v0, 0x1c

    .line 44
    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lru/stalker/anomaly/SocialArt;->SYMBOLS:[I

    const/4 v0, 0x6

    .line 52
    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lru/stalker/anomaly/SocialArt;->CLAN_FRAMES:[I

    .line 53
    const-string v5, "\u041f\u0441\u0438-\u0432\u043e\u043b\u043d\u0430"

    const-string v6, "\u0412\u044b\u0431\u0440\u043e\u0441"

    const-string v1, "\u0411\u0435\u0437 \u0440\u0430\u043c\u043a\u0438"

    const-string v2, "\u0411\u0440\u043e\u043d\u0437\u0430"

    const-string v3, "\u0421\u0435\u0440\u0435\u0431\u0440\u043e"

    const-string v4, "\u0417\u043e\u043b\u043e\u0442\u043e"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->CLAN_FRAME_NAMES:[Ljava/lang/String;

    const/16 v0, 0x1a

    .line 54
    new-array v0, v0, [I

    fill-array-data v0, :array_4

    sput-object v0, Lru/stalker/anomaly/SocialArt;->CLAN_COLORS:[I

    const/16 v0, 0x1e

    .line 59
    new-array v0, v0, [I

    fill-array-data v0, :array_5

    sput-object v0, Lru/stalker/anomaly/SocialArt;->AVATARS:[I

    const v0, 0x7f0102f2

    const/16 v1, 0x50

    .line 66
    filled-new-array {v0, v1, v1, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->WINDOW:[I

    const v0, 0x7f0102e8

    const/16 v2, 0x32

    .line 67
    filled-new-array {v0, v2, v2, v2, v2}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->CARD:[I

    const/16 v0, 0x28

    const/16 v2, 0x2d

    const v3, 0x7f0102f1

    const/16 v4, 0x64

    .line 68
    filled-new-array {v3, v4, v0, v4, v2}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->TOPBAR:[I

    const v0, 0x7f0102eb

    const/16 v2, 0x37

    .line 69
    filled-new-array {v0, v1, v2, v1, v2}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->INPUT:[I

    .line 71
    new-instance v0, Lru/stalker/anomaly/SocialArt$1;

    const/high16 v1, 0x2800000

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialArt$1;-><init>(I)V

    sput-object v0, Lru/stalker/anomaly/SocialArt;->cache:Landroid/util/LruCache;

    .line 100
    new-instance v0, Lru/stalker/anomaly/SocialArt$2;

    const/high16 v1, 0xc00000

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialArt$2;-><init>(I)V

    sput-object v0, Lru/stalker/anomaly/SocialArt;->customs:Landroid/util/LruCache;

    .line 103
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->loading:Ljava/util/Set;

    .line 104
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->avIo:Ljava/util/concurrent/ExecutorService;

    .line 169
    const-class v0, Lru/stalker/anomaly/SocialArt;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->RES_PKG:Ljava/lang/String;

    const/4 v0, 0x7

    .line 177
    new-array v0, v0, [I

    fill-array-data v0, :array_6

    sput-object v0, Lru/stalker/anomaly/SocialArt;->RANK_FROM:[I

    .line 178
    const-string v6, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430"

    const-string v7, "\u0425\u043e\u0437\u044f\u0438\u043d \u0417\u043e\u043d\u044b"

    const-string v1, "\u041d\u043e\u0432\u0438\u0447\u043e\u043a"

    const-string v2, "\u041e\u043f\u044b\u0442\u043d\u044b\u0439"

    const-string v3, "\u0412\u0435\u0442\u0435\u0440\u0430\u043d"

    const-string v4, "\u042d\u043a\u0441\u043f\u0435\u0440\u0442"

    const-string v5, "\u041c\u0430\u0441\u0442\u0435\u0440"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->RANK_NAMES:[Ljava/lang/String;

    .line 192
    const-string v0, "cs_marsh"

    const-string v1, "explorer_soc"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "cs_marsh_all"

    const-string v3, "collector"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "cs_cordon"

    const-string v4, "soc_blockpost"

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "cs_fence"

    const-string v5, "soc_secret"

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v0

    const-string v6, "cs_yantar"

    const-string v7, "soc_yantar"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v8, "cs_military"

    const-string v9, "mil50"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v8

    const-string v10, "cs_tower"

    const-string v11, "soc_radar"

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    const-string v12, "cs_bridge"

    const-string v13, "soc_defend"

    filled-new-array {v12, v13}, [Ljava/lang/String;

    move-result-object v12

    const-string v13, "cs_limansk"

    const-string v14, "cop_underpass"

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "cs_hospital"

    const-string v15, "soc_pripyat"

    filled-new-array {v14, v15}, [Ljava/lang/String;

    move-result-object v14

    const-string v15, "cs_chaes"

    move-object/from16 v16, v0

    const-string v0, "soc_stancia2"

    filled-new-array {v15, v0}, [Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v2

    const-string v2, "cs_strelok"

    move-object/from16 v18, v3

    const-string v3, "soc_ghost"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v19, v2

    const-string v2, "cs_duty"

    move-object/from16 v20, v4

    const-string v4, "dolg25"

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_freedom"

    move-object/from16 v21, v2

    const-string v2, "freedom25"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_diggers"

    move-object/from16 v22, v2

    const-string v2, "soc_agro_docs"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_stash"

    move-object/from16 v23, v2

    const-string v2, "soc_cache"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_sidor"

    move-object/from16 v24, v2

    const-string v2, "courier"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_lebedev"

    move-object/from16 v25, v2

    const-string v2, "soc_leaders"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_sakharov"

    move-object/from16 v26, v2

    const-string v2, "cop_hitech"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_forester"

    move-object/from16 v27, v2

    const-string v2, "hunter"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "cs_heli"

    move-object/from16 v28, v2

    const-string v2, "cop_evac"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v4

    move-object/from16 v29, v4

    const-string v4, "cs_pda"

    move-object/from16 v30, v6

    const-string v6, "cop_duty_pda"

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "cs_compass"

    move-object/from16 v31, v4

    const-string v4, "cop_compass"

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "cs_commandant"

    move-object/from16 v32, v4

    const-string v4, "cop_kingpin"

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "cs_heavy_outfit"

    move-object/from16 v33, v4

    const-string v4, "veteran"

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "explorer_anomaly"

    filled-new-array {v6, v1}, [Ljava/lang/String;

    move-result-object v6

    move-object/from16 v34, v4

    const-string v4, "greh25"

    move-object/from16 v35, v6

    const-string v6, "mono50"

    filled-new-array {v4, v6}, [Ljava/lang/String;

    move-result-object v4

    const-string v6, "isg10"

    filled-new-array {v6, v9}, [Ljava/lang/String;

    move-result-object v6

    const-string v9, "an_miracle"

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v7

    const-string v9, "an_scorcher"

    filled-new-array {v9, v11}, [Ljava/lang/String;

    move-result-object v9

    const-string v11, "an_duga"

    move-object/from16 v36, v4

    const-string v4, "cop_skilled"

    filled-new-array {v11, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v11, "an_north"

    move-object/from16 v37, v4

    const-string v4, "soc_aes"

    filled-new-array {v11, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v11, "an_monolith"

    move-object/from16 v38, v4

    const-string v4, "soc_sarcofag"

    filled-new-array {v11, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v11, "an_warlab"

    filled-new-array {v11, v5}, [Ljava/lang/String;

    move-result-object v5

    const-string v11, "an_entity"

    move-object/from16 v39, v4

    const-string v4, "cop_x8"

    filled-new-array {v11, v4}, [Ljava/lang/String;

    move-result-object v4

    const-string v11, "an_ll_doctor"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "an_ll_eidolon"

    move-object/from16 v40, v3

    const-string v3, "cop_monolith"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "an_ll_done"

    move-object/from16 v41, v3

    const-string v3, "soc_wish"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "an_ms_envoy"

    move-object/from16 v42, v3

    const-string v3, "cop_detective"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "an_ms_done"

    move-object/from16 v43, v3

    const-string v3, "soc_true"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "an_oa_signal"

    move-object/from16 v44, v3

    const-string v3, "cop_skat1"

    filled-new-array {v11, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v11, "an_oa_done"

    filled-new-array {v11, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v11, "an_warfare"

    move-object/from16 v45, v2

    const-string v2, "war_win5"

    filled-new-array {v11, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v11, "an_chaes"

    filled-new-array {v11, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v11, "an_generators"

    move-object/from16 v46, v0

    const-string v0, "cop_pioneer"

    filled-new-array {v11, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v11, "an_labs"

    move-object/from16 v47, v0

    const-string v0, "soc_x18"

    filled-new-array {v11, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v11, "an_trilogy"

    move-object/from16 v48, v0

    const-string v0, "explorer_cop"

    filled-new-array {v11, v0}, [Ljava/lang/String;

    move-result-object v11

    move-object/from16 v49, v2

    const-string v2, "explorer_cs"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "explorer_ns"

    move-object/from16 v50, v1

    const-string v1, "oldtimer"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "explorer_ts"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v51

    const-string v0, "renegade25"

    const-string v2, "bandit100"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v52

    move-object/from16 v2, v17

    move-object/from16 v17, v24

    move-object/from16 v24, v32

    move-object/from16 v32, v37

    move-object/from16 v37, v40

    move-object/from16 v40, v43

    move-object/from16 v43, v45

    move-object/from16 v45, v46

    move-object/from16 v46, v47

    move-object/from16 v47, v48

    move-object/from16 v48, v11

    move-object v11, v14

    move-object/from16 v14, v21

    move-object/from16 v21, v28

    move-object/from16 v28, v36

    move-object/from16 v36, v4

    move-object/from16 v4, v20

    move-object/from16 v20, v27

    move-object/from16 v27, v35

    move-object/from16 v35, v5

    move-object/from16 v5, v16

    move-object/from16 v16, v23

    move-object/from16 v23, v31

    move-object/from16 v31, v9

    move-object v9, v12

    move-object v12, v15

    move-object/from16 v15, v22

    move-object/from16 v22, v29

    move-object/from16 v29, v6

    move-object/from16 v6, v30

    move-object/from16 v30, v7

    move-object v7, v8

    move-object v8, v10

    move-object v10, v13

    move-object/from16 v13, v19

    move-object/from16 v19, v26

    move-object/from16 v26, v34

    move-object/from16 v34, v39

    move-object/from16 v39, v42

    move-object/from16 v42, v3

    move-object/from16 v3, v18

    move-object/from16 v18, v25

    move-object/from16 v25, v33

    move-object/from16 v33, v38

    move-object/from16 v38, v41

    move-object/from16 v41, v44

    move-object/from16 v44, v49

    move-object/from16 v49, v50

    move-object/from16 v50, v1

    filled-new-array/range {v2 .. v52}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialArt;->MEDAL_FALLBACK:[[Ljava/lang/String;

    .line 253
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialArt;->sr:Landroid/graphics/Rect;

    .line 254
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialArt;->dr:Landroid/graphics/RectF;

    return-void

    :array_0
    .array-data 4
        -0x1f4fd0
        -0x26b7c5
        -0x9434ab
        -0xb55f20
        -0x756550
        -0xb53740
        -0x5765a8
        -0x4f85a6
        -0x3f3728
    .end array-data

    :array_1
    .array-data 4
        0x7f0101db
        0x7f0101d7
        0x7f0101d8
        0x7f0101d6
        0x7f0101dc
        0x7f0101e1
        0x7f0101dd
        0x7f0101d5
        0x7f0101de
    .end array-data

    :array_2
    .array-data 4
        0x7f0101cc
        0x7f0101c9
        0x7f0101c5
        0x7f0101c3
        0x7f0101c4
        0x7f0101b3
        0x7f0101bc
        0x7f0101ca
        0x7f0101c2
        0x7f0101c1
        0x7f0101b6
        0x7f0101be
        0x7f0101bd
        0x7f0101cb
        0x7f0101ba
        0x7f0101c7
        0x7f0101b5
        0x7f0101b8
        0x7f0101b7
        0x7f0101b4
        0x7f0101b2
        0x7f0101bf
        0x7f0101c6
        0x7f0101bb
        0x7f0101b9
        0x7f0101b1
        0x7f0101c8
        0x7f0101c0
    .end array-data

    :array_3
    .array-data 4
        0x0
        -0x478bc6
        -0x37322a
        -0x173fb6
        -0x659d20
        -0x1fb7c6
    .end array-data

    :array_4
    .array-data 4
        -0x1f4fd0
        -0x1fafc4
        -0x9434ab
        -0xb55f20
        -0x4f8f20
        -0xb53740
        -0x1f85d0
        -0x1f1f20
        -0x26b576
        -0x654fc0
        -0xa58520
        -0x375f90
        -0xbf4f70
        -0x1f2fc0
        -0x656566
        -0x95b0
        -0x73e0d2
        -0xb194d1
        -0x5bacd6
        -0x90735a
        -0xe05986
        -0x365d15
        -0x263f72
        -0x70290e
        -0xb5b1ab
        -0xc30f38
    .end array-data

    :array_5
    .array-data 4
        0x7f0100c9
        0x7f0100ca
        0x7f0100cb
        0x7f0100cc
        0x7f0100cd
        0x7f0100ce
        0x7f0100cf
        0x7f0100d0
        0x7f0100d1
        0x7f0100d2
        0x7f0100dd
        0x7f0100e8
        0x7f0100f3
        0x7f0100fe
        0x7f010109
        0x7f010114
        0x7f01011f
        0x7f01012a
        0x7f010135
        0x7f010140
        0x7f01014b
        0x7f010156
        0x7f010161
        0x7f010163
        0x7f010164
        0x7f010165
        0x7f010166
        0x7f010167
        0x7f010168
        0x7f010169
    .end array-data

    :array_6
    .array-data 4
        0x1
        0x5
        0xa
        0x14
        0x23
        0x37
        0x50
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x1

    const v1, 0x186a0

    if-le p1, v1, :cond_1

    sub-int/2addr p1, v1

    .line 89
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->custom(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    move p1, v0

    :cond_1
    const/16 v1, 0x1e

    if-le p1, v1, :cond_2

    const/16 v2, 0xe6

    if-gt p1, v2, :cond_2

    .line 94
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sc_av"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    .line 97
    :cond_2
    sget-object v2, Lru/stalker/anomaly/SocialArt;->AVATARS:[I

    if-gtz p1, :cond_3

    move p1, v0

    :cond_3
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr p1, v0

    aget p1, v2, p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 76
    sget-object v0, Lru/stalker/anomaly/SocialArt;->cache:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 78
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    .line 79
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    const v2, 0x7f010214

    if-ne p1, v2, :cond_1

    .line 80
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 81
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 82
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object p0
.end method

.method static clanColor(I)I
    .locals 2

    .line 166
    sget-object v0, Lru/stalker/anomaly/SocialArt;->CLAN_COLORS:[I

    array-length v1, v0

    invoke-static {p0, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method static cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 279
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 280
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v0

    .line 281
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr p3, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    sub-float/2addr p3, v4

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v0, 0x0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 282
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr p4, v5

    div-float v3, v2, v3

    sub-float/2addr p4, v3

    invoke-static {v4, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 283
    sget-object v0, Lru/stalker/anomaly/SocialArt;->sr:Landroid/graphics/Rect;

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-float/2addr p3, v1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    add-float/2addr p4, v2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-virtual {v0, v3, v4, p3, p4}, Landroid/graphics/Rect;->set(IIII)V

    .line 284
    invoke-virtual {p0, p1, v0, p2, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static custom(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 6

    .line 108
    sget-object v0, Lru/stalker/anomaly/SocialArt;->customs:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    return-object v1

    .line 110
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "anomaly_avatars"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ".webp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 111
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 112
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 113
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 115
    :cond_1
    sget-object v0, Lru/stalker/anomaly/SocialArt;->loading:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 117
    instance-of v2, p0, Landroid/app/Activity;

    if-eqz v2, :cond_2

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_2
    move-object p0, v1

    .line 118
    :goto_0
    sget-object v2, Lru/stalker/anomaly/SocialArt;->avIo:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/anomaly/SocialArt$$ExternalSyntheticLambda1;

    invoke-direct {v3, p1, v0, p0}, Lru/stalker/anomaly/SocialArt$$ExternalSyntheticLambda1;-><init>(ILandroid/content/Context;Landroid/view/View;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    return-object v1
.end method

.method static dp(Landroid/content/Context;F)F
    .locals 1

    .line 250
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method static factionIdx(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 158
    :goto_0
    sget-object v2, Lru/stalker/anomaly/SocialArt;->FACTIONS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method static fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 290
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 291
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 292
    sget-object v0, Lru/stalker/anomaly/SocialArt;->dr:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float/2addr v3, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    div-float/2addr v2, v4

    sub-float/2addr v5, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    add-float/2addr v4, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    add-float/2addr p2, v2

    invoke-virtual {v0, v3, v5, v4, p2}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 p2, 0x0

    .line 293
    invoke-virtual {p0, p1, p2, v0, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static killedFaction(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 10

    const/4 v0, 0x6

    if-eqz p1, :cond_0

    .line 227
    const-string v1, "actor_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    if-nez p1, :cond_1

    .line 228
    const-string p1, ""

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "greh"

    const-string v3, "isg"

    const-string v4, "zombied"

    const-string v5, "monolith"

    const-string v6, "renegade"

    const-string v7, "freedom"

    const-string v8, "military"

    const/4 v9, -0x1

    sparse-switch v1, :sswitch_data_0

    :goto_0
    move v0, v9

    goto/16 :goto_1

    :sswitch_0
    const-string v0, "newstalk"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "maroder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_2
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "dolg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "csky"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "army"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    :cond_8
    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_7
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_0

    :cond_9
    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_8
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_0

    :cond_a
    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_9
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_0

    :cond_b
    const/16 v0, 0x8

    goto :goto_1

    :sswitch_a
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto/16 :goto_0

    :cond_c
    const/4 v0, 0x7

    goto :goto_1

    :sswitch_b
    const-string v1, "trader"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_0

    :sswitch_c
    const-string v0, "killer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto/16 :goto_0

    :cond_d
    const/4 v0, 0x5

    goto :goto_1

    :sswitch_d
    const-string v0, "ecolog"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto/16 :goto_0

    :cond_e
    const/4 v0, 0x4

    goto :goto_1

    :sswitch_e
    const-string v0, "bratok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto/16 :goto_0

    :cond_f
    const/4 v0, 0x3

    goto :goto_1

    :sswitch_f
    const-string v0, "bandit"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto/16 :goto_0

    :cond_10
    const/4 v0, 0x2

    goto :goto_1

    :sswitch_10
    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto/16 :goto_0

    :cond_11
    const/4 v0, 0x1

    goto :goto_1

    :sswitch_11
    const-string v0, "stalker"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    goto/16 :goto_0

    :cond_12
    const/4 v0, 0x0

    .line 243
    :cond_13
    :goto_1
    const-string p1, "bandits"

    packed-switch v0, :pswitch_data_0

    const-string v2, "other"

    goto :goto_2

    .line 231
    :pswitch_0
    const-string v2, "duty"

    goto :goto_2

    .line 238
    :pswitch_1
    const-string v2, "clearsky"

    goto :goto_2

    :pswitch_2
    move-object v2, v3

    goto :goto_2

    :pswitch_3
    move-object v2, v4

    goto :goto_2

    :pswitch_4
    move-object v2, v5

    goto :goto_2

    :pswitch_5
    move-object v2, v6

    goto :goto_2

    :pswitch_6
    move-object v2, v7

    goto :goto_2

    .line 234
    :pswitch_7
    const-string v2, "mercs"

    goto :goto_2

    .line 235
    :pswitch_8
    const-string v2, "scientists"

    goto :goto_2

    :pswitch_9
    move-object v2, p1

    goto :goto_2

    :pswitch_a
    move-object v2, v8

    goto :goto_2

    .line 236
    :pswitch_b
    const-string v2, "loner"

    .line 245
    :goto_2
    :pswitch_c
    const-string p1, "sc_fac_"

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_14

    return-object p1

    .line 246
    :cond_14
    const-string p1, "sc_fac_other"

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x71179b74 -> :sswitch_11
        -0x54685af3 -> :sswitch_10
        -0x533aa5e0 -> :sswitch_f
        -0x5250c261 -> :sswitch_e
        -0x4dff59ed -> :sswitch_d
        -0x436f1775 -> :sswitch_c
        -0x3399c472 -> :sswitch_b
        -0x23fd38aa -> :sswitch_a
        -0x1d6ffefb -> :sswitch_9
        -0x13483dec -> :sswitch_8
        -0x6afb102 -> :sswitch_7
        0x1987d -> :sswitch_6
        0x2dd19d -> :sswitch_5
        0x2ebdde -> :sswitch_4
        0x2f2346 -> :sswitch_3
        0x308ace -> :sswitch_2
        0x3207bfa0 -> :sswitch_1
        0x53321dff -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_b
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_a
        :pswitch_1
        :pswitch_0
        :pswitch_c
        :pswitch_9
        :pswitch_b
    .end packed-switch
.end method

.method static synthetic lambda$custom$0(Landroid/view/View;)V
    .locals 0

    .line 130
    invoke-static {p0}, Lru/stalker/anomaly/SocialArt;->redraw(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$custom$1(ILandroid/content/Context;Landroid/view/View;)V
    .locals 5

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "avatar/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->bytes(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 120
    array-length v1, v0

    if-lez v1, :cond_1

    .line 122
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v2, "anomaly_avatars"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 123
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 124
    new-instance p1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 125
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 126
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ".webp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 125
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    const/4 p1, 0x0

    .line 128
    array-length v1, v0

    invoke-static {v0, p1, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 129
    sget-object v0, Lru/stalker/anomaly/SocialArt;->customs:Landroid/util/LruCache;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    if-eqz p2, :cond_1

    .line 130
    new-instance p1, Lru/stalker/anomaly/SocialArt$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lru/stalker/anomaly/SocialArt$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 132
    :cond_1
    sget-object p1, Lru/stalker/anomaly/SocialArt;->loading:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method static medal(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sc_md_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 212
    :cond_0
    sget-object v0, Lru/stalker/anomaly/SocialArt;->MEDAL_FALLBACK:[[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v0, v4

    aget-object v6, v5, v3

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 p1, 0x1

    aget-object p1, v5, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 213
    :cond_2
    const-string v0, "cs_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "an_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    return-object p0

    :cond_4
    :goto_1
    const-string p1, "sc_md_explorer_soc"

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_2
    return-object v0
.end method

.method static mutant(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 217
    const-string v0, "pseudo_gigant"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "giant"

    goto :goto_0

    :cond_0
    const-string v0, "psy_dog"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "psydog"

    .line 218
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sc_mu_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_2

    return-object p1

    .line 219
    :cond_2
    const-string p1, "sc_mu_zombie"

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v2, 0x1

    .line 259
    aget v3, p2, v2

    const/4 v4, 0x2

    aget v5, p2, v4

    const/4 v6, 0x3

    aget v7, p2, v6

    const/4 v8, 0x4

    aget v9, p2, v8

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v12, v3

    mul-float v12, v12, p4

    .line 260
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v13

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v13, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    int-to-float v13, v5

    mul-float v13, v13, p4

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v15

    div-float/2addr v15, v14

    invoke-static {v13, v15}, Ljava/lang/Math;->min(FF)F

    move-result v13

    int-to-float v15, v7

    mul-float v15, v15, p4

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v16

    move/from16 v17, v2

    div-float v2, v16, v14

    invoke-static {v15, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v15, v9

    mul-float v15, v15, p4

    .line 261
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v16

    div-float v14, v16, v14

    invoke-static {v15, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    sub-int v7, v10, v7

    const/4 v15, 0x0

    .line 262
    filled-new-array {v15, v3, v7, v10}, [I

    move-result-object v3

    sub-int v7, v11, v9

    .line 263
    filled-new-array {v15, v5, v7, v11}, [I

    move-result-object v5

    .line 264
    iget v7, v1, Landroid/graphics/RectF;->left:F

    iget v9, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v9, v12

    iget v10, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v10, v2

    iget v2, v1, Landroid/graphics/RectF;->right:F

    new-array v11, v8, [F

    aput v7, v11, v15

    aput v9, v11, v17

    aput v10, v11, v4

    aput v2, v11, v6

    .line 265
    iget v2, v1, Landroid/graphics/RectF;->top:F

    iget v7, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v7, v13

    iget v9, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v14

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    new-array v8, v8, [F

    aput v2, v8, v15

    aput v7, v8, v17

    aput v9, v8, v4

    aput v1, v8, v6

    move v1, v15

    :goto_0
    if-ge v1, v6, :cond_4

    move v2, v15

    :goto_1
    if-ge v2, v6, :cond_3

    add-int/lit8 v4, v1, 0x1

    .line 268
    aget v7, v11, v4

    aget v9, v11, v1

    cmpg-float v7, v7, v9

    if-lez v7, :cond_2

    add-int/lit8 v7, v2, 0x1

    aget v9, v8, v7

    aget v10, v8, v2

    cmpg-float v9, v9, v10

    if-gtz v9, :cond_1

    goto :goto_2

    .line 269
    :cond_1
    sget-object v9, Lru/stalker/anomaly/SocialArt;->sr:Landroid/graphics/Rect;

    aget v10, v3, v1

    aget v12, v5, v2

    aget v13, v3, v4

    aget v14, v5, v7

    invoke-virtual {v9, v10, v12, v13, v14}, Landroid/graphics/Rect;->set(IIII)V

    .line 270
    sget-object v10, Lru/stalker/anomaly/SocialArt;->dr:Landroid/graphics/RectF;

    aget v12, v11, v1

    aget v13, v8, v2

    aget v4, v11, v4

    aget v7, v8, v7

    invoke-virtual {v10, v12, v13, v4, v7}, Landroid/graphics/RectF;->set(FFFF)V

    move-object/from16 v4, p0

    move-object/from16 v7, p5

    .line 271
    invoke-virtual {v4, v0, v9, v10, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_2
    :goto_2
    move-object/from16 v4, p0

    move-object/from16 v7, p5

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    move-object/from16 v4, p0

    move-object/from16 v7, p5

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method static patch(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 162
    sget-object v0, Lru/stalker/anomaly/SocialArt;->FACTION_RES:[I

    invoke-static {p1}, Lru/stalker/anomaly/SocialArt;->factionIdx(Ljava/lang/String;)I

    move-result p1

    aget p1, v0, p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static putCustom(Landroid/content/Context;I[B)V
    .locals 4

    .line 141
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "anomaly_avatars"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 143
    new-instance p0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ".webp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    const/4 p0, 0x0

    .line 145
    array-length v0, p2

    invoke-static {p2, p0, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 146
    sget-object p2, Lru/stalker/anomaly/SocialArt;->customs:Landroid/util/LruCache;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1, p0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method static rank(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 186
    invoke-static {p1}, Lru/stalker/anomaly/SocialArt;->rankIdx(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sc_rk"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static rankIdx(I)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 182
    :goto_0
    sget-object v2, Lru/stalker/anomaly/SocialArt;->RANK_FROM:[I

    array-length v3, v2

    if-ge v0, v3, :cond_1

    aget v2, v2, v0

    if-lt p0, v2, :cond_0

    move v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static redraw(Landroid/view/View;)V
    .locals 2

    .line 150
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 151
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 152
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 153
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialArt;->redraw(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 173
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "anomaly__"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "drawable"

    const-string v2, "ru.stalker.soc"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 174
    :cond_0
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static stat(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sc_st_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static symbol(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 164
    sget-object v0, Lru/stalker/anomaly/SocialArt;->SYMBOLS:[I

    array-length v1, v0

    invoke-static {p1, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result p1

    aget p1, v0, p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .locals 3

    .line 298
    invoke-virtual {p4}, Landroid/graphics/Paint;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v0

    .line 299
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p3, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 300
    invoke-static {p0, p1, p2, p4}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 301
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
