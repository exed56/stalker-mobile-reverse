.class final Lru/stalker/anomaly/SocialViews$SectionMap;
.super Landroid/view/View;
.source "SocialViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SocialViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SectionMap"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SocialViews$SectionMap$Sec;,
        Lru/stalker/anomaly/SocialViews$SectionMap$Listener;
    }
.end annotation


# static fields
.field static final GAMES:[Ljava/lang/String;

.field static final MAX_ZOOM:F = 6.0f

.field static final NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PARENT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PARENT_AN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PARENT_NS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PARENT_TS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private final clip:Landroid/graphics/Path;

.field countAn:I

.field countCop:I

.field countCs:I

.field countNs:I

.field countSoc:I

.field private downX:F

.field private downY:F

.field private dragging:Z

.field game:Ljava/lang/String;

.field private final in:Landroid/graphics/RectF;

.field listener:Lru/stalker/anomaly/SocialViews$SectionMap$Listener;

.field private final m:Landroid/graphics/Matrix;

.field final owners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private ox:F

.field private oy:F

.field private final p:Landroid/graphics/Paint;

.field final people:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;>;"
        }
    .end annotation
.end field

.field private final r:Landroid/graphics/RectF;

.field private final scaler:Landroid/view/ScaleGestureDetector;

.field private scaling:Z

