.class final Lru/stalker/anomaly/SocialViews;
.super Ljava/lang/Object;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SocialViews$Avatar;,
        Lru/stalker/anomaly/SocialViews$Grid;,
        Lru/stalker/anomaly/SocialViews$Podium;,
        Lru/stalker/anomaly/SocialViews$FactionCard;,
        Lru/stalker/anomaly/SocialViews$Pips;,
        Lru/stalker/anomaly/SocialViews$ContractCard;,
        Lru/stalker/anomaly/SocialViews$Scene;,
        Lru/stalker/anomaly/SocialViews$Scroll;,
        Lru/stalker/anomaly/SocialViews$MutantCard;,
        Lru/stalker/anomaly/SocialViews$Medal;,
        Lru/stalker/anomaly/SocialViews$StatTile;,
        Lru/stalker/anomaly/SocialViews$LevelChip;,
        Lru/stalker/anomaly/SocialViews$XpBar;,
        Lru/stalker/anomaly/SocialViews$InfluenceBar;,
        Lru/stalker/anomaly/SocialViews$SectionThumb;,
        Lru/stalker/anomaly/SocialViews$SectionMap;,
        Lru/stalker/anomaly/SocialViews$ZoneMap;,
        Lru/stalker/anomaly/SocialViews$MapListener;,
        Lru/stalker/anomaly/SocialViews$Stage;,
        Lru/stalker/anomaly/SocialViews$Pda;,
        Lru/stalker/anomaly/SocialViews$DogTag;,
        Lru/stalker/anomaly/SocialViews$Tile;,
        Lru/stalker/anomaly/SocialViews$Seal;,
        Lru/stalker/anomaly/SocialViews$Plate;,
        Lru/stalker/anomaly/SocialViews$Hex;,
        Lru/stalker/anomaly/SocialViews$TopBar;,
        Lru/stalker/anomaly/SocialViews$TopListener;
    }
.end annotation


# static fields
.field static final LEVEL_POS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field static final RU:Ljava/util/Locale;


