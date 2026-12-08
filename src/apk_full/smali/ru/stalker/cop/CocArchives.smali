.class final Lru/stalker/cop/CocArchives;
.super Ljava/lang/Object;
.source "CocArchives.java"


# static fields
.field static final CRC32:[J

.field static final NAMES:[Ljava/lang/String;

.field static final SIZES:[J


# direct methods
.method static constructor <clinit>()V
    .locals 51

    .line 5
    const-string v49, "xr.db"

    const-string v50, "zaton.db"

    const-string v1, "ai.db"

    const-string v2, "anims.db"

    const-string v3, "configs.db"

    const-string v4, "fake_start.db"

    const-string v5, "jupiter.db"

    const-string v6, "jupiter_underground.db"

    const-string v7, "k00_marsh.db"

    const-string v8, "k01_darkscape.db"

    const-string v9, "k02_trucks_cemetery.db"

    const-string v10, "l01_escape.db"

    const-string v11, "l02_garbage.db"

    const-string v12, "l03_agroprom.db"

    const-string v13, "l03u_agr_underground.db"

    const-string v14, "l04_darkvalley.db"

    const-string v15, "l04u_labx18.db"

    const-string v16, "l05_bar.db"

    const-string v17, "l06_rostok.db"

    const-string v18, "l07_military.db"

    const-string v19, "l08_yantar.db"

    const-string v20, "l08u_brainlab.db"

    const-string v21, "l09_deadcity.db"

    const-string v22, "l10_limansk.db"

    const-string v23, "l10_radar.db"

    const-string v24, "l10_red_forest.db"

    const-string v25, "l10u_bunker.db"

    const-string v26, "l11_hospital.db"

    const-string v27, "l11_pripyat.db"

    const-string v28, "l12_stancia.db"

    const-string v29, "l12_stancia_2.db"

    const-string v30, "l12u_control_monolith.db"

    const-string v31, "l12u_sarcofag.db"

    const-string v32, "l13_generators.db"

    const-string v33, "l13u_warlab.db"

    const-string v34, "labx8.db"

    const-string v35, "meshes.db0"

    const-string v36, "meshes.db1"

    const-string v37, "pripyat.db"

    const-string v38, "scripts.db"

    const-string v39, "shaders.db"

    const-string v40, "sounds.db"

    const-string v41, "spawns.db"

    const-string v42, "textures.db0"

    const-string v43, "textures.db1"

    const-string v44, "textures.db2"

    const-string v45, "textures.db3"

    const-string v46, "xpatch_meshes.db"

    const-string v47, "xpatch_sounds.db"

    const-string v48, "xpatch_textures.db"

    filled-new-array/range {v1 .. v50}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/CocArchives;->NAMES:[Ljava/lang/String;

    const/16 v0, 0x32

    .line 57
    new-array v1, v0, [J

    fill-array-data v1, :array_0

    sput-object v1, Lru/stalker/cop/CocArchives;->SIZES:[J

    .line 109
    new-array v0, v0, [J

    fill-array-data v0, :array_1

    sput-object v0, Lru/stalker/cop/CocArchives;->CRC32:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x3a53
        0x1266b8
        0x2cb4a7
        0x205cba
        0xfc3db0d
        0x3d3a7ac
        0xf55b017
        0x7f988bd
        0x1474a82d
        0xcb3e631
        0xa31133a
        0xb9e9796
        0x69a2a61
        0xba6f29c
        0x3a490b4
        0x6f0f4e5
        0x62e27cf
        0xd62b1f2
        0x6be7586
        0x30b857d
        0x9ad7ec1
        0xa2b65cf
        0x9b73a29
        0x7edd6e0
        0x4db005b
        0x3376e66
        0xb08dc1a
        0x792b041
        0xd6cfff4
        0x295ae6b
        0x4e9bb94
        0xccf574e
        0x59d6f6a
        0x1955415
        0x280718b2
        0x82821a
        0xf4b5070
        0xe1f96
        0xdd259
        0x2406a5d3
        0x5bfb783
        0x28107df0
        0x28014bae
        0x2807093e
        0xe5994f1
        0x40109
        0x28109e
        0x1a08e23
        0x1db717
        0x10fadb64
    .end array-data

    :array_1
    .array-data 8
        0x25c3e7f3
        0xd77a7a0bL
        0x91db4a3aL
        0xab0f66dbL
        0x89f6d2d0L
        0xeb5fa456L
        0x77302d3d
        0xd30ded74L
        0x1950460c
        0x32904fad
        0xc2662f17L
        0x70b3afa8
        0xa772495eL
        0xc4ec2929L
        0xe4096265L
        0xe3a59b72L
        0x9c743e79L
        0x5f0ddee2
        0x2faa9c53
        0xf85f14b1L
        0x99616441L
        0xfff91642L
        0xadaec601L
        0xb5b7ce7aL
        0xbf5f3039L
        0x9425e07dL
        0xa629b739L
        0x16674188
        0x417afa01
        0x8888d93aL
        0xb42f0a1cL
        0x73357abd
        0x5f15f840
        0x5787f72e
        0xc3265f10L
        0xa30d07d2L
        0x19c9e805
        0xb7928211L
        0x14f29dd1
        0x7882db5f
        0xd00122ecL
        0xe9b0d72fL
        0x19b11785
        0x9fd9d6e4L
        0x9f44c7a7L
        0xa2259860L
        0xb8b20686L
        0xf9bc8822L
        0xc8d62dd0L
        0x77807ce2
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