.field private final seg:[Landroid/graphics/RectF;

.field selected:Ljava/lang/String;

.field private final sr:Landroid/graphics/RectF;

.field private startOx:F

.field private startOy:F

.field private final tp:Landroid/text/TextPaint;

.field private final zin:Landroid/graphics/RectF;

.field private zoom:F

.field private final zout:Landroid/graphics/RectF;


# direct methods
.method static bridge synthetic -$$Nest$mzoomAt(Lru/stalker/anomaly/SocialViews$SectionMap;FFF)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/SocialViews$SectionMap;->zoomAt(FFF)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 63

    const/16 v0, 0x56

    .line 1245
    new-array v0, v0, [Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    new-instance v1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v6, 0x3f33404f    # 0.7002f

    const v7, 0x3efa0275    # 0.4883f

    const-string v2, "zaton"

    const-string v3, "cop"

    const v4, 0x3e997f63    # 0.2998f

    const v5, 0x3db404ea    # 0.0879f

    invoke-direct/range {v1 .. v7}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v8, 0x3eef0069    # 0.4668f

    const v9, 0x3f73404f    # 0.9502f

    const-string v4, "jupiter"

    const-string v5, "cop"

    const v6, 0x3d87fcb9    # 0.0664f

    const v7, 0x3f0cbfb1    # 0.5498f

    invoke-direct/range {v3 .. v9}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v9, 0x3f6e7d56    # 0.9316f

    const v10, 0x3f6a7efa    # 0.916f

    const-string v5, "pripyat"

    const-string v6, "cop"

    const v7, 0x3f10ff97    # 0.5664f

    const v8, 0x3f0d013b    # 0.5508f

    invoke-direct/range {v4 .. v10}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v3, 0x2

    aput-object v4, v0, v3

    new-instance v5, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v10, -0x40800000    # -1.0f

    const/high16 v11, -0x40800000    # -1.0f

    const-string v6, "jupiter_underground"

    const-string v7, "cop"

    const v8, 0x3f028f5c    # 0.51f

    const v9, 0x3f4ccccd    # 0.8f

    invoke-direct/range {v5 .. v11}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v3, 0x3

    aput-object v5, v0, v3

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3f36e2eb    # 0.7144f

    const v12, 0x3e4be0df    # 0.1991f

    const-string v7, "l12_stancia"

    const-string v8, "soc"

    const v9, 0x3e811340    # 0.2521f

    const v10, 0x3b83126f    # 0.004f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v3, 0x4

    aput-object v6, v0, v3

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3f45cfab    # 0.7727f

    const v13, 0x3ec05bc0    # 0.3757f

    const-string v8, "l11_pripyat"

    const-string v9, "soc"

    const v10, 0x3ee4dd2f    # 0.447f

    const v11, 0x3e5f06f7    # 0.2178f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v3, 0x5

    aput-object v7, v0, v3

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3f3eb852    # 0.745f

    const v14, 0x3ef6ae7d    # 0.4818f

    const-string v9, "l10_radar"

    const-string v10, "soc"

    const v11, 0x3f038866    # 0.5138f

    const v12, 0x3ec2b6ae    # 0.3803f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v3, 0x6

    aput-object v8, v0, v3

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3f165fd9    # 0.5874f

    const v15, 0x3f0f8a09    # 0.5607f

    const-string v10, "l07_military"

    const-string v11, "soc"

    const v12, 0x3ecfd220    # 0.4059f

    const v13, 0x3ef66cf4    # 0.4813f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/4 v3, 0x7

    aput-object v9, v0, v3

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3e7d566d    # 0.2474f

    const v16, 0x3f177319    # 0.5916f

    const-string v11, "l09_deadcity"

    const-string v12, "soc"

    const v13, 0x3b9d4952    # 0.0048f

    const v14, 0x3ef71759    # 0.4826f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v3, 0x8

    aput-object v10, v0, v3

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3ecc63f1    # 0.3992f

    const v17, 0x3f3020c5    # 0.688f

    const-string v12, "l06_rostok"

    const-string v13, "soc"

    const v14, 0x3e838866    # 0.2569f

    const v15, 0x3f104817    # 0.5636f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v4, 0x9

    aput-object v11, v0, v4

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3f0a9fbe    # 0.5415f

    const v18, 0x3f3020c5    # 0.688f

    const-string v13, "l05_bar"

    const-string v14, "soc"

    const v15, 0x3ecc63f1    # 0.3992f

    const v16, 0x3f104817    # 0.5636f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v4, 0xa

    aput-object v12, v0, v4

    new-instance v5, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v10, 0x3e828f5c    # 0.255f

    const v11, 0x3f31f213    # 0.6951f

    const-string v6, "l08_yantar"

    const-string v7, "soc"

    const v8, 0x3dcb5dcc    # 0.0993f

    const v9, 0x3f2089a0    # 0.6271f

    invoke-direct/range {v5 .. v11}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v4, 0xb

    aput-object v5, v0, v4

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3f77ef9e    # 0.9685f

    const v12, 0x3f53a29c    # 0.8267f

    const-string v7, "l04_darkvalley"

    const-string v8, "soc"

    const v9, 0x3f0d566d    # 0.5521f

    const v10, 0x3f250481    # 0.6446f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0xc

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3f0bda51    # 0.5463f

    const v13, 0x3f4af4f1    # 0.7928f

    const-string v8, "l02_garbage"

    const-string v9, "soc"

    const v10, 0x3ebad42c    # 0.3649f

    const v11, 0x3f360419    # 0.711f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0xd

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3ead9e84    # 0.3391f

    const v14, 0x3f4fc505    # 0.8116f

    const-string v9, "l03_agroprom"

    const-string v10, "soc"

    const v11, 0x3e283e42    # 0.1643f

    const v12, 0x3f3d2f1b    # 0.739f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0xe

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3f0f837b    # 0.5606f

    const v15, 0x3f7f5c29    # 0.9975f

    const-string v10, "l01_escape"

    const-string v11, "soc"

    const v12, 0x3eb2fec5    # 0.3496f

    const v13, 0x3f501a37    # 0.8129f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0xf

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3f241206    # 0.6409f

    const v16, 0x3df0d845    # 0.1176f

    const-string v11, "stancia_2"

    const-string v12, "cs"

    const v13, 0x3e99096c    # 0.2989f

    const v14, 0x3d315b57    # 0.0433f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x10

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3e7b645a    # 0.2455f

    const v17, 0x3e9ce076    # 0.3064f

    const-string v12, "hospital"

    const-string v13, "cs"

    const v14, 0x3e487fcc    # 0.1958f

    const v15, 0x3e869ad4    # 0.2629f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x11

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3e3cb924    # 0.1843f

    const v18, 0x3ede83e4    # 0.4346f

    const-string v13, "limansk"

    const-string v14, "cs"

    const v15, 0x3d96872b    # 0.0735f

    const v16, 0x3ead1b71    # 0.3381f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x12

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3ebf2e49    # 0.3734f

    const v19, 0x3ef4f0d8    # 0.4784f

    const-string v14, "red_forest"

    const-string v15, "cs"

    const v16, 0x3e4c63f1    # 0.1996f

    const v17, 0x3ece075f    # 0.4024f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x13

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3f12f1aa    # 0.574f

    const v12, 0x3f0e5c92    # 0.5561f

    const-string v7, "military"

    const-string v8, "cs"

    const v9, 0x3ed53261    # 0.4164f

    const v10, 0x3ef97247    # 0.4872f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x14

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3e7e425b    # 0.2483f

    const v13, 0x3f30ff97    # 0.6914f

    const-string v8, "yantar"

    const-string v9, "cs"

    const v10, 0x3ddb22d1    # 0.107f

    const v11, 0x3f212d77    # 0.6296f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x15

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3f530553    # 0.8243f

    const v14, 0x3f49e83e    # 0.7887f

    const-string v9, "darkvalley"

    const-string v10, "cs"

    const v11, 0x3f34af4f    # 0.7058f

    const v12, 0x3f2f62b7    # 0.6851f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x16

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3f0ecbfb    # 0.5578f

    const v15, 0x3f4cc63f    # 0.7999f

    const-string v10, "garbage"

    const-string v11, "cs"

    const v12, 0x3eb9ce07    # 0.3629f

    const v13, 0x3f36fd22    # 0.7148f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x17

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3ea7bb30    # 0.3276f

    const v16, 0x3f50a3d7    # 0.815f

    const-string v11, "agroprom"

    const-string v12, "cs"

    const v13, 0x3e2b1c43    # 0.1671f

    const v14, 0x3f3eab36    # 0.7448f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x18

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3f0c985f    # 0.5492f

    const v17, 0x3f7d4fdf    # 0.9895f

    const-string v12, "escape"

    const-string v13, "cs"

    const v14, 0x3eb46dc6    # 0.3524f

    const v15, 0x3f5147ae    # 0.8175f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x19

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3eb182aa    # 0.3467f

    const v18, 0x3f7e48e9    # 0.9933f

    const-string v13, "marsh"

    const-string v14, "cs"

    const v15, 0x3d010625    # 0.0315f

    const v16, 0x3f5b020c    # 0.8555f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x1a

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3eb0068e    # 0.3438f

    const v19, 0x3f6d70a4    # 0.9275f

    const-string v14, "a/k00_marsh"

    const-string v15, "anomaly"

    const v16, 0x3cb020c5    # 0.0215f

    const v17, 0x3f4d5cfb    # 0.8022f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x1b

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3f0d013b    # 0.5508f

    const v12, 0x3f6c91d1    # 0.9241f

    const-string v7, "a/l01_escape"

    const-string v8, "anomaly"

    const v9, 0x3eb2fec5    # 0.3496f

    const v10, 0x3f4487fd    # 0.7677f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x1c

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3f7f0069    # 0.9961f

    const v13, 0x3f68793e    # 0.9081f

    const-string v8, "a/k01_darkscape"

    const-string v9, "anomaly"

    const v10, 0x3f2f41f2    # 0.6846f

    const v11, 0x3f494af5    # 0.7863f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x1d

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v13, -0x40800000    # -1.0f

    const/high16 v14, -0x40800000    # -1.0f

    const-string v9, "a/y04_pole"

    const-string v10, "anomaly"

    const v11, 0x3f108312    # 0.5645f

    const v12, 0x3f4aa64c    # 0.7916f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x1e

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3f0f41f2    # 0.5596f

    const v15, 0x3f406f69    # 0.7517f

    const-string v10, "a/l02_garbage"

    const-string v11, "anomaly"

    const v12, 0x3eb88659    # 0.3604f

    const v13, 0x3f2c9eed    # 0.6743f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x1f

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3ea5fd8b    # 0.3242f

    const v16, 0x3f43f141    # 0.7654f

    const-string v11, "a/l03_agroprom"

    const-string v12, "anomaly"

    const v13, 0x3e240b78    # 0.1602f

    const v14, 0x3f339c0f    # 0.7016f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x20

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3f54fdf4    # 0.832f

    const v17, 0x3f3dd2f2    # 0.7415f

    const-string v12, "a/l04_darkvalley"

    const-string v13, "anomaly"

    const v14, 0x3f35fd8b    # 0.7109f

    const v15, 0x3f25b574    # 0.6473f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x21

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v17, 0x3f800000    # 1.0f

    const v18, 0x3f258106    # 0.6465f

    const-string v13, "a/k02_trucks_cemetery"

    const-string v14, "anomaly"

    const v15, 0x3f308312    # 0.6895f

    const v16, 0x3f0652bd    # 0.5247f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x22

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3f0b020c    # 0.543f

    const v19, 0x3f266666    # 0.65f

    const-string v14, "a/l05_bar"

    const-string v15, "anomaly"

    const v16, 0x3ecb851f    # 0.3975f

    const v17, 0x3f096bba    # 0.5368f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x23

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3ecb851f    # 0.3975f

    const v12, 0x3f266666    # 0.65f

    const-string v7, "a/l06_rostok"

    const-string v8, "anomaly"

    const v9, 0x3e810625    # 0.252f

    const v10, 0x3f096bba    # 0.5368f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x24

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3e79096c    # 0.2432f

    const v13, 0x3f272b02    # 0.653f

    const-string v8, "a/l08_yantar"

    const-string v9, "anomaly"

    const v10, 0x3dc9eecc    # 0.0986f

    const v11, 0x3f18c7e3    # 0.5968f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x25

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3f1381d8    # 0.5762f

    const v14, 0x3f07ae14    # 0.53f

    const-string v9, "a/l07_military"

    const-string v10, "anomaly"

    const v11, 0x3ed47ae1    # 0.415f

    const v12, 0x3eef4f0e    # 0.4674f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x26

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3e780347    # 0.2422f

    const v15, 0x3f0ff2e5    # 0.5623f

    const-string v10, "a/l09_deadcity"

    const-string v11, "anomaly"

    const/4 v12, 0x0

    const v13, 0x3eed288d    # 0.4632f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x27

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3f404189    # 0.751f

    const v16, 0x3eecbfb1    # 0.4624f

    const-string v11, "a/l10_radar"

    const-string v12, "anomaly"

    const v13, 0x3f03bcd3    # 0.5146f

    const v14, 0x3ebd8adb    # 0.3702f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x28

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3ebe00d2    # 0.3711f

    const v17, 0x3eeb367a    # 0.4594f

    const-string v12, "a/l10_red_forest"

    const-string v13, "anomaly"

    const v14, 0x3e460aa6    # 0.1934f

    const v15, 0x3ec7d567    # 0.3903f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x29

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3e35f6fd    # 0.1777f

    const v18, 0x3ed6c8b4    # 0.4195f

    const-string v13, "a/l10_limansk"

    const-string v14, "anomaly"

    const v15, 0x3d841893    # 0.0645f

    const v16, 0x3ea9e1b1    # 0.3318f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x2a

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3e75f6fd    # 0.2402f

    const v19, 0x3e9b22d1    # 0.303f

    const-string v14, "a/l11_hospital"

    const-string v15, "anomaly"

    const v16, 0x3e420c4a    # 0.1895f

    const v17, 0x3e86e979    # 0.2635f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x2b

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3ee57a78    # 0.4482f

    const v12, 0x3ebb98c8    # 0.3664f

    const-string v7, "a/jupiter"

    const-string v8, "anomaly"

    const v9, 0x3e8a7efa    # 0.2705f

    const v10, 0x3e9837b5    # 0.2973f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x2c

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v12, -0x40800000    # -1.0f

    const/high16 v13, -0x40800000    # -1.0f

    const-string v8, "a/jupiter_underground"

    const-string v9, "anomaly"

    const v10, 0x3ed47ae1    # 0.415f

    const v11, 0x3eac3c9f    # 0.3364f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x2d

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3eec7e28    # 0.4619f

    const v14, 0x3e92f1aa    # 0.287f

    const-string v9, "a/zaton"

    const-string v10, "anomaly"

    const v11, 0x3e9182aa    # 0.2842f

    const v12, 0x3e5f212d    # 0.2179f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x2e

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3f5e00d2    # 0.8672f

    const v15, 0x3eb42c3d    # 0.3519f

    const-string v10, "a/pripyat"

    const-string v11, "anomaly"

    const v12, 0x3f29c0ec    # 0.6631f

    const v13, 0x3e8b923a    # 0.2726f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x2f

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v15, -0x40800000    # -1.0f

    const/high16 v16, -0x40800000    # -1.0f

    const-string v11, "a/l11_pripyat"

    const-string v12, "anomaly"

    const v13, 0x3f283e42    # 0.6572f

    const v14, 0x3ea24dd3    # 0.317f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x30

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3f35fd8b    # 0.7109f

    const v17, 0x3e4068dc    # 0.1879f

    const-string v12, "a/l12_stancia"

    const-string v13, "anomaly"

    const v14, 0x3ea10625    # 0.3145f

    const v15, 0x3de7a0f9    # 0.1131f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x31

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3f35fd8b    # 0.7109f

    const v18, 0x3de7a0f9    # 0.1131f

    const-string v13, "a/l12_stancia_2"

    const-string v14, "anomaly"

    const v15, 0x3ea10625    # 0.3145f

    const v16, 0x3d1ce076    # 0.0383f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x32

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3ecf0069    # 0.4043f

    const v19, 0x3d8b4396    # 0.068f

    const-string v14, "a/l13_generators"

    const-string v15, "anomaly"

    const v16, 0x3e42f838    # 0.1904f

    const/16 v17, 0x0

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x33

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3f52a305    # 0.8228f

    const v12, 0x3e513405    # 0.2043f

    const-string v7, "n/zaton"

    const-string v8, "ns"

    const v9, 0x3f209d49    # 0.6274f

    const v10, 0x3d570a3d    # 0.0525f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x34

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3e47fcb9    # 0.1953f

    const v13, 0x3e694467    # 0.2278f

    const-string v8, "n/generators"

    const-string v9, "ns"

    const v10, 0x3e160419    # 0.1465f

    const v11, 0x3e425aee    # 0.1898f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x35

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3eb844d0    # 0.3599f

    const v14, 0x3df4bc6a    # 0.1195f

    const-string v9, "n/l12_stancia_2"

    const-string v10, "ns"

    const v11, 0x3dfced91    # 0.1235f

    const v12, 0x3cfdf3b6    # 0.031f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x36

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3eb844d0    # 0.3599f

    const v15, 0x3e59999a    # 0.2125f

    const-string v10, "n/l12_stancia"

    const-string v11, "ns"

    const v12, 0x3dfced91    # 0.1235f

    const v13, 0x3df4bc6a    # 0.1195f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x37

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3f4d013b    # 0.8008f

    const v16, 0x3eb6bb99    # 0.3569f

    const-string v11, "n/jupiter"

    const-string v12, "ns"

    const v13, 0x3f1b020c    # 0.6055f

    const v14, 0x3e5205bc    # 0.2051f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x38

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3ec779a7    # 0.3896f

    const v17, 0x3ebb8bac    # 0.3663f

    const-string v12, "n/l11_pripyat"

    const-string v13, "ns"

    const v14, 0x3e647454    # 0.2231f

    const v15, 0x3e63d70a    # 0.2225f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x39

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3f06fd22    # 0.5273f

    const v18, 0x3eb8c7e3    # 0.3609f

    const-string v13, "n/pripyat"

    const-string v14, "ns"

    const v15, 0x3ec779a7    # 0.3896f

    const v16, 0x3e6978d5    # 0.228f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x3a

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3df5f6fd    # 0.1201f

    const v19, 0x3e9b22d1    # 0.303f

    const-string v14, "n/hospital"

    const-string v15, "ns"

    const v16, 0x3dc1f213    # 0.0947f

    const v17, 0x3e86e979    # 0.2635f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x3b

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3e1b089a    # 0.1514f

    const v12, 0x3ead7732    # 0.3388f

    const-string v7, "n/lost_village"

    const-string v8, "ns"

    const v9, 0x3dd1eb85    # 0.1025f

    const v10, 0x3e9f62b7    # 0.3113f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x3c

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3db61134    # 0.0889f

    const v13, 0x3ed6c8b4    # 0.4195f

    const-string v8, "n/limansk"

    const-string v9, "ns"

    const v10, 0x3d03e426    # 0.0322f

    const v11, 0x3ea9e1b1    # 0.3318f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x3d

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3ec04189    # 0.3755f

    const v14, 0x3eece704    # 0.4627f

    const-string v9, "n/l10_radar"

    const-string v10, "ns"

    const v11, 0x3e83bcd3    # 0.2573f

    const v12, 0x3ebd8adb    # 0.3702f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x3e

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3e3df3b6    # 0.1855f

    const v15, 0x3eeb367a    # 0.4594f

    const-string v10, "n/red_forest"

    const-string v11, "ns"

    const v12, 0x3dc60aa6    # 0.0967f

    const v13, 0x3ec7d567    # 0.3903f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x3f

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3e2cf41f    # 0.1689f

    const v16, 0x3f08d4fe    # 0.5345f

    const-string v11, "n/atp_for_test22"

    const-string v12, "ns"

    const v13, 0x3df5f6fd    # 0.1201f

    const v14, 0x3efe353f    # 0.4965f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x40

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3db0f27c    # 0.0864f

    const v17, 0x3f09999a    # 0.5375f

    const-string v12, "n/dead_city"

    const-string v13, "ns"

    const v14, 0x3d1a0275    # 0.0376f

    const v15, 0x3effbe77    # 0.4995f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x41

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3e96fd22    # 0.2949f

    const v18, 0x3f08c155    # 0.5342f

    const-string v13, "n/l07_military"

    const-string v14, "ns"

    const v15, 0x3e4ef34d    # 0.2021f

    const v16, 0x3eec8b44    # 0.462f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x42

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3e8b020c    # 0.2715f

    const v19, 0x3f266666    # 0.65f

    const-string v14, "n/l05_bar"

    const-string v15, "ns"

    const v16, 0x3e58c7e3    # 0.2117f

    const v17, 0x3f096bba    # 0.5368f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x43

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3e58c7e3    # 0.2117f

    const v12, 0x3f266666    # 0.65f

    const-string v7, "n/l06_rostok"

    const-string v8, "ns"

    const v9, 0x3e068db9    # 0.1314f

    const v10, 0x3f096bba    # 0.5368f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x44

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v12, 0x3e000000    # 0.125f

    const v13, 0x3f281062    # 0.6565f

    const-string v8, "n/l08_yantar"

    const-string v9, "ns"

    const v10, 0x3d39f55a    # 0.0454f

    const v11, 0x3f183127    # 0.5945f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x45

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3eaf0069    # 0.3418f

    const v14, 0x3f2d013b    # 0.6758f

    const-string v9, "n/aver"

    const-string v10, "ns"

    const v11, 0x3e8985f0    # 0.2686f

    const v12, 0x3f1e69ad    # 0.6188f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x46

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v14, 0x3ea00000    # 0.3125f

    const v15, 0x3f4594af    # 0.7718f

    const-string v10, "n/puzir"

    const-string v11, "ns"

    const v12, 0x3e8703b0    # 0.2637f

    const v13, 0x3f3be0df    # 0.7339f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x47

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3efab9f5    # 0.4897f

    const v16, 0x3f46ae7d    # 0.7761f

    const-string v11, "n/l04_darkvalley"

    const-string v12, "ns"

    const v13, 0x3e8dc5d6    # 0.2769f

    const v14, 0x3f1c49ba    # 0.6105f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x48

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3e8c3c9f    # 0.2739f

    const v17, 0x3f3ed289    # 0.7454f

    const-string v12, "n/l02_garbage"

    const-string v13, "ns"

    const v14, 0x3e398c7e    # 0.1812f

    const v15, 0x3f2bb98c    # 0.6708f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x49

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3e2c0831    # 0.168f

    const v18, 0x3f432ca5    # 0.7624f

    const-string v13, "n/l03_agroprom"

    const-string v14, "ns"

    const v15, 0x3da0f909    # 0.0786f

    const v16, 0x3f3240b8    # 0.6963f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x4a

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3e8ff972    # 0.2812f

    const v19, 0x3f6e69ad    # 0.9313f

    const-string v14, "n/l01_escape"

    const-string v15, "ns"

    const v16, 0x3e31758e    # 0.1733f

    const v17, 0x3f4374bc    # 0.7635f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x4b

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3efc84b6    # 0.4932f

    const v12, 0x3f6a511a    # 0.9153f

    const-string v7, "n/la15_darkscape"

    const-string v8, "ns"

    const v9, 0x3ea3bcd3    # 0.3198f

    const v10, 0x3f4930be    # 0.7859f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x4c

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v12, 0x3e30068e    # 0.1719f

    const v13, 0x3f6d70a4    # 0.9275f

    const-string v8, "n/marsh"

    const-string v9, "ns"

    const v10, 0x3c2f4f0e    # 0.0107f

    const v11, 0x3f4d5cfb    # 0.8022f

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x4d

    aput-object v7, v0, v5

    new-instance v8, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v13, 0x3f0f837b    # 0.5606f

    const v14, 0x3f7f5c29    # 0.9975f

    const-string v9, "t/escape"

    const-string v10, "ts"

    const v11, 0x3eb2fec5    # 0.3496f

    const v12, 0x3f501a37    # 0.8129f

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x4e

    aput-object v8, v0, v5

    new-instance v9, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v14, 0x3f0bda51    # 0.5463f

    const v15, 0x3f4af4f1    # 0.7928f

    const-string v10, "t/garbage"

    const-string v11, "ts"

    const v12, 0x3ebad42c    # 0.3649f

    const v13, 0x3f360419    # 0.711f

    invoke-direct/range {v9 .. v15}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x4f

    aput-object v9, v0, v5

    new-instance v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v15, 0x3ead9e84    # 0.3391f

    const v16, 0x3f4fc505    # 0.8116f

    const-string v11, "t/agroprom"

    const-string v12, "ts"

    const v13, 0x3e283e42    # 0.1643f

    const v14, 0x3f3d2f1b    # 0.739f

    invoke-direct/range {v10 .. v16}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x50

    aput-object v10, v0, v5

    new-instance v11, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v16, 0x3f77ef9e    # 0.9685f

    const v17, 0x3f53a29c    # 0.8267f

    const-string v12, "t/darkvalley"

    const-string v13, "ts"

    const v14, 0x3f0d566d    # 0.5521f

    const v15, 0x3f250481    # 0.6446f

    invoke-direct/range {v11 .. v17}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x51

    aput-object v11, v0, v5

    new-instance v12, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v17, 0x3f0a9fbe    # 0.5415f

    const v18, 0x3f3020c5    # 0.688f

    const-string v13, "t/bar"

    const-string v14, "ts"

    const v15, 0x3ecc63f1    # 0.3992f

    const v16, 0x3f104817    # 0.5636f

    invoke-direct/range {v12 .. v18}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x52

    aput-object v12, v0, v5

    new-instance v13, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v18, 0x3e828f5c    # 0.255f

    const v19, 0x3f31f213    # 0.6951f

    const-string v14, "t/yantar"

    const-string v15, "ts"

    const v16, 0x3dcb5dcc    # 0.0993f

    const v17, 0x3f2089a0    # 0.6271f

    invoke-direct/range {v13 .. v19}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x53

    aput-object v13, v0, v5

    new-instance v6, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const v11, 0x3f165fd9    # 0.5874f

    const v12, 0x3f0f8a09    # 0.5607f

    const-string v7, "t/military"

    const-string v8, "ts"

    const v9, 0x3ecfd220    # 0.4059f

    const v10, 0x3ef66cf4    # 0.4813f

    invoke-direct/range {v6 .. v12}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x54

    aput-object v6, v0, v5

    new-instance v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    const/high16 v12, -0x40800000    # -1.0f

    const/high16 v13, -0x40800000    # -1.0f

    const-string v8, "t/ts_nshep"

    const-string v9, "ts"

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;-><init>(Ljava/lang/String;Ljava/lang/String;FFFF)V

    const/16 v5, 0x55

    aput-object v7, v0, v5

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    .line 1340
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT:Ljava/util/Map;

    .line 1342
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_AN:Ljava/util/Map;

    .line 1344
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_NS:Ljava/util/Map;

    .line 1346
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_TS:Ljava/util/Map;

    .line 1347
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    .line 1349
    const-string v0, "labx8"

    const-string v5, "pripyat"

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "l03u_agr_underground"

    const-string v15, "l03_agroprom"

    filled-new-array {v0, v15}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "l04u_labx18"

    const-string v8, "l04_darkvalley"

    filled-new-array {v0, v8}, [Ljava/lang/String;

    move-result-object v0

    const-string v9, "l08u_brainlab"

    const-string v10, "l08_yantar"

    filled-new-array {v9, v10}, [Ljava/lang/String;

    move-result-object v9

    const-string v11, "l10u_bunker"

    const-string v12, "l10_radar"

    filled-new-array {v11, v12}, [Ljava/lang/String;

    move-result-object v11

    const-string v13, "l12u_sarcofag"

    const-string v14, "l12_stancia"

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v13

    move/from16 v16, v1

    const-string v1, "l12u_control_monolith"

    filled-new-array {v1, v14}, [Ljava/lang/String;

    move-result-object v1

    move/from16 v17, v2

    const-string v2, "l12_stancia_2"

    filled-new-array {v2, v14}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "agroprom_underground"

    const-string v4, "agroprom"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    move-object/from16 v62, v8

    move-object v8, v0

    move-object/from16 v0, v62

    move-object/from16 v62, v12

    move-object v12, v1

    move-object v1, v10

    move-object v10, v11

    move-object v11, v13

    move-object v13, v2

    move-object/from16 v2, v62

    move-object/from16 v62, v14

    move-object v14, v3

    move-object/from16 v3, v62

    filled-new-array/range {v6 .. v14}, [[Ljava/lang/String;

    move-result-object v6

    move/from16 v7, v17

    :goto_0
    const/16 v8, 0x9

    if-ge v7, v8, :cond_0

    .line 1352
    aget-object v8, v6, v7

    sget-object v9, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT:Ljava/util/Map;

    aget-object v10, v8, v17

    aget-object v8, v8, v16

    invoke-interface {v9, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1353
    :cond_0
    const-string v6, "\u0417\u0430\u0442\u043e\u043d"

    const-string v7, "zaton"

    filled-new-array {v7, v6}, [Ljava/lang/String;

    move-result-object v20

    const-string v6, "\u042e\u043f\u0438\u0442\u0435\u0440"

    const-string v8, "jupiter"

    filled-new-array {v8, v6}, [Ljava/lang/String;

    move-result-object v21

    const-string v6, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v22

    const-string v6, "jupiter_underground"

    const-string v9, "\u041f\u0443\u0442\u0435\u043f\u0440\u043e\u0432\u043e\u0434"

    filled-new-array {v6, v9}, [Ljava/lang/String;

    move-result-object v23

    const-string v6, "\u0427\u0410\u042d\u0421"

    filled-new-array {v3, v6}, [Ljava/lang/String;

    move-result-object v24

    const-string v6, "l11_pripyat"

    const-string v9, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    filled-new-array {v6, v9}, [Ljava/lang/String;

    move-result-object v25

    const-string v6, "\u0420\u0430\u0434\u0430\u0440"

    filled-new-array {v2, v6}, [Ljava/lang/String;

    move-result-object v26

    const-string v6, "l07_military"

    const-string v9, "\u0410\u0440\u043c\u0435\u0439\u0441\u043a\u0438\u0435 \u0441\u043a\u043b\u0430\u0434\u044b"

    filled-new-array {v6, v9}, [Ljava/lang/String;

    move-result-object v27

    const-string v6, "l09_deadcity"

    const-string v10, "\u041c\u0451\u0440\u0442\u0432\u044b\u0439 \u0433\u043e\u0440\u043e\u0434"

    filled-new-array {v6, v10}, [Ljava/lang/String;

    move-result-object v28

    const-string v6, "l06_rostok"

    const-string v10, "\u0414\u0438\u043a\u0430\u044f \u0442\u0435\u0440\u0440\u0438\u0442\u043e\u0440\u0438\u044f"

    filled-new-array {v6, v10}, [Ljava/lang/String;

    move-result-object v29

    const-string v6, "l05_bar"

    const-string v10, "\u0411\u0430\u0440"

    filled-new-array {v6, v10}, [Ljava/lang/String;

    move-result-object v30

    const-string v6, "\u042f\u043d\u0442\u0430\u0440\u044c"

    filled-new-array {v1, v6}, [Ljava/lang/String;

    move-result-object v31

    const-string v11, "\u0422\u0451\u043c\u043d\u0430\u044f \u0434\u043e\u043b\u0438\u043d\u0430"

    filled-new-array {v0, v11}, [Ljava/lang/String;

    move-result-object v32

    const-string v12, "l02_garbage"

    const-string v13, "\u0421\u0432\u0430\u043b\u043a\u0430"

    filled-new-array {v12, v13}, [Ljava/lang/String;

    move-result-object v33

    const-string v12, "\u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c"

    filled-new-array {v15, v12}, [Ljava/lang/String;

    move-result-object v34

    const-string v14, "l01_escape"

    move-object/from16 v36, v7

    const-string v7, "\u041a\u043e\u0440\u0434\u043e\u043d"

    filled-new-array {v14, v7}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array/range {v20 .. v35}, [[Ljava/lang/String;

    move-result-object v14

    move-object/from16 v21, v8

    move-object/from16 v20, v14

    move/from16 v14, v17

    :goto_1
    const/16 v8, 0x10

    if-ge v14, v8, :cond_1

    .line 1357
    aget-object v8, v20, v14

    move-object/from16 v22, v8

    sget-object v8, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    move/from16 v23, v14

    aget-object v14, v22, v17

    move-object/from16 v24, v10

    aget-object v10, v22, v16

    invoke-interface {v8, v14, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v23, 0x1

    move-object/from16 v10, v24

    goto :goto_1

    :cond_1
    move-object/from16 v24, v10

    .line 1358
    const-string v8, "marsh"

    const-string v10, "\u0411\u043e\u043b\u043e\u0442\u0430"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v25

    const-string v8, "escape"

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v26

    const-string v8, "garbage"

    filled-new-array {v8, v13}, [Ljava/lang/String;

    move-result-object v27

    filled-new-array {v4, v12}, [Ljava/lang/String;

    move-result-object v28

    const-string v8, "darkvalley"

    filled-new-array {v8, v11}, [Ljava/lang/String;

    move-result-object v29

    const-string v10, "yantar"

    filled-new-array {v10, v6}, [Ljava/lang/String;

    move-result-object v30

    const-string v10, "red_forest"

    const-string v14, "\u0420\u044b\u0436\u0438\u0439 \u043b\u0435\u0441"

    filled-new-array {v10, v14}, [Ljava/lang/String;

    move-result-object v31

    const-string v10, "military"

    filled-new-array {v10, v9}, [Ljava/lang/String;

    move-result-object v32

    const-string v14, "limansk"

    move-object/from16 v20, v10

    const-string v10, "\u041b\u0438\u043c\u0430\u043d\u0441\u043a"

    filled-new-array {v14, v10}, [Ljava/lang/String;

    move-result-object v33

    const-string v10, "hospital"

    const-string v14, "\u0413\u043e\u0441\u043f\u0438\u0442\u0430\u043b\u044c"

    filled-new-array {v10, v14}, [Ljava/lang/String;

    move-result-object v34

    const-string v10, "stancia_2"

    const-string v14, "\u0427\u0410\u042d\u0421"

    filled-new-array {v10, v14}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array/range {v25 .. v35}, [[Ljava/lang/String;

    move-result-object v10

    move-object/from16 v22, v10

    move/from16 v14, v17

    :goto_2
    const/16 v10, 0xb

    if-ge v14, v10, :cond_2

    .line 1361
    aget-object v10, v22, v14

    move-object/from16 v23, v10

    sget-object v10, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    move/from16 v25, v14

    aget-object v14, v23, v17

    move-object/from16 v26, v8

    aget-object v8, v23, v16

    invoke-interface {v10, v14, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v25, 0x1

    move-object/from16 v8, v26

    goto :goto_2

    :cond_2
    move-object/from16 v26, v8

    .line 1362
    const-string v8, "labx8"

    filled-new-array {v8, v5}, [Ljava/lang/String;

    move-result-object v27

    const-string v8, "l03u_agr_underground"

    filled-new-array {v8, v15}, [Ljava/lang/String;

    move-result-object v28

    const-string v8, "l04u_labx18"

    filled-new-array {v8, v0}, [Ljava/lang/String;

    move-result-object v29

    const-string v8, "l08u_brainlab"

    filled-new-array {v8, v1}, [Ljava/lang/String;

    move-result-object v30

    const-string v8, "l10u_bunker"

    filled-new-array {v8, v2}, [Ljava/lang/String;

    move-result-object v31

    const-string v8, "l12u_sarcofag"

    filled-new-array {v8, v3}, [Ljava/lang/String;

    move-result-object v32

    const-string v8, "l12u_control_monolith"

    filled-new-array {v8, v3}, [Ljava/lang/String;

    move-result-object v33

    const-string v8, "l13u_warlab"

    const-string v10, "l13_generators"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v34

    filled-new-array/range {v27 .. v34}, [[Ljava/lang/String;

    move-result-object v8

    move/from16 v10, v17

    :goto_3
    const/16 v14, 0x8

    if-ge v10, v14, :cond_3

    .line 1365
    aget-object v14, v8, v10

    move-object/from16 v22, v8

    sget-object v8, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_AN:Ljava/util/Map;

    move/from16 v23, v10

    aget-object v10, v14, v17

    aget-object v14, v14, v16

    invoke-interface {v8, v10, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v10, v23, 0x1

    move-object/from16 v8, v22

    goto :goto_3

    .line 1366
    :cond_3
    const-string v8, "k00_marsh"

    const-string v10, "\u0411\u043e\u043b\u043e\u0442\u0430"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v37

    const-string v8, "l01_escape"

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v38

    const-string v8, "k01_darkscape"

    const-string v10, "\u0422\u0451\u043c\u043d\u0430\u044f \u043b\u043e\u0449\u0438\u043d\u0430"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v39

    const-string v8, "y04_pole"

    const-string v10, "\u041f\u043e\u043b\u044f\u043d\u0430"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v40

    const-string v8, "l02_garbage"

    filled-new-array {v8, v13}, [Ljava/lang/String;

    move-result-object v41

    filled-new-array {v15, v12}, [Ljava/lang/String;

    move-result-object v42

    filled-new-array {v0, v11}, [Ljava/lang/String;

    move-result-object v43

    const-string v8, "k02_trucks_cemetery"

    const-string v10, "\u041a\u043b\u0430\u0434\u0431\u0438\u0449\u0435 \u0442\u0435\u0445\u043d\u0438\u043a\u0438"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v44

    const-string v8, "l05_bar"

    move-object/from16 v10, v24

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v45

    const-string v8, "l06_rostok"

    const-string v14, "\u0414\u0438\u043a\u0430\u044f \u0442\u0435\u0440\u0440\u0438\u0442\u043e\u0440\u0438\u044f"

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v46

    filled-new-array {v1, v6}, [Ljava/lang/String;

    move-result-object v47

    const-string v8, "l07_military"

    filled-new-array {v8, v9}, [Ljava/lang/String;

    move-result-object v48

    const-string v8, "l09_deadcity"

    const-string v14, "\u041c\u0451\u0440\u0442\u0432\u044b\u0439 \u0433\u043e\u0440\u043e\u0434"

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v49

    const-string v8, "\u0420\u0430\u0434\u0430\u0440"

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v50

    const-string v8, "l10_red_forest"

    const-string v14, "\u0420\u044b\u0436\u0438\u0439 \u043b\u0435\u0441"

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v51

    const-string v8, "l10_limansk"

    const-string v14, "\u041b\u0438\u043c\u0430\u043d\u0441\u043a"

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v52

    const-string v8, "l11_hospital"

    const-string v14, "\u0413\u043e\u0441\u043f\u0438\u0442\u0430\u043b\u044c"

    filled-new-array {v8, v14}, [Ljava/lang/String;

    move-result-object v53

    const-string v8, "\u042e\u043f\u0438\u0442\u0435\u0440"

    move-object/from16 v14, v21

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v54

    const-string v8, "jupiter_underground"

    move-object/from16 v21, v4

    const-string v4, "\u041f\u0443\u0442\u0435\u043f\u0440\u043e\u0432\u043e\u0434"

    filled-new-array {v8, v4}, [Ljava/lang/String;

    move-result-object v55

    const-string v4, "\u0417\u0430\u0442\u043e\u043d"

    move-object/from16 v8, v36

    filled-new-array {v8, v4}, [Ljava/lang/String;

    move-result-object v56

    const-string v4, "\u041e\u043a\u0440\u0430\u0438\u043d\u044b \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v57

    const-string v4, "l11_pripyat"

    move-object/from16 v22, v7

    const-string v7, "\u0426\u0435\u043d\u0442\u0440 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v58

    const-string v4, "\u042e\u0433 \u0427\u0410\u042d\u0421"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v59

    const-string v4, "l12_stancia_2"

    const-string v7, "\u0421\u0435\u0432\u0435\u0440 \u0427\u0410\u042d\u0421"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v60

    const-string v4, "l13_generators"

    const-string v7, "\u0413\u0435\u043d\u0435\u0440\u0430\u0442\u043e\u0440\u044b"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v61

    filled-new-array/range {v37 .. v61}, [[Ljava/lang/String;

    move-result-object v4

    move-object/from16 v23, v4

    move/from16 v7, v17

    :goto_4
    const/16 v4, 0x19

    if-ge v7, v4, :cond_4

    .line 1373
    aget-object v4, v23, v7

    move-object/from16 v24, v4

    sget-object v4, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    move/from16 v25, v7

    aget-object v7, v24, v17

    move-object/from16 v27, v12

    new-instance v12, Ljava/lang/StringBuilder;

    move-object/from16 v28, v15

    const-string v15, "a/"

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aget-object v12, v24, v16

    invoke-interface {v4, v7, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v25, 0x1

    move-object/from16 v12, v27

    move-object/from16 v15, v28

    goto :goto_4

    :cond_4
    move-object/from16 v27, v12

    move-object/from16 v28, v15

    .line 1374
    const-string v4, "\u0417\u0430\u0442\u043e\u043d"

    filled-new-array {v8, v4}, [Ljava/lang/String;

    move-result-object v29

    const-string v4, "generators"

    const-string v7, "\u0413\u0435\u043d\u0435\u0440\u0430\u0442\u043e\u0440\u044b"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v30

    const-string v4, "l12_stancia_2"

    const-string v7, "\u0427\u0410\u042d\u0421-2"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v31

    const-string v4, "\u0427\u0410\u042d\u0421-1"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v32

    const-string v4, "\u042e\u043f\u0438\u0442\u0435\u0440"

    filled-new-array {v14, v4}, [Ljava/lang/String;

    move-result-object v33

    const-string v4, "l11_pripyat"

    const-string v7, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    filled-new-array {v4, v7}, [Ljava/lang/String;

    move-result-object v34

    const-string v4, "\u0412\u043e\u0441\u0442\u043e\u0447\u043d\u0430\u044f \u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v35

    const-string v4, "hospital"

    const-string v5, "\u0413\u043e\u0441\u043f\u0438\u0442\u0430\u043b\u044c"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v36

    const-string v4, "lost_village"

    const-string v5, "\u0421\u0442\u0430\u0440\u0430\u044f \u0434\u0435\u0440\u0435\u0432\u043d\u044f"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v37

    const-string v4, "limansk"

    const-string v5, "\u041b\u0438\u043c\u0430\u043d\u0441\u043a"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v38

    const-string v4, "\u0420\u0430\u0434\u0430\u0440"

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v39

    const-string v4, "red_forest"

    const-string v5, "\u041a\u0440\u0430\u0441\u043d\u044b\u0439 \u043b\u0435\u0441"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v40

    const-string v4, "atp_for_test22"

    const-string v5, "\u0410\u0422\u041f"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v41

    const-string v4, "dead_city"

    const-string v5, "\u041c\u0451\u0440\u0442\u0432\u044b\u0439 \u0433\u043e\u0440\u043e\u0434"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v42

    const-string v4, "l07_military"

    filled-new-array {v4, v9}, [Ljava/lang/String;

    move-result-object v43

    const-string v4, "l05_bar"

    filled-new-array {v4, v10}, [Ljava/lang/String;

    move-result-object v44

    const-string v4, "l06_rostok"

    const-string v5, "\u0414\u0438\u043a\u0430\u044f \u0442\u0435\u0440\u0440\u0438\u0442\u043e\u0440\u0438\u044f"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v45

    filled-new-array {v1, v6}, [Ljava/lang/String;

    move-result-object v46

    const-string v4, "aver"

    const-string v5, "\u041d\u0435\u0440\u0430\u0437\u0432\u0435\u0434\u0430\u043d\u043d\u0430\u044f \u0437\u0435\u043c\u043b\u044f"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v47

    const-string v4, "puzir"

    const-string v5, "\u0417\u0430\u0431\u044b\u0442\u044b\u0439 \u043b\u0435\u0441"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v48

    filled-new-array {v0, v11}, [Ljava/lang/String;

    move-result-object v49

    const-string v4, "l02_garbage"

    filled-new-array {v4, v13}, [Ljava/lang/String;

    move-result-object v50

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v51

    const-string v7, "l01_escape"

    move-object/from16 v12, v22

    filled-new-array {v7, v12}, [Ljava/lang/String;

    move-result-object v52

    const-string v7, "la15_darkscape"

    const-string v15, "\u041b\u043e\u0449\u0438\u043d\u0430"

    filled-new-array {v7, v15}, [Ljava/lang/String;

    move-result-object v53

    const-string v7, "marsh"

    const-string v15, "\u0411\u043e\u043b\u043e\u0442\u0430"

    filled-new-array {v7, v15}, [Ljava/lang/String;

    move-result-object v54

    filled-new-array/range {v29 .. v54}, [[Ljava/lang/String;

    move-result-object v7

    move-object/from16 v22, v7

    move/from16 v15, v17

    :goto_5
    const/16 v7, 0x1a

    if-ge v15, v7, :cond_5

    .line 1375
    aget-object v7, v22, v15

    move-object/from16 v23, v7

    sget-object v7, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    move/from16 v24, v15

    aget-object v15, v23, v17

    move-object/from16 v25, v9

    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v27, v6

    const-string v6, "n/"

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aget-object v9, v23, v16

    invoke-interface {v7, v6, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v15, v24, 0x1

    move-object/from16 v9, v25

    move-object/from16 v6, v27

    goto :goto_5

    :cond_5
    move-object/from16 v27, v6

    move-object/from16 v25, v9

    .line 1376
    const-string v6, "l03u_agr_underground"

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v28

    const-string v6, "l04u_labx18"

    filled-new-array {v6, v0}, [Ljava/lang/String;

    move-result-object v29

    const-string v0, "l08u_brainlab"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v30

    const-string v0, "l10u_bunker"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v31

    const-string v0, "l12u_sarcofag"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v32

    const-string v0, "l12u_control_monolith"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v33

    const-string v0, "labx8"

    filled-new-array {v0, v8}, [Ljava/lang/String;

    move-result-object v34

    const-string v0, "jupiter_underground"

    filled-new-array {v0, v14}, [Ljava/lang/String;

    move-result-object v35

    const-string v0, "warlab"

    const-string v1, "generators"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v36

    const-string v0, "av_peshera"

    const-string v1, "aver"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v37

    const-string v0, "peshera"

    filled-new-array {v0, v5}, [Ljava/lang/String;

    move-result-object v38

    filled-new-array/range {v28 .. v38}, [[Ljava/lang/String;

    move-result-object v0

    move/from16 v1, v17

    const/16 v2, 0xb

    :goto_6
    if-ge v1, v2, :cond_6

    .line 1377
    aget-object v3, v0, v1

    sget-object v5, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_NS:Ljava/util/Map;

    aget-object v6, v3, v17

    aget-object v3, v3, v16

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1379
    :cond_6
    const-string v0, "escape"

    filled-new-array {v0, v12}, [Ljava/lang/String;

    move-result-object v28

    const-string v0, "garbage"

    filled-new-array {v0, v13}, [Ljava/lang/String;

    move-result-object v29

    move-object/from16 v0, v21

    filled-new-array {v0, v4}, [Ljava/lang/String;

    move-result-object v30

    move-object/from16 v1, v26

    filled-new-array {v1, v11}, [Ljava/lang/String;

    move-result-object v31

    const-string v2, "ts_nshep"

    const-string v3, "\u041d\u043e\u0432\u043e\u0448\u0435\u043f\u0435\u043b\u0438\u0447\u0438"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v32

    const-string v2, "bar"

    filled-new-array {v2, v10}, [Ljava/lang/String;

    move-result-object v33

    const-string v2, "yantar"

    move-object/from16 v3, v27

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v34

    move-object/from16 v2, v20

    move-object/from16 v3, v25

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v35

    filled-new-array/range {v28 .. v35}, [[Ljava/lang/String;

    move-result-object v3

    move/from16 v4, v17

    const/16 v14, 0x8

    :goto_7
    if-ge v4, v14, :cond_7

    .line 1381
    aget-object v5, v3, v4

    sget-object v6, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    aget-object v7, v5, v17

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "t/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aget-object v5, v5, v16

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 1382
    :cond_7
    const-string v3, "agroprom_underground"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "labx18"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "ts_valley_katakomb"

    filled-new-array {v4, v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v4, "ts_military_katakomb"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "ts_millab"

    filled-new-array {v5, v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v3, v1, v4, v2}, [[Ljava/lang/String;

    move-result-object v0

    move/from16 v1, v17

    :goto_8
    const/4 v2, 0x5

    if-ge v1, v2, :cond_8

    .line 1384
    aget-object v2, v0, v1

    sget-object v3, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_TS:Ljava/util/Map;

    aget-object v4, v2, v17

    aget-object v2, v2, v16

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 1416
    :cond_8
    const-string v0, "anomaly"

    const-string v1, "ns"

    const-string v2, "cop"

    const-string v3, "soc"

    const-string v4, "cs"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->GAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 1431
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1410
    const-string v0, "cop"

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    .line 1413
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->people:Ljava/util/Map;

    .line 1414
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->owners:Ljava/util/Map;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1418
    iput v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iput v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    .line 1422
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    .line 1423
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    .line 1424
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    .line 1425
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    filled-new-array {v0, v2, v3, v4, v5}, [Landroid/graphics/RectF;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->seg:[Landroid/graphics/RectF;

    .line 1426
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zin:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zout:Landroid/graphics/RectF;

    .line 1427
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    .line 1428
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    .line 1432
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->setClickable(Z)V

    .line 1433
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lru/stalker/anomaly/SocialViews$SectionMap$1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SocialViews$SectionMap$1;-><init>(Lru/stalker/anomaly/SocialViews$SectionMap;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaler:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method private baseScale(Landroid/graphics/Bitmap;)F
    .locals 2

    .line 1446
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method private clamp(Landroid/graphics/Bitmap;)V
    .locals 3

    .line 1457
    iget v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->fitted(Landroid/graphics/Bitmap;FFF)[F

    move-result-object p1

    const/4 v0, 0x1

    .line 1458
    aget v0, p1, v0

    iput v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    const/4 v0, 0x2

    .line 1459
    aget p1, p1, v0

    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    return-void
.end method

.method private drawCompass(Landroid/graphics/Canvas;)V
    .locals 8

    const/high16 v0, 0x41500000    # 13.0f

    .line 1858
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    sub-float/2addr v1, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v0

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    .line 1859
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v5, -0x19f9f8fa

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1860
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1861
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1862
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1863
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v5, -0x771776c4

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1864
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1865
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1866
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1867
    const-string v4, "cop"

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {p1, v4, v1, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 1868
    :cond_0
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1869
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    sub-float v5, v3, v0

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {p0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    add-float/2addr v5, v7

    invoke-virtual {v4, v1, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1870
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    add-float/2addr v7, v1

    invoke-virtual {v4, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1871
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    sub-float v7, v1, v7

    invoke-virtual {v4, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1872
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 1873
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v7, -0x1facc4

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 1874
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1875
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 1876
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    add-float/2addr v0, v3

    invoke-direct {p0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    sub-float v7, v0, v7

    invoke-virtual {v4, v1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1877
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    add-float/2addr v7, v1

    invoke-virtual {v4, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1878
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    sub-float v5, v1, v5

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1879
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 1880
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v4, -0x474f60

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1881
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1882
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1883
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1884
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1885
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1886
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v4, -0x1c2c14

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1887
    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-direct {p0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v6, v5}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1888
    const-string v3, "\u0421\u0415\u0412\u0415\u0420"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    add-float/2addr v0, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1889
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 1890
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private drawGameSwitch(Landroid/graphics/Canvas;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1894
    iget v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->countCop:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0417\u041e\u0412 \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->countSoc:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0422\u0415\u041d\u042c \u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->countCs:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u041d\u0415\u0411\u041e \u00b7 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->countAn:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f \u00b7 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->countNs:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0421\u041e\u041b\u042f\u041d\u041a\u0410 \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v2, v3, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    .line 1895
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1896
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x41180000    # 9.5f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1897
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v5, 0x3df5c28f    # 0.12f

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/4 v5, 0x0

    move v6, v5

    const/4 v7, 0x0

    :goto_0
    const/high16 v8, 0x41a00000    # 20.0f

    const/4 v9, 0x5

    if-ge v6, v9, :cond_0

    .line 1900
    aget-object v9, v2, v6

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v10, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v9

    invoke-direct {v0, v8}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v8

    add-float/2addr v9, v8

    add-float/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1901
    :cond_0
    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/high16 v10, 0x41800000    # 16.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v11

    sub-float/2addr v6, v11

    cmpl-float v6, v7, v6

    if-lez v6, :cond_1

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    sub-float/2addr v11, v10

    int-to-float v10, v9

    invoke-direct {v0, v8}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v12

    mul-float/2addr v12, v10

    sub-float/2addr v11, v12

    invoke-direct {v0, v8}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v12

    mul-float/2addr v10, v12

    sub-float/2addr v7, v10

    div-float/2addr v11, v7

    const v7, 0x3f19999a    # 0.6f

    invoke-static {v7, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float/2addr v4, v7

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1902
    :cond_1
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    add-float/2addr v4, v7

    iget-object v7, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    add-float/2addr v7, v6

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    .line 1903
    new-array v10, v9, [F

    move v11, v5

    const/4 v12, 0x0

    :goto_1
    if-ge v11, v9, :cond_2

    .line 1906
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    aget-object v14, v2, v11

    invoke-virtual {v13, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v13

    invoke-direct {v0, v8}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    add-float/2addr v13, v14

    aput v13, v10, v11

    add-float/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 1909
    :cond_2
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    add-float/2addr v12, v4

    add-float v9, v7, v6

    invoke-virtual {v8, v4, v7, v12, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1910
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v11, -0x19f9f8fa

    invoke-virtual {v8, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1911
    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v13

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v13, v14, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move v8, v4

    .line 1913
    :goto_2
    sget-object v13, Lru/stalker/anomaly/SocialViews$SectionMap;->GAMES:[Ljava/lang/String;

    array-length v14, v13

    if-ge v5, v14, :cond_5

    .line 1914
    aget v14, v10, v5

    .line 1915
    aget-object v13, v13, v5

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 1916
    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->seg:[Landroid/graphics/RectF;

    aget-object v15, v15, v5

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v16

    sub-float v11, v7, v16

    add-float/2addr v14, v8

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    add-float/2addr v3, v9

    invoke-virtual {v15, v8, v11, v14, v3}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v13, :cond_3

    .line 1918
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v8, v7, v14, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1919
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/LinearGradient;

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    const v23, -0x3d95de

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v18, 0x0

    const/16 v20, 0x0

    const v22, -0x1067af

    move/from16 v19, v11

    move/from16 v21, v15

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v11, v17

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1920
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v15

    move-object/from16 v16, v2

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    iget-object v11, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v15, v2, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1921
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_3

    :cond_3
    move-object/from16 v16, v2

    .line 1923
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    if-eqz v13, :cond_4

    const v3, -0xe5edfa

    goto :goto_4

    :cond_4
    const v3, -0x595d72

    :goto_4
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1924
    aget-object v2, v16, v5

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    add-float/2addr v8, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v11, v6, v3

    add-float/2addr v11, v7

    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v13}, Landroid/text/TextPaint;->descent()F

    move-result v13

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v15}, Landroid/text/TextPaint;->ascent()F

    move-result v15

    add-float/2addr v13, v15

    div-float/2addr v13, v3

    sub-float/2addr v11, v13

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v8, v11, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v5, v5, 0x1

    move v8, v14

    move-object/from16 v2, v16

    const/high16 v11, 0x40400000    # 3.0f

    goto/16 :goto_2

    .line 1927
    :cond_5
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v4, v7, v12, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1928
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1929
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1930
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v3, 0x66e8893c

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1931
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const/high16 v11, 0x40400000    # 3.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1932
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1933
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void
.end method

.method private drawSection(Landroid/graphics/Canvas;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p2

    .line 1670
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    move-object/from16 v3, p3

    invoke-direct {v0, v7, v3, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->screen(Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 1671
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->people:Ljava/util/Map;

    iget-object v3, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/util/List;

    const/4 v9, 0x0

    if-nez v8, :cond_0

    move v10, v9

    goto :goto_0

    .line 1672
    :cond_0
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    move v10, v2

    .line 1673
    :goto_0
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->owners:Ljava/util/Map;

    iget-object v3, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, [Ljava/lang/Object;

    if-eqz v11, :cond_1

    .line 1674
    aget-object v2, v11, v9

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1

    :cond_1
    const v2, -0x1776c4

    :goto_1
    move v12, v2

    .line 1675
    iget-object v2, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1676
    invoke-static {}, Lru/stalker/anomaly/SocialViews;->phase()F

    move-result v13

    .line 1677
    iget-boolean v3, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    const/high16 v14, -0x1000000

    const/high16 v16, 0x41300000    # 11.0f

    const/high16 v4, 0x41180000    # 9.5f

    const v6, -0x1c2c14

    const/high16 v19, 0x40000000    # 2.0f

    const/4 v9, 0x0

    const/high16 v15, 0x40800000    # 4.0f

    if-eqz v3, :cond_5

    .line 1678
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    if-eqz v2, :cond_2

    move/from16 v11, v16

    goto :goto_2

    :cond_2
    const/high16 v11, 0x41100000    # 9.0f

    :goto_2
    invoke-direct {v0, v11}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v11

    .line 1679
    iget-object v13, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1680
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v13, -0x19f4f3f6

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1681
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v11, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1682
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1683
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_3

    const/high16 v2, 0x40200000    # 2.5f

    goto :goto_3

    :cond_3
    const v2, 0x3fcccccd    # 1.6f

    :goto_3
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1684
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    if-lez v10, :cond_4

    const v12, -0x942395

    :cond_4
    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1685
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v11, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1686
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1687
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1688
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1689
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1690
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 1691
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float v5, v5, v19

    sub-float v5, v8, v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1692
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1693
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-virtual {v2, v5, v9, v9, v14}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1694
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1695
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v4, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1696
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v4, -0xf1c2c14

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1697
    iget-object v2, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->nameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    add-float/2addr v3, v11

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v8, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1698
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 1699
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v9}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void

    .line 1703
    :cond_5
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1704
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v5, 0xffffff

    and-int/2addr v5, v12

    if-eqz v2, :cond_6

    const/16 v21, 0x38

    goto :goto_4

    :cond_6
    if-eqz v11, :cond_7

    const/16 v21, 0x22

    goto :goto_4

    :cond_7
    const/16 v21, 0xc

    :goto_4
    shl-int/lit8 v21, v21, 0x18

    or-int v4, v5, v21

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1705
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v14, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1706
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x41200000    # 10.0f

    if-eqz v2, :cond_8

    .line 1708
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v5, 0x40266666    # 2.6f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1709
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1710
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-virtual {v4, v5, v9, v9, v12}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1711
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1712
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_7

    .line 1714
    :cond_8
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    if-eqz v11, :cond_9

    const v6, 0x3fe66666    # 1.8f

    goto :goto_5

    :cond_9
    const v6, 0x3f99999a    # 1.2f

    :goto_5
    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1715
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    if-eqz v11, :cond_a

    const/16 v6, 0xd0

    goto :goto_6

    :cond_a
    const/16 v6, 0x80

    :goto_6
    shl-int/lit8 v6, v6, 0x18

    or-int/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1716
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-direct {v0, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_7
    if-eqz v2, :cond_b

    .line 1720
    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    .line 1721
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1722
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1723
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v14

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    move/from16 v22, v3

    move v3, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1724
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float v5, v1, v14

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1725
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v4, v1, v14

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1726
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v5, v1, v14

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1728
    :cond_b
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1729
    iget-object v1, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->nameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 1730
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v2, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1731
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v14, 0x41100000    # 9.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1732
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3e0f5c29    # 0.14f

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1733
    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v4, 0x42840000    # 66.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    cmpg-float v1, v1, v4

    const/4 v4, 0x1

    if-ltz v1, :cond_d

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v5, 0x42700000    # 60.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    cmpg-float v1, v1, v5

    if-ltz v1, :cond_d

    iget-object v1, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    add-float/2addr v1, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    cmpl-float v1, v1, v5

    if-lez v1, :cond_c

    goto :goto_8

    :cond_c
    const/4 v1, 0x0

    goto :goto_9

    :cond_d
    :goto_8
    move v1, v4

    .line 1734
    :goto_9
    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x42b40000    # 90.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_f

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x42a00000    # 80.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_e

    goto :goto_a

    :cond_e
    const/16 v18, 0x0

    goto :goto_b

    :cond_f
    :goto_a
    move/from16 v18, v4

    :goto_b
    if-eqz v1, :cond_10

    move-object/from16 v1, p1

    move-object v2, v7

    move v4, v10

    move-object v5, v11

    move v6, v12

    .line 1736
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->drawTiny(Landroid/graphics/Canvas;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Ljava/lang/String;I[Ljava/lang/Object;I)V

    move-object v6, v0

    return-void

    :cond_10
    move-object/from16 v1, p1

    move-object v6, v0

    move v7, v2

    move-object v2, v3

    move v0, v12

    move-object v12, v11

    move v11, v10

    move v10, v4

    .line 1740
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1741
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v20, 0x41280000    # 10.5f

    if-eqz v18, :cond_11

    move v4, v14

    goto :goto_c

    :cond_11
    move/from16 v4, v20

    :goto_c
    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1742
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1743
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    if-lez v11, :cond_12

    .line 1744
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u0432 \u0438\u0433\u0440\u0435"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_d

    :cond_12
    const-string v4, "\u0442\u0438\u0445\u043e"

    .line 1745
    :goto_d
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v14, 0x41000000    # 8.0f

    move/from16 p3, v10

    if-eqz v18, :cond_13

    move v10, v14

    goto :goto_e

    :cond_13
    const/high16 v10, 0x41100000    # 9.0f

    :goto_e
    invoke-direct {v6, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    invoke-virtual {v5, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1746
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v9, "\u25cf "

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    .line 1747
    iget-object v10, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v10

    invoke-direct {v6, v14}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v23

    sub-float v10, v10, v23

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    add-float/2addr v3, v5

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/high16 v23, 0x41d00000    # 26.0f

    if-eqz v18, :cond_14

    move/from16 v3, v23

    goto :goto_f

    :cond_14
    const/high16 v3, 0x41f80000    # 31.0f

    :goto_f
    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    const/high16 v5, 0x41f00000    # 30.0f

    .line 1748
    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    cmpl-float v5, v10, v5

    if-lez v5, :cond_1a

    .line 1749
    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v24

    add-float v14, v14, v24

    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v25

    add-float v7, v7, v25

    move-object/from16 v25, v2

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v26

    add-float v2, v2, v26

    add-float/2addr v2, v10

    move/from16 v26, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v15}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v27

    add-float v3, v3, v27

    add-float v3, v3, v26

    invoke-virtual {v5, v14, v7, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1750
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v3, -0x26f7f6f9

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1751
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v7, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1752
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1753
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    add-float/2addr v5, v7

    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    const v14, 0x400ccccd    # 2.2f

    invoke-direct {v6, v14}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    add-float/2addr v7, v14

    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v26

    sub-float v14, v14, v26

    move v1, v2

    move v2, v5

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move-object v15, v4

    move v3, v7

    move v4, v14

    move-object/from16 v14, v25

    move v7, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    .line 1754
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    if-eqz v18, :cond_15

    const/high16 v2, 0x41100000    # 9.0f

    goto :goto_10

    :cond_15
    move/from16 v2, v20

    :goto_10
    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1755
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3e0f5c29    # 0.14f

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1756
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v2, -0x1a2c11

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1757
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    sub-float/2addr v10, v2

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v14, v0, v10, v2}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v2, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    if-eqz v18, :cond_16

    goto :goto_11

    :cond_16
    const/high16 v16, 0x41500000    # 13.0f

    :goto_11
    move/from16 v5, v16

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    add-float/2addr v4, v5

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1758
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    if-eqz v18, :cond_17

    const/high16 v2, 0x41000000    # 8.0f

    goto :goto_12

    :cond_17
    const/high16 v2, 0x41100000    # 9.0f

    :goto_12
    invoke-direct {v6, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1759
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v2, 0x3d75c28f    # 0.06f

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1760
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    if-lez v11, :cond_18

    const v5, -0x942395

    goto :goto_13

    :cond_18
    const v5, -0x70758a

    :goto_13
    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 1761
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v2, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    if-eqz v18, :cond_19

    const/high16 v3, 0x40a00000    # 5.0f

    :cond_19
    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    sub-float/2addr v4, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_14

    :cond_1a
    move v7, v0

    .line 1763
    :goto_14
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/high16 v0, 0x41a00000    # 20.0f

    if-eqz v12, :cond_1d

    .line 1766
    invoke-virtual {v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "sc_flag"

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v18, :cond_1b

    move v3, v0

    goto :goto_15

    :cond_1b
    move/from16 v3, v23

    .line 1767
    :goto_15
    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    .line 1768
    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v3

    move/from16 v9, v19

    invoke-direct {v6, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    sub-float/2addr v5, v10

    iget-object v10, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    add-float/2addr v10, v14

    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    invoke-direct {v6, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v15

    sub-float/2addr v14, v15

    iget-object v15, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    invoke-direct {v6, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v16

    add-float v15, v15, v16

    add-float/2addr v15, v3

    invoke-virtual {v4, v5, v10, v14, v15}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v2, :cond_1c

    .line 1770
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    const/high16 v4, -0x34000000    # -3.3554432E7f

    const/4 v9, 0x0

    invoke-virtual {v3, v5, v9, v9, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1771
    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v3, v7, v4}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 1772
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1774
    :cond_1c
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1775
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41080000    # 8.5f

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1776
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1777
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    const/high16 v4, -0x1000000

    const/4 v9, 0x0

    invoke-virtual {v2, v3, v9, v9, v4}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1778
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 1779
    aget-object v2, v12, p3

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    add-float/2addr v4, v7

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1780
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 1781
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_1d
    if-lez v11, :cond_21

    const/4 v2, 0x3

    .line 1785
    invoke-static {v2, v11}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-eqz v18, :cond_1e

    goto :goto_16

    :cond_1e
    move/from16 v0, v23

    .line 1786
    :goto_16
    invoke-direct {v6, v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v0

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v3, v0

    add-int/lit8 v4, v2, -0x1

    int-to-float v5, v4

    mul-float/2addr v5, v3

    add-float/2addr v5, v0

    .line 1788
    iget-object v7, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    const/high16 v19, 0x40000000    # 2.0f

    div-float v9, v5, v19

    sub-float/2addr v7, v9

    iget-object v9, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v0

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v6, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    sub-float/2addr v9, v10

    .line 1789
    iget-object v10, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    const/high16 v12, 0x42100000    # 36.0f

    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v12

    add-float/2addr v10, v12

    cmpg-float v10, v9, v10

    if-gez v10, :cond_1f

    if-nez v18, :cond_1f

    iget-object v9, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    const/high16 v19, 0x40000000    # 2.0f

    div-float v10, v0, v19

    sub-float/2addr v9, v10

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v6, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v12

    add-float/2addr v9, v12

    :cond_1f
    :goto_17
    if-ltz v4, :cond_20

    .line 1791
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    .line 1792
    iget-object v12, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    int-to-float v14, v4

    mul-float/2addr v14, v3

    add-float/2addr v14, v7

    add-float v15, v14, v0

    move/from16 v16, v0

    add-float v0, v9, v16

    invoke-virtual {v12, v14, v9, v15, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1793
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v12, -0x942395

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1794
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-direct {v6, v14}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v14

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float/2addr v15, v13

    const/high16 v18, 0x42c80000    # 100.0f

    mul-float v15, v15, v18

    const/high16 v18, 0x42f00000    # 120.0f

    add-float v15, v15, v18

    float-to-int v15, v15

    shl-int/lit8 v15, v15, 0x18

    const v18, 0x6bdc6b

    or-int v15, v15, v18

    const/4 v12, 0x0

    invoke-virtual {v0, v14, v12, v12, v15}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1795
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v14, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    const/high16 v19, 0x40000000    # 2.0f

    div-float v15, v16, v19

    const v12, 0x3fcccccd    # 1.6f

    invoke-direct {v6, v12}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v17

    add-float v15, v15, v17

    iget-object v12, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v14, v15, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1796
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1797
    iget-object v0, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/4 v12, -0x1

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 1798
    invoke-virtual {v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v12, "portrait"

    move/from16 v14, p3

    invoke-virtual {v10, v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v0, v10}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v10, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v12, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-static {v1, v0, v10, v12}, Lru/stalker/anomaly/SocialViews;->drawCircleBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-int/lit8 v4, v4, -0x1

    move/from16 v0, v16

    goto/16 :goto_17

    :cond_20
    if-le v11, v2, :cond_21

    sub-int v10, v11, v2

    .line 1801
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "+"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1802
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1803
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41180000    # 9.5f

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1804
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v6, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {v6, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    .line 1805
    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    add-float/2addr v7, v5

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v8

    sub-float v8, v7, v8

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    sub-float v10, v9, v10

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v11

    sub-float/2addr v7, v11

    add-float/2addr v7, v2

    invoke-direct {v6, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    sub-float/2addr v9, v2

    add-float/2addr v9, v3

    invoke-virtual {v4, v8, v10, v7, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1806
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v4, -0xf2f0f4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1807
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const/high16 v19, 0x40000000    # 2.0f

    div-float v3, v3, v19

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1808
    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v3, -0x1c2c14

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 1809
    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v6, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    add-float/2addr v2, v3

    iget-object v3, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    const/high16 v19, 0x40000000    # 2.0f

    div-float v4, v4, v19

    sub-float/2addr v3, v4

    iget-object v4, v6, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_21
    return-void
.end method

.method private drawTiny(Landroid/graphics/Canvas;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Ljava/lang/String;I[Ljava/lang/Object;I)V
    .locals 13

    move-object/from16 v0, p3

    move/from16 v1, p4

    .line 1816
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1817
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v3, 0x3da3d70a    # 0.08f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1818
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41080000    # 8.5f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1819
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    sub-float/2addr v2, v4

    const/16 v4, 0x20

    .line 1821
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 1822
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    cmpg-float v5, v5, v2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-lez v5, :cond_1

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    .line 1823
    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v6

    add-int/2addr v4, v7

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v7

    goto :goto_1

    .line 1822
    :cond_1
    :goto_0
    new-array v5, v7, [Ljava/lang/String;

    aput-object v0, v5, v6

    .line 1825
    :goto_1
    array-length v0, v5

    const/4 v4, 0x0

    move v8, v4

    move v7, v6

    :goto_2
    if-ge v7, v0, :cond_2

    aget-object v9, v5, v7

    iget-object v10, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v10, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    cmpl-float v0, v8, v2

    if-lez v0, :cond_3

    .line 1826
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v7, 0x40d00000    # 6.5f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v9

    mul-float/2addr v9, v2

    div-float/2addr v9, v8

    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1827
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, v2

    array-length v2, v5

    int-to-float v2, v2

    mul-float/2addr v2, v0

    if-lez v1, :cond_4

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v7

    goto :goto_3

    :cond_4
    move v7, v4

    :goto_3
    add-float/2addr v2, v7

    .line 1828
    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v2, v8

    sub-float/2addr v7, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->ascent()F

    move-result v2

    const v9, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v9

    sub-float/2addr v7, v2

    .line 1829
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v9, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v9}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1830
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {p0, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    const/high16 v11, -0x1000000

    invoke-virtual {v2, v10, v4, v4, v11}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 1831
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v10, -0x16280d

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 1832
    array-length v2, v5

    :goto_4
    if-ge v6, v2, :cond_5

    aget-object v10, v5, v6

    .line 1833
    invoke-static {v10}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    iget-object v12, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v10, v11, v7, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v7, v0

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_5
    if-lez v1, :cond_6

    .line 1837
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1838
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v2, -0x942395

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 1839
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u25cf "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-direct {p0, v8}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    add-float/2addr v7, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v7, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1841
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 1842
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1843
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    if-eqz p5, :cond_7

    .line 1845
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sc_flag"

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    .line 1846
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v1

    .line 1847
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v5, v1

    sub-float/2addr v3, v5

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x3f400000    # 0.75f

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    const v7, 0x3e99999a    # 0.3f

    mul-float/2addr v7, v1

    add-float/2addr v6, v7

    iget-object v7, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x3e800000    # 0.25f

    mul-float/2addr v1, v8

    add-float/2addr v7, v1

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v0, :cond_7

    .line 1849
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-direct {p0, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    const/high16 v3, -0x34000000    # -3.3554432E7f

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1850
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move/from16 v3, p6

    invoke-static {p1, v0, v1, v3, v2}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 1851
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->clearShadowLayer()V

    :cond_7
    return-void
.end method

.method private drawZoom(Landroid/graphics/Canvas;)V
    .locals 9

    const/high16 v1, 0x41f00000    # 30.0f

    .line 1937
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v1

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v1

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v1

    sub-float/2addr v3, v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    sub-float/2addr v3, v5

    .line 1938
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zin:Landroid/graphics/RectF;

    add-float v6, v2, v1

    add-float/2addr v1, v3

    invoke-virtual {v5, v2, v3, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1939
    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zout:Landroid/graphics/RectF;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v8

    add-float/2addr v1, v8

    add-float/2addr v3, v4

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    invoke-virtual {v5, v2, v1, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v1, 0x0

    move v6, v1

    :goto_0
    const/4 v1, 0x2

    if-ge v6, v1, :cond_2

    if-nez v6, :cond_0

    .line 1941
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zin:Landroid/graphics/RectF;

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zout:Landroid/graphics/RectF;

    :goto_1
    move-object v8, v1

    .line 1942
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v2, -0x19f9f8fa

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 1943
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1944
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1945
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1946
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v3, -0x771776c4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1947
    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1948
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v2, 0x400ccccd    # 2.2f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1949
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v2, -0x1c2c14

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1950
    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-nez v6, :cond_1

    .line 1951
    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    sub-float v2, v0, v2

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-direct {p0, v7}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v4, v0

    iget-object v5, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1952
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method static find(Ljava/lang/String;)Lru/stalker/anomaly/SocialViews$SectionMap$Sec;
    .locals 5

    .line 1401
    sget-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private fitted(Landroid/graphics/Bitmap;FFF)[F
    .locals 4

    .line 1450
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->baseScale(Landroid/graphics/Bitmap;)F

    move-result v0

    mul-float/2addr v0, p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    .line 1451
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpg-float v0, v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    if-gtz v0, :cond_0

    iget-object p3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p3

    div-float/2addr v1, v2

    sub-float/2addr p3, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v1

    invoke-static {v3, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 1452
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_1

    iget-object p4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->centerY()F

    move-result p4

    div-float/2addr p1, v2

    sub-float/2addr p4, p1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, p1

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p4

    :goto_1
    const/4 p1, 0x3

    .line 1453
    new-array p1, p1, [F

    const/4 v0, 0x0

    aput p2, p1, v0

    const/4 p2, 0x1

    aput p3, p1, p2

    const/4 p2, 0x2

    aput p4, p1, p2

    return-object p1
.end method

.method static key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1388
    const-string v0, "anomaly"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "a/"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "ns"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "n/"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "ts"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "t/"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-object p1
.end method

.method static nameOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1399
    sget-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->NAMES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method private px(F)F
    .locals 1

    .line 1441
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method

.method private screen(Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 6

    .line 1525
    invoke-direct {p0, p2}, Lru/stalker/anomaly/SocialViews$SectionMap;->baseScale(Landroid/graphics/Bitmap;)F

    move-result v0

    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    mul-float/2addr v0, v1

    .line 1526
    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget-object v2, p1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    iget v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    iget-object v3, p1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget-object v4, p1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v4, v5

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    iget-object p1, p1, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p1, p2

    mul-float/2addr p1, v0

    add-float/2addr v4, p1

    invoke-virtual {p3, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method static sectionOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1393
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 1394
    const-string v0, "anomaly"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_AN:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_1
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1395
    :cond_2
    const-string v0, "ns"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_NS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_3
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1396
    :cond_4
    const-string v0, "ts"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT_TS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :cond_5
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1397
    :cond_6
    sget-object p0, Lru/stalker/anomaly/SocialViews$SectionMap;->PARENT:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_7
    return-object p1
.end method

.method private target(Landroid/graphics/Bitmap;Ljava/lang/String;)[F
    .locals 6

    .line 1477
    invoke-static {p2}, Lru/stalker/anomaly/SocialViews$SectionMap;->find(Ljava/lang/String;)Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    move-result-object p2

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_1

    .line 1478
    iget-object v1, p2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1479
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->baseScale(Landroid/graphics/Bitmap;)F

    move-result v1

    .line 1480
    iget-object v2, p2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3e0f5c29    # 0.14f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    mul-float/2addr v2, v1

    iget-object v4, p2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    mul-float/2addr v3, v1

    .line 1481
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v5, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v5

    div-float/2addr v4, v2

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, v5

    div-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v1, v0

    .line 1483
    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object p2, p2, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->r:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr p2, v4

    mul-float/2addr p2, v1

    sub-float/2addr v3, p2

    invoke-direct {p0, p1, v0, v2, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->fitted(Landroid/graphics/Bitmap;FFF)[F

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p2, 0x0

    .line 1478
    invoke-direct {p0, p1, v0, p2, p2}, Lru/stalker/anomaly/SocialViews$SectionMap;->fitted(Landroid/graphics/Bitmap;FFF)[F

    move-result-object p1

    return-object p1
.end method

.method private zoomAt(FFF)V
    .locals 3

    .line 1463
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->map()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1464
    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1465
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1466
    :cond_1
    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    mul-float/2addr v1, p1

    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1467
    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    div-float v1, p1, v1

    .line 1468
    iget v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    sub-float v2, p2, v2

    mul-float/2addr v2, v1

    sub-float/2addr p2, v2

    iput p2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    .line 1469
    iget p2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    sub-float p2, p3, p2

    mul-float/2addr p2, v1

    sub-float/2addr p3, p2

    iput p3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    .line 1470
    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    .line 1471
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->clamp(Landroid/graphics/Bitmap;)V

    .line 1472
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->invalidate()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$show$0$ru-stalker-anomaly-SocialViews$SectionMap(F[FFFLandroid/animation/ValueAnimator;)V
    .locals 1

    .line 1510
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Float;

    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p5

    const/4 v0, 0x0

    .line 1511
    aget v0, p2, v0

    sub-float/2addr v0, p1

    mul-float/2addr v0, p5

    add-float/2addr p1, v0

    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    const/4 p1, 0x1

    .line 1512
    aget p1, p2, p1

    sub-float/2addr p1, p3

    mul-float/2addr p1, p5

    add-float/2addr p3, p1

    iput p3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    const/4 p1, 0x2

    .line 1513
    aget p1, p2, p1

    sub-float/2addr p1, p4

    mul-float/2addr p1, p5

    add-float/2addr p4, p1

    iput p4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    .line 1514
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->invalidate()V

    return-void
.end method

.method map()Landroid/graphics/Bitmap;
    .locals 4

    .line 1443
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sc_zmap_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1578
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1579
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 1580
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 1581
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getWidth()I

    move-result v2

    int-to-float v7, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getHeight()I

    move-result v2

    int-to-float v8, v2

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v2

    .line 1582
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    sub-float v4, v7, v2

    sub-float v5, v8, v2

    invoke-virtual {v3, v2, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1583
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->map()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1584
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1585
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 1586
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v6

    sget-object v10, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v4, v5, v6, v10}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1587
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->clip:Landroid/graphics/Path;

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1588
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v4, -0xf1eef3

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1589
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    if-eqz v2, :cond_b

    .line 1591
    iget v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1592
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->target(Landroid/graphics/Bitmap;Ljava/lang/String;)[F

    move-result-object v3

    .line 1593
    aget v4, v3, v12

    iput v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    const/4 v4, 0x1

    .line 1594
    aget v4, v3, v4

    iput v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    const/4 v4, 0x2

    .line 1595
    aget v3, v3, v4

    iput v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    .line 1597
    :cond_0
    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->baseScale(Landroid/graphics/Bitmap;)F

    move-result v3

    iget v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    mul-float/2addr v3, v4

    .line 1599
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v15, "sc_zmap_"

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_bg"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1600
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    if-eqz v4, :cond_2

    .line 1601
    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->width()F

    move-result v15

    sub-float/2addr v15, v14

    cmpg-float v15, v5, v15

    if-ltz v15, :cond_1

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->height()F

    move-result v15

    sub-float/2addr v15, v14

    cmpg-float v15, v6, v15

    if-gez v15, :cond_2

    .line 1602
    :cond_1
    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->width()F

    move-result v15

    const/high16 v16, 0x40000000    # 2.0f

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float/2addr v15, v10

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v10

    move/from16 v17, v12

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v10, v12

    invoke-static {v15, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 1603
    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    invoke-virtual {v12, v10, v10}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 1604
    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    iget-object v15, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v10

    div-float v9, v9, v16

    sub-float/2addr v15, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    move/from16 v18, v14

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v10

    div-float v14, v14, v16

    sub-float/2addr v9, v14

    invoke-virtual {v12, v15, v9}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1605
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1606
    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1607
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v9, -0x47f8f7fa

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 1608
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1609
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    add-float v12, v9, v5

    add-float v14, v10, v6

    invoke-virtual {v4, v9, v10, v12, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1610
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v9

    const/high16 v10, -0x1000000

    invoke-virtual {v4, v9, v13, v13, v10}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1611
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1612
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1613
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->clearShadowLayer()V

    goto :goto_0

    :cond_2
    move/from16 v17, v12

    move/from16 v18, v14

    const/high16 v16, 0x40000000    # 2.0f

    .line 1615
    :goto_0
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 1616
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    iget v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    invoke-virtual {v3, v4, v9}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1617
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1618
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1620
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v4, -0x61faf8f6

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1621
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1622
    sget-object v3, Lru/stalker/anomaly/SocialViews$SectionMap;->SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    array-length v4, v3

    move/from16 v9, v17

    :goto_1
    if-ge v9, v4, :cond_5

    aget-object v10, v3, v9

    .line 1623
    iget-object v12, v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    iget-boolean v12, v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    if-eqz v12, :cond_3

    goto :goto_2

    .line 1624
    :cond_3
    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-direct {v0, v10, v2, v12}, Lru/stalker/anomaly/SocialViews$SectionMap;->screen(Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 1625
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1626
    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v1, v10}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 1627
    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1628
    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->m:Landroid/graphics/Matrix;

    iget-object v12, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 1629
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    :cond_4
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 1631
    :cond_5
    sget-object v3, Lru/stalker/anomaly/SocialViews$SectionMap;->SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    array-length v4, v3

    move/from16 v9, v17

    :goto_3
    if-ge v9, v4, :cond_7

    aget-object v10, v3, v9

    iget-object v12, v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    iget-object v12, v10, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    iget-object v14, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    invoke-direct {v0, v1, v10, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->drawSection(Landroid/graphics/Canvas;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;)V

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 1632
    :cond_7
    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->find(Ljava/lang/String;)Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 1633
    iget-object v4, v3, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-direct {v0, v1, v3, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->drawSection(Landroid/graphics/Canvas;Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;)V

    .line 1634
    :cond_8
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    sub-float v2, v2, v18

    cmpg-float v2, v5, v2

    if-ltz v2, :cond_9

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    sub-float v2, v2, v18

    cmpg-float v2, v6, v2

    if-gez v2, :cond_a

    .line 1635
    :cond_9
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    add-float/2addr v5, v3

    add-float/2addr v6, v4

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1636
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1637
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    move/from16 v3, v18

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1638
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v3, 0x66e8893c

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1639
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1640
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1642
    :cond_a
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->drawCompass(Landroid/graphics/Canvas;)V

    goto :goto_4

    :cond_b
    move/from16 v17, v12

    const/high16 v16, 0x40000000    # 2.0f

    .line 1645
    :goto_4
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x1a000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1646
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    move v3, v2

    :goto_5
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v3, v2

    if-gez v2, :cond_c

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    add-float/2addr v5, v3

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    goto :goto_5

    .line 1647
    :cond_c
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->drawGameSwitch(Landroid/graphics/Canvas;)V

    .line 1648
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->drawZoom(Landroid/graphics/Canvas;)V

    .line 1649
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    if-nez v2, :cond_d

    iget v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    const v3, 0x3f866666    # 1.05f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_d

    .line 1650
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1651
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 1652
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v3, 0x3da3d70a    # 0.08f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1654
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const-string v3, "\u041a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u043b\u043e\u043a\u0430\u0446\u0438\u0438"

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v2, v4

    .line 1655
    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v9

    add-float/2addr v5, v9

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    const/high16 v10, 0x41e00000    # 28.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    sub-float/2addr v9, v10

    iget-object v10, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v12

    add-float/2addr v10, v12

    add-float/2addr v10, v2

    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v12

    sub-float/2addr v2, v12

    invoke-virtual {v4, v5, v9, v10, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1656
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    const v4, -0x2ff9f8fa

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1657
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    iget-object v9, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1658
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    const v4, -0x3d4539

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 1659
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v6}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float v5, v5, v16

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1660
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v13}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 1662
    :cond_d
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1663
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v13, v13, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1664
    iget-object v2, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 1665
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lru/stalker/anomaly/SocialArt;->WINDOW:[I

    aget v3, v3, v17

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Lru/stalker/anomaly/SocialArt;->WINDOW:[I

    iget-object v4, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->r:Landroid/graphics/RectF;

    const v5, 0x3e4ccccd    # 0.2f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SocialViews$SectionMap;->p:Landroid/graphics/Paint;

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SocialArt;->nine(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;[ILandroid/graphics/RectF;FLandroid/graphics/Paint;)V

    .line 1666
    invoke-virtual {v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->isShown()Z

    move-result v1

    if-eqz v1, :cond_e

    const-wide/16 v1, 0x32

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->postInvalidateDelayed(J)V

    :cond_e
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1520
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 1521
    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 1530
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaler:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1531
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaler:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaling:Z

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    return v1

    .line 1532
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->map()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1533
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    if-eq v2, v1, :cond_3

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    goto/16 :goto_4

    .line 1545
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->downX:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->downY:F

    sub-float/2addr p1, v3

    .line 1546
    iget-boolean v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->dragging:Z

    if-nez v3, :cond_2

    float-to-double v3, v2

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v5

    float-to-double v5, v5

    cmpl-double v3, v3, v5

    if-lez v3, :cond_2

    iput-boolean v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->dragging:Z

    .line 1547
    :cond_2
    iget-boolean v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->dragging:Z

    if-eqz v3, :cond_12

    if-eqz v0, :cond_12

    iget-boolean v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaling:Z

    if-nez v3, :cond_12

    .line 1548
    iget v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->startOx:F

    add-float/2addr v3, v2

    iput v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    .line 1549
    iget v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->startOy:F

    add-float/2addr v2, p1

    iput v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    .line 1550
    invoke-direct {p0, v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->clamp(Landroid/graphics/Bitmap;)V

    .line 1551
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->invalidate()V

    goto/16 :goto_4

    .line 1556
    :cond_3
    iget-boolean v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->dragging:Z

    if-nez v2, :cond_12

    iget-boolean v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaling:Z

    if-nez v2, :cond_12

    iget-object v2, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->listener:Lru/stalker/anomaly/SocialViews$SectionMap$Listener;

    if-eqz v2, :cond_12

    if-nez v0, :cond_4

    goto/16 :goto_4

    .line 1557
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    move v4, v3

    .line 1558
    :goto_0
    sget-object v5, Lru/stalker/anomaly/SocialViews$SectionMap;->GAMES:[Ljava/lang/String;

    array-length v6, v5

    if-ge v4, v6, :cond_6

    iget-object v6, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->seg:[Landroid/graphics/RectF;

    aget-object v6, v6, v4

    invoke-virtual {v6, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->listener:Lru/stalker/anomaly/SocialViews$SectionMap$Listener;

    aget-object v0, v5, v4

    invoke-interface {p1, v0}, Lru/stalker/anomaly/SocialViews$SectionMap$Listener;->onGame(Ljava/lang/String;)V

    return v1

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1559
    :cond_6
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zin:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {p0, v2, p1, v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->zoomAt(FFF)V

    return v1

    .line 1560
    :cond_7
    iget-object v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zout:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_8

    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const v2, 0x3f2aaaab

    invoke-direct {p0, v2, p1, v0}, Lru/stalker/anomaly/SocialViews$SectionMap;->zoomAt(FFF)V

    return v1

    .line 1562
    :cond_8
    sget-object v4, Lru/stalker/anomaly/SocialViews$SectionMap;->SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_1
    if-ge v3, v5, :cond_d

    aget-object v7, v4, v3

    .line 1563
    iget-object v8, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    iget-object v9, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    goto :goto_3

    .line 1564
    :cond_9
    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-direct {p0, v7, v0, v8}, Lru/stalker/anomaly/SocialViews$SectionMap;->screen(Lru/stalker/anomaly/SocialViews$SectionMap$Sec;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 1565
    iget-boolean v8, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    if-eqz v8, :cond_a

    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    sub-float v8, v2, v8

    float-to-double v8, v8

    iget-object v10, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    sub-float v10, p1, v10

    float-to-double v10, v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    const/high16 v10, 0x41b00000    # 22.0f

    invoke-direct {p0, v10}, Lru/stalker/anomaly/SocialViews$SectionMap;->px(F)F

    move-result v10

    float-to-double v10, v10

    cmpg-double v8, v8, v10

    if-gez v8, :cond_c

    goto :goto_2

    :cond_a
    iget-object v8, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->sr:Landroid/graphics/RectF;

    invoke-virtual {v8, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 1566
    :goto_2
    iget-boolean v8, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->point:Z

    if-nez v8, :cond_b

    if-nez v6, :cond_c

    :cond_b
    iget-object v6, v7, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    :cond_c
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_d
    if-nez v6, :cond_e

    .line 1569
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    if-eqz p1, :cond_f

    :cond_e
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->listener:Lru/stalker/anomaly/SocialViews$SectionMap$Listener;

    invoke-interface {p1, v6}, Lru/stalker/anomaly/SocialViews$SectionMap$Listener;->onSelect(Ljava/lang/String;)V

    :cond_f
    return v1

    .line 1535
    :cond_10
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1536
    :cond_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->downX:F

    .line 1537
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->downY:F

    .line 1538
    iget p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->startOx:F

    .line 1539
    iget p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->startOy:F

    .line 1540
    iput-boolean v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->dragging:Z

    .line 1541
    iput-boolean v3, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->scaling:Z

    .line 1542
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_12
    :goto_4
    return v1
.end method

.method setGame(Ljava/lang/String;)V
    .locals 1

    .line 1488
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1489
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1490
    :cond_1
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->game:Ljava/lang/String;

    const/4 p1, 0x0

    .line 1491
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1492
    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 1493
    iput p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    .line 1494
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->invalidate()V

    return-void
.end method

.method show(Ljava/lang/String;)V
    .locals 8

    .line 1499
    iget-object v0, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    if-nez p1, :cond_0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 1500
    :cond_1
    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->selected:Ljava/lang/String;

    .line 1501
    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->map()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1502
    iget v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->in:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    goto :goto_1

    .line 1503
    :cond_2
    invoke-direct {p0, v0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->target(Landroid/graphics/Bitmap;Ljava/lang/String;)[F

    move-result-object v5

    .line 1504
    iget v4, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->zoom:F

    iget v6, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    iget v7, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->oy:F

    .line 1505
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_3
    const/4 p1, 0x2

    .line 1506
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0x1a4

    .line 1507
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1508
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1509
    iget-object p1, p0, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    new-instance v2, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/SocialViews$SectionMap$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialViews$SectionMap;F[FFF)V

    invoke-virtual {p1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1516
    iget-object p1, v3, Lru/stalker/anomaly/SocialViews$SectionMap;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :cond_4
    :goto_1
    move-object v3, p0

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 1502
    iput p1, v3, Lru/stalker/anomaly/SocialViews$SectionMap;->ox:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SocialViews$SectionMap;->invalidate()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