# direct methods
.method static constructor <clinit>()V
    .locals 38

    .line 49
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    .line 54
    const-string v34, "hospital"

    const-string v35, "stancia_2"

    const-string v1, "zaton"

    const-string v2, "jupiter"

    const-string v3, "jupiter_underground"

    const-string v4, "pripyat"

    const-string v5, "labx8"

    const-string v6, "l01_escape"

    const-string v7, "l02_garbage"

    const-string v8, "l03_agroprom"

    const-string v9, "l03u_agr_underground"

    const-string v10, "l04_darkvalley"

    const-string v11, "l04u_labx18"

    const-string v12, "l05_bar"

    const-string v13, "l06_rostok"

    const-string v14, "l07_military"

    const-string v15, "l08_yantar"

    const-string v16, "l08u_brainlab"

    const-string v17, "l10_radar"

    const-string v18, "l10u_bunker"

    const-string v19, "l11_pripyat"

    const-string v20, "l12_stancia"

    const-string v21, "l12_stancia_2"

    const-string v22, "l12u_sarcofag"

    const-string v23, "l12u_control_monolith"

    const-string v24, "marsh"

    const-string v25, "escape"

    const-string v26, "garbage"

    const-string v27, "agroprom"

    const-string v28, "agroprom_underground"

    const-string v29, "darkvalley"

    const-string v30, "yantar"

    const-string v31, "red_forest"

    const-string v32, "military"

    const-string v33, "limansk"

    filled-new-array/range {v1 .. v35}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 60
    new-array v2, v1, [F

    fill-array-data v2, :array_0

    new-array v3, v1, [F

    fill-array-data v3, :array_1

    new-array v4, v1, [F

    fill-array-data v4, :array_2

    new-array v5, v1, [F

    fill-array-data v5, :array_3

    new-array v6, v1, [F

    fill-array-data v6, :array_4

    new-array v7, v1, [F

    fill-array-data v7, :array_5

    new-array v8, v1, [F

    fill-array-data v8, :array_6

    new-array v9, v1, [F

    fill-array-data v9, :array_7

    new-array v10, v1, [F

    fill-array-data v10, :array_8

    new-array v11, v1, [F

    fill-array-data v11, :array_9

    new-array v12, v1, [F

    fill-array-data v12, :array_a

    new-array v13, v1, [F

    fill-array-data v13, :array_b

    new-array v14, v1, [F

    fill-array-data v14, :array_c

    new-array v15, v1, [F

    fill-array-data v15, :array_d

    move-object/from16 v37, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_e

    move-object/from16 v16, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_f

    move-object/from16 v17, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_10

    move-object/from16 v18, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_11

    move-object/from16 v19, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_12

    move-object/from16 v20, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_13

    move-object/from16 v21, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_14

    move-object/from16 v22, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_15

    move-object/from16 v23, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_16

    move-object/from16 v24, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_17

    move-object/from16 v25, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_18

    move-object/from16 v26, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_19

    move-object/from16 v27, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_1a

    move-object/from16 v28, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_1b

    move-object/from16 v29, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_1c

    move-object/from16 v30, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_1d

    move-object/from16 v31, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_1e

    move-object/from16 v32, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_1f

    move-object/from16 v33, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_20

    move-object/from16 v34, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_21

    move-object/from16 v35, v0

    new-array v0, v1, [F

    fill-array-data v0, :array_22

    move-object/from16 v36, v0

    filled-new-array/range {v2 .. v36}, [[F

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x23

    if-ge v3, v4, :cond_0

    .line 66
    sget-object v4, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    aget-object v5, v37, v3

    aget-object v6, v0, v3

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 68
    :cond_0
    const-string v0, "k00_marsh"

    const-string v3, "marsh"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "l10_red_forest"

    const-string v4, "red_forest"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "l10_limansk"

    const-string v5, "limansk"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "l11_hospital"

    const-string v6, "hospital"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    filled-new-array {v0, v3, v4, v5}, [[Ljava/lang/String;

    move-result-object v0

    move v3, v2

    :goto_1
    const/4 v4, 0x4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_1

    .line 69
    aget-object v4, v0, v3

    sget-object v6, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    aget-object v7, v4, v2

    aget-object v4, v4, v5

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    invoke-interface {v6, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 70
    :cond_1
    const-string v10, "l13u_warlab"

    const-string v11, "y04_pole"

    const-string v6, "k01_darkscape"

    const-string v7, "k02_trucks_cemetery"

    const-string v8, "l09_deadcity"

    const-string v9, "l13_generators"

    filled-new-array/range {v6 .. v11}, [Ljava/lang/String;

    move-result-object v0

    .line 71
    new-array v6, v1, [F

    fill-array-data v6, :array_23

    new-array v7, v1, [F

    fill-array-data v7, :array_24

    new-array v8, v1, [F

    fill-array-data v8, :array_25

    new-array v9, v1, [F

    fill-array-data v9, :array_26

    new-array v10, v1, [F

    fill-array-data v10, :array_27

    new-array v11, v1, [F

    fill-array-data v11, :array_28

    filled-new-array/range {v6 .. v11}, [[F

    move-result-object v3

    move v6, v2

    :goto_2
    const/4 v7, 0x6

    if-ge v6, v7, :cond_2

    .line 72
    sget-object v7, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    aget-object v8, v0, v6

    aget-object v9, v3, v6

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 74
    :cond_2
    const-string v0, "dead_city"

    const-string v3, "l09_deadcity"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "generators"

    const-string v6, "l13_generators"

    filled-new-array {v3, v6}, [Ljava/lang/String;

    move-result-object v3

    const-string v6, "warlab"

    const-string v7, "l13u_warlab"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "la15_darkscape"

    const-string v8, "k01_darkscape"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    filled-new-array {v0, v3, v6, v7}, [[Ljava/lang/String;

    move-result-object v0

    move v3, v2

    :goto_3
    if-ge v3, v4, :cond_3

    .line 76
    aget-object v6, v0, v3

    sget-object v7, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    aget-object v8, v6, v2

    aget-object v6, v6, v5

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 77
    :cond_3
    const-string v0, "aver"

    const-string v3, "puzir"

    const-string v5, "atp_for_test22"

    const-string v6, "lost_village"

    filled-new-array {v5, v6, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 78
    new-array v3, v1, [F

    fill-array-data v3, :array_29

    new-array v5, v1, [F

    fill-array-data v5, :array_2a

    new-array v6, v1, [F

    fill-array-data v6, :array_2b

    new-array v1, v1, [F

    fill-array-data v1, :array_2c

    filled-new-array {v3, v5, v6, v1}, [[F

    move-result-object v1

    :goto_4
    if-ge v2, v4, :cond_4

    .line 79
    sget-object v3, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    aget-object v5, v0, v2

    aget-object v6, v1, v2

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 82
    :cond_4
    sget-object v0, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    const-string v1, "l05_bar"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    const-string v2, "bar"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :array_0
    .array-data 4
        0x3ebd70a4    # 0.37f
        0x3e23d70a    # 0.16f
    .end array-data

    :array_1
    .array-data 4
        0x3e570a3d    # 0.21f
        0x3ee147ae    # 0.44f
    .end array-data

    :array_2
    .array-data 4
        0x3eeb851f    # 0.46f
        0x3ee66666    # 0.45f
    .end array-data

    :array_3
    .array-data 4
        0x3f3ae148    # 0.73f
        0x3f0ccccd    # 0.55f
    .end array-data

    :array_4
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f1eb852    # 0.62f
    .end array-data

    :array_5
    .array-data 4
        0x3f051eb8    # 0.52f
        0x3f570a3d    # 0.84f
    .end array-data

    :array_6
    .array-data 4
        0x3e9eb852    # 0.31f
        0x3f3ae148    # 0.73f
    .end array-data

    :array_7
    .array-data 4
        0x3e051eb8    # 0.13f
        0x3f1eb852    # 0.62f
    .end array-data

    :array_8
    .array-data 4
        0x3e23d70a    # 0.16f
        0x3f2b851f    # 0.67f
    .end array-data

    :array_9
    .array-data 4
        0x3f3ae148    # 0.73f
        0x3f570a3d    # 0.84f
    .end array-data

    :array_a
    .array-data 4
        0x3f451eb8    # 0.77f
        0x3f63d70a    # 0.89f
    .end array-data

    :array_b
    .array-data 4
        0x3f000000    # 0.5f
        0x3f23d70a    # 0.64f
    .end array-data

    :array_c
    .array-data 4
        0x3ed1eb85    # 0.41f
        0x3f0f5c29    # 0.56f
    .end array-data

    :array_d
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3e75c28f    # 0.24f
    .end array-data

    :array_e
    .array-data 4
        0x3e8a3d71    # 0.27f
        0x3e947ae1    # 0.29f
    .end array-data

    :array_f
    .array-data 4
        0x3e99999a    # 0.3f
        0x3ea8f5c3    # 0.33f
    .end array-data

    :array_10
    .array-data 4
        0x3f1c28f6    # 0.61f
        0x3e99999a    # 0.3f
    .end array-data

    :array_11
    .array-data 4
        0x3f147ae1    # 0.58f
        0x3eb33333    # 0.35f
    .end array-data

    :array_12
    .array-data 4
        0x3f400000    # 0.75f
        0x3f000000    # 0.5f
    .end array-data

    :array_13
    .array-data 4
        0x3f547ae1    # 0.83f
        0x3e75c28f    # 0.24f
    .end array-data

    :array_14
    .array-data 4
        0x3f5c28f6    # 0.86f
        0x3e8a3d71    # 0.27f
    .end array-data

    :array_15
    .array-data 4
        0x3f59999a    # 0.85f
        0x3e4ccccd    # 0.2f
    .end array-data

    :array_16
    .array-data 4
        0x3f6147ae    # 0.88f
        0x3e2e147b    # 0.17f
    .end array-data

    :array_17
    .array-data 4
        0x3eb851ec    # 0.36f
        0x3f68f5c3    # 0.91f
    .end array-data

    :array_18
    .array-data 4
        0x3f051eb8    # 0.52f
        0x3f570a3d    # 0.84f
    .end array-data

    :array_19
    .array-data 4
        0x3e9eb852    # 0.31f
        0x3f3ae148    # 0.73f
    .end array-data

    :array_1a
    .array-data 4
        0x3e051eb8    # 0.13f
        0x3f1eb852    # 0.62f
    .end array-data

    :array_1b
    .array-data 4
        0x3e23d70a    # 0.16f
        0x3f2b851f    # 0.67f
    .end array-data

    :array_1c
    .array-data 4
        0x3f3ae148    # 0.73f
        0x3f570a3d    # 0.84f
    .end array-data

    :array_1d
    .array-data 4
        0x3e8a3d71    # 0.27f
        0x3e947ae1    # 0.29f
    .end array-data

    :array_1e
    .array-data 4
        0x3e428f5c    # 0.19f
        0x3e8a3d71    # 0.27f
    .end array-data

    :array_1f
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3e75c28f    # 0.24f
    .end array-data

    :array_20
    .array-data 4
        0x3e6147ae    # 0.22f
        0x3e3851ec    # 0.18f
    .end array-data

    :array_21
    .array-data 4
        0x3ea8f5c3    # 0.33f
        0x3e0f5c29    # 0.14f
    .end array-data

    :array_22
    .array-data 4
        0x3f5c28f6    # 0.86f
        0x3e8a3d71    # 0.27f
    .end array-data

    :array_23
    .array-data 4
        0x3f1eb852    # 0.62f
        0x3f6b851f    # 0.92f
    .end array-data

    :array_24
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f333333    # 0.7f
    .end array-data

    :array_25
    .array-data 4
        0x3da3d70a    # 0.08f
        0x3ee66666    # 0.45f
    .end array-data

    :array_26
    .array-data 4
        0x3f6e147b    # 0.93f
        0x3df5c28f    # 0.12f
    .end array-data

    :array_27
    .array-data 4
        0x3f733333    # 0.95f
        0x3e23d70a    # 0.16f
    .end array-data

    :array_28
    .array-data 4
        0x3ee147ae    # 0.44f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_29
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3eb851ec    # 0.36f
    .end array-data

    :array_2a
    .array-data 4
        0x3e8f5c29    # 0.28f
        0x3e23d70a    # 0.16f
    .end array-data

    :array_2b
    .array-data 4
        0x3f051eb8    # 0.52f
        0x3f47ae14    # 0.78f
    .end array-data

    :array_2c
    .array-data 4
        0x3ed70a3d    # 0.42f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static avatarOf(Landroid/content/Context;ILorg/json/JSONObject;)Lru/stalker/anomaly/SocialViews$Avatar;
    .locals 3

    .line 318
    new-instance v0, Lru/stalker/anomaly/SocialViews$Avatar;

    const/4 v1, 0x1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "portrait"

    invoke-virtual {p2, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    :goto_0
    invoke-direct {v0, p0, p1, v1}, Lru/stalker/anomaly/SocialViews$Avatar;-><init>(Landroid/content/Context;II)V

    .line 319
    invoke-static {p0, p2}, Lru/stalker/anomaly/HubViews;->frameOf(Landroid/content/Context;Lorg/json/JSONObject;)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v0, Lru/stalker/anomaly/SocialViews$Avatar;->frame:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static drawBadge(Landroid/graphics/Canvas;FFILandroid/graphics/Paint;Landroid/text/TextPaint;Landroid/content/Context;)V
    .locals 9

    const/16 v0, 0x63

    if-le p3, v0, :cond_0

    .line 274
    const-string p3, "99+"

    goto :goto_0

    :cond_0
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    .line 275
    :goto_0
    invoke-virtual {p5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    invoke-virtual {p5}, Landroid/text/TextPaint;->getLetterSpacing()F

    move-result v1

    const/high16 v2, 0x41180000    # 9.5f

    .line 276
    invoke-static {p6, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {p5, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    const/4 v2, 0x0

    .line 277
    invoke-virtual {p5, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 278
    invoke-static {p6, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {p5, p3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p6, v5}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {p6, v2}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result v2

    .line 279
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    sub-float v6, p1, v3

    div-float/2addr v2, v5

    sub-float v7, p2, v2

    add-float/2addr v3, p1

    add-float v8, p2, v2

    invoke-direct {v4, v6, v7, v3, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v3, 0x66e5533f

    .line 280
    invoke-virtual {p4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {p6, v6}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p6

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, p6, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {p4, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 282
    invoke-virtual {p0, v4, v2, v2, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 p6, 0x0

    .line 283
    invoke-virtual {p4, p6}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const p6, -0x1aacc1

    .line 284
    invoke-virtual {p4, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 285
    invoke-virtual {p0, v4, v2, v2, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 p4, -0x1

    .line 286
    invoke-virtual {p5, p4}, Landroid/text/TextPaint;->setColor(I)V

    .line 287
    invoke-virtual {p5}, Landroid/text/TextPaint;->getTextAlign()Landroid/graphics/Paint$Align;

    move-result-object p4

    .line 288
    sget-object p6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p5, p6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 289
    invoke-static {p3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p5}, Landroid/text/TextPaint;->descent()F

    move-result p6

    invoke-virtual {p5}, Landroid/text/TextPaint;->ascent()F

    move-result v2

    add-float/2addr p6, v2

    div-float/2addr p6, v5

    sub-float/2addr p2, p6

    invoke-virtual {p0, p3, p1, p2, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 290
    invoke-virtual {p5, p4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 291
    invoke-virtual {p5, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 292
    invoke-virtual {p5, v1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void
.end method

.method static drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 305
    :cond_0
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p1, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 306
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 307
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 308
    invoke-virtual {v1, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 309
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    iget v4, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v2

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr p1, v2

    sub-float/2addr v4, p1

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 310
    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 311
    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 312
    invoke-virtual {p0, p2, p3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 p0, 0x0

    .line 313
    invoke-virtual {p3, p0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method static drawRingAvatar(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;Landroid/graphics/Paint;)V
    .locals 6

    .line 297
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3e051eb8    # 0.13f

    mul-float/2addr v0, v1

    .line 298
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v0

    iget v3, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v0

    iget v4, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v0

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v0

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 299
    invoke-static {p0, p1, v1, p4}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 300
    invoke-static {p0, p3, p2, p4}, Lru/stalker/anomaly/SocialArt;->fit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static phase()F
    .locals 4

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x960

    rem-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x45160000    # 2400.0f

    div-float/2addr v0, v1

    return v0
.end method

.method static plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 87
    invoke-static {p0, p1, p2, p3, p4}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static px(Landroid/content/Context;F)F
    .locals 0

    .line 85
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->dp(Landroid/content/Context;F)F

    move-result p0

    return p0
.end method

.method static stateOf(Lorg/json/JSONObject;)I
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 90
    :cond_0
    const-string v0, "online"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 92
    :cond_1
    const-string v0, "state"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "game"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x2

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method
