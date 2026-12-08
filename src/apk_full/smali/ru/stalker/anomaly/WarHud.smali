.class final Lru/stalker/anomaly/WarHud;
.super Landroid/view/View;
.source "WarHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/WarHud$Engine;,
        Lru/stalker/anomaly/WarHud$Row;,
        Lru/stalker/anomaly/WarHud$Banner;,
        Lru/stalker/anomaly/WarHud$Feed;
    }
.end annotation


# static fields
.field static final AMBER:I = -0xb6ec0

.field static final ASH:I = -0x716b65

.field static final BONE:I = -0x121724

.field static final EMBER:I = -0x95d4

.field static final FOE:I = -0xaeb9

.field static final FRIEND:I = -0xb02974

.field static final GLASS:I = -0x26f5f1ed

.field static final GLASS2:I = -0xfede7e0

.field static final HEART:I = -0xc0192e

.field static final IC_BOLT:I = 0x8

.field static final IC_CROWN:I = 0x7

.field static final IC_FIST:I = 0x5

.field static final IC_HEART:I = 0x2

.field static final IC_PDA:I = 0x3

.field static final IC_RING:I = 0x1

.field static final IC_SCYTHE:I = 0x6

.field static final IC_SKULL:I = 0x4

.field static final KIT_ABOUT:[Ljava/lang/String;

.field static final KIT_NAME:[Ljava/lang/String;

.field static final LINE:I = 0x40ffffff


# instance fields
.field private final accent:I

.field private alive:Z

.field private final aliveN:[I

.field private final art:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final banners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/WarHud$Banner;",
            ">;"
        }
    .end annotation
.end field

.field private final bar:Landroid/graphics/RectF;

.field private final base:[[F

.field private final busy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final clanColor:[I

.field private final clanName:[Ljava/lang/String;

.field private final colorIdx:[I

.field private deadAt:J

.field private final dp:F

.field private edge:F

.field private elapsed:I

.field private final emblem:[I

.field private endAt:J

.field private final endClose:Landroid/graphics/RectF;

.field private endHidden:Z

.field private ended:Z

.field private final engine:Lru/stalker/anomaly/WarHud$Engine;

.field private final feed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/WarHud$Feed;",
            ">;"
        }
    .end annotation
.end field

.field private final feedArea:Landroid/graphics/RectF;

.field private hDist:F

.field private hMine:Z

.field private hName:Ljava/lang/String;

.field private hNext:I

.field private hReturn:I

.field private hState:I

.field private hTeam:I

.field private hVis:Z

.field private have:Z

.field private final haveBase:[Z

.field private haveRing:Z

.field private hx:F

.field private hy:F

.field private inProgress:Z

.field private killedBy:Ljava/lang/String;

.field private killedByRing:Z

.field private killedByTeam:I

.field private killedHs:Z

.field private killedWith:Ljava/lang/String;

.field private kit:I

.field private final kitRect:[Landroid/graphics/RectF;

.field private kitShown:Z

.field private final mode:Ljava/lang/String;

.field private myName:Ljava/lang/String;

.field private myTeam:I

.field private myTeamRow:I

.field private nRad:I

.field private nTags:I

.field private outLeftMs:I

.field private outside:Z

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final path2:Landroid/graphics/Path;

.field private phase:I

.field private phaseLeft:I

.field private final prefs:Landroid/content/SharedPreferences;

.field private final radKind:[Ljava/lang/String;

.field private final radX:[F

.field private final radY:[F

.field private final radar:Landroid/graphics/RectF;

.field private rcNext:F

.field private rcR:F

.field private rcX:F

.field private rcY:F

.field private final rf:Landroid/graphics/RectF;

.field private ringNext:F

.field private final ringOut:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private ringR:F

.field private round:I

.field private roundBannerAt:J

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/WarHud$Row;",
            ">;"
        }
    .end annotation
.end field

.field private final rowsNext:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/WarHud$Row;",
            ">;"
        }
    .end annotation
.end field

.field private running:Z

.field private final score:[I

.field private showBoard:Z

.field private final sp:Landroid/graphics/Paint;

.field private stage:I

.field private stageLeft:I

.field private sudden:Z

.field private final tagD:[F

.field private final tagLeft:[I

.field private final tagTeam:[I

.field private final tagVis:[Z

.field private final tagX:[F

.field private final tagY:[F

.field private target:I

.field private final tick:Ljava/lang/Runnable;

.field private final tmp:Landroid/graphics/RectF;

.field private final totalN:[I

.field private final tp:Landroid/graphics/Paint;

.field private final wall:[F

.field private wallN:I

.field private final wallVis:[Z

.field private wasAlive:Z

.field private wasPhase:I

.field private winner:I


# direct methods
.method static bridge synthetic -$$Nest$fgetengine(Lru/stalker/anomaly/WarHud;)Lru/stalker/anomaly/WarHud$Engine;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/WarHud;->engine:Lru/stalker/anomaly/WarHud$Engine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethave(Lru/stalker/anomaly/WarHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/WarHud;->have:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/anomaly/WarHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/WarHud;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mparse(Lru/stalker/anomaly/WarHud;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/WarHud;->parse(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 60
    const-string v0, "\u0422\u044f\u0436\u0451\u043b\u044b\u0439"

    const-string v1, "\u0420\u0430\u0437\u0432\u0435\u0434\u0447\u0438\u043a"

    const-string v2, "\u0428\u0442\u0443\u0440\u043c"

    const-string v3, "\u0421\u043d\u0430\u0439\u043f\u0435\u0440"

    const-string v4, "\u0411\u043b\u0438\u0436\u043d\u0438\u0439 \u0431\u043e\u0439"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/WarHud;->KIT_NAME:[Ljava/lang/String;

    .line 61
    const-string v0, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442, \u0442\u044f\u0436\u0451\u043b\u0430\u044f \u0431\u0440\u043e\u043d\u044f"

    const-string v1, "\u041f\u0438\u0441\u0442\u043e\u043b\u0435\u0442-\u043f\u0443\u043b\u0435\u043c\u0451\u0442, \u0442\u0440\u0438 \u0430\u043f\u0442\u0435\u0447\u043a\u0438, \u0434\u0432\u0435 \u0433\u0440\u0430\u043d\u0430\u0442\u044b"

    const-string v2, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442, \u0441\u0440\u0435\u0434\u043d\u044f\u044f \u0431\u0440\u043e\u043d\u044f, \u0434\u0432\u0435 \u0430\u043f\u0442\u0435\u0447\u043a\u0438"

    const-string v3, "\u0421\u043d\u0430\u0439\u043f\u0435\u0440\u0441\u043a\u0430\u044f \u0432\u0438\u043d\u0442\u043e\u0432\u043a\u0430, \u043f\u0438\u0441\u0442\u043e\u043b\u0435\u0442, \u043b\u0451\u0433\u043a\u0430\u044f \u0431\u0440\u043e\u043d\u044f"

    const-string v4, "\u0414\u0440\u043e\u0431\u043e\u0432\u0438\u043a, \u043f\u0438\u0441\u0442\u043e\u043b\u0435\u0442, \u0434\u0432\u0435 \u0433\u0440\u0430\u043d\u0430\u0442\u044b"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/WarHud;->KIT_ABOUT:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/anomaly/WarHud$Engine;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 146
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    .line 69
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v0, Lru/stalker/anomaly/WarHud;->sp:Landroid/graphics/Paint;

    .line 70
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    .line 71
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    iput-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    .line 72
    new-array v5, v3, [Ljava/lang/String;

    iput-object v5, v0, Lru/stalker/anomaly/WarHud;->clanName:[Ljava/lang/String;

    .line 73
    new-array v6, v3, [I

    iput-object v6, v0, Lru/stalker/anomaly/WarHud;->clanColor:[I

    const/4 v7, -0x1

    filled-new-array {v7, v7, v7}, [I

    move-result-object v8

    iput-object v8, v0, Lru/stalker/anomaly/WarHud;->emblem:[I

    filled-new-array {v7, v7, v7}, [I

    move-result-object v9

    iput-object v9, v0, Lru/stalker/anomaly/WarHud;->colorIdx:[I

    .line 78
    iput-boolean v4, v0, Lru/stalker/anomaly/WarHud;->alive:Z

    iput-boolean v4, v0, Lru/stalker/anomaly/WarHud;->wasAlive:Z

    .line 79
    iput v7, v0, Lru/stalker/anomaly/WarHud;->wasPhase:I

    .line 80
    new-array v10, v3, [I

    iput-object v10, v0, Lru/stalker/anomaly/WarHud;->score:[I

    .line 81
    const-string v10, ""

    iput-object v10, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    .line 84
    new-array v11, v3, [I

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    new-array v11, v3, [I

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->totalN:[I

    const/16 v11, 0xc0

    .line 87
    new-array v11, v11, [F

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->wall:[F

    const/16 v11, 0x30

    .line 88
    new-array v11, v11, [Z

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->wallVis:[Z

    .line 92
    iput-object v10, v0, Lru/stalker/anomaly/WarHud;->hName:Ljava/lang/String;

    const/4 v10, 0x2

    .line 96
    new-array v11, v10, [I

    const/4 v12, 0x4

    aput v12, v11, v4

    const/4 v13, 0x0

    aput v3, v11, v13

    sget-object v14, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v14, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [[F

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->base:[[F

    .line 97
    new-array v3, v3, [Z

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->haveBase:[Z

    const/16 v3, 0x10

    .line 100
    new-array v11, v3, [I

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->tagTeam:[I

    new-array v11, v3, [I

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->tagLeft:[I

    .line 101
    new-array v11, v3, [F

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->tagX:[F

    new-array v11, v3, [F

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->tagY:[F

    new-array v11, v3, [F

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->tagD:[F

    .line 102
    new-array v3, v3, [Z

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->tagVis:[Z

    const/16 v3, 0x40

    .line 105
    new-array v11, v3, [Ljava/lang/String;

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->radKind:[Ljava/lang/String;

    .line 106
    new-array v11, v3, [F

    iput-object v11, v0, Lru/stalker/anomaly/WarHud;->radX:[F

    new-array v3, v3, [F

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->radY:[F

    .line 113
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->rowsNext:Ljava/util/List;

    .line 130
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    .line 131
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    .line 132
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->ringOut:Ljava/util/Map;

    .line 140
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    .line 141
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->endClose:Landroid/graphics/RectF;

    .line 142
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    new-instance v11, Landroid/graphics/RectF;

    invoke-direct {v11}, Landroid/graphics/RectF;-><init>()V

    new-instance v14, Landroid/graphics/RectF;

    invoke-direct {v14}, Landroid/graphics/RectF;-><init>()V

    new-instance v15, Landroid/graphics/RectF;

    invoke-direct {v15}, Landroid/graphics/RectF;-><init>()V

    move/from16 v16, v4

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    filled-new-array {v3, v11, v14, v15, v4}, [Landroid/graphics/RectF;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->kitRect:[Landroid/graphics/RectF;

    .line 166
    new-instance v3, Lru/stalker/anomaly/WarHud$1;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/WarHud$1;-><init>(Lru/stalker/anomaly/WarHud;)V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->tick:Ljava/lang/Runnable;

    .line 359
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->art:Ljava/util/Map;

    move-object/from16 v3, p9

    .line 147
    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->engine:Lru/stalker/anomaly/WarHud$Engine;

    .line 148
    iput-object v1, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    .line 149
    const-string v3, "koltso"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v1, -0x95d4

    goto :goto_0

    :cond_0
    const-string v3, "serdce"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, -0xc0192e

    goto :goto_0

    :cond_1
    const v1, -0xb6ec0

    :goto_0
    iput v1, v0, Lru/stalker/anomaly/WarHud;->accent:I

    .line 150
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    if-eqz p3, :cond_2

    .line 151
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    move-object/from16 v1, p3

    goto :goto_1

    :cond_2
    const-string v1, "\u0421\u0438\u043d\u0438\u0435"

    :goto_1
    aput-object v1, v5, v16

    if-eqz p4, :cond_3

    .line 152
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    move-object/from16 v1, p4

    goto :goto_2

    :cond_3
    const-string v1, "\u041a\u0440\u0430\u0441\u043d\u044b\u0435"

    :goto_2
    aput-object v1, v5, v10

    if-ltz p6, :cond_4

    .line 153
    invoke-static/range {p6 .. p6}, Lru/stalker/anomaly/SocialArt;->clanColor(I)I

    move-result v1

    goto :goto_3

    :cond_4
    move v1, v7

    :goto_3
    aput v1, v6, v16

    if-ltz p8, :cond_5

    .line 154
    invoke-static/range {p8 .. p8}, Lru/stalker/anomaly/SocialArt;->clanColor(I)I

    move-result v1

    goto :goto_4

    :cond_5
    move v1, v7

    :goto_4
    aput v1, v6, v10

    if-ltz p6, :cond_6

    move/from16 v1, p5

    goto :goto_5

    :cond_6
    move v1, v7

    .line 155
    :goto_5
    aput v1, v8, v16

    if-ltz p8, :cond_7

    move/from16 v7, p7

    .line 156
    :cond_7
    aput v7, v8, v10

    .line 157
    aput p6, v9, v16

    .line 158
    aput p8, v9, v10

    .line 159
    sget-object v1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 160
    const-string v1, "war_hud"

    move-object/from16 v2, p1

    invoke-virtual {v2, v1, v13}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/WarHud;->prefs:Landroid/content/SharedPreferences;

    .line 161
    const-string v2, "kit"

    invoke-interface {v1, v2, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v12, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/WarHud;->kit:I

    .line 162
    invoke-virtual {v0, v13}, Lru/stalker/anomaly/WarHud;->setWillNotDraw(Z)V

    .line 163
    invoke-virtual {v0, v13}, Lru/stalker/anomaly/WarHud;->setFocusable(Z)V

    return-void
.end method

.method private static alpha(IF)I
    .locals 2

    ushr-int/lit8 v0, p0, 0x18

    const/16 v1, 0xff

    and-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    .line 579
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method private art(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    const-string v0, "wb_"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    .line 364
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->art:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->art:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 366
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/WarHud;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 367
    :catchall_0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->art:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method private banner(Ljava/lang/String;Ljava/lang/String;IIZJ)V
    .locals 9

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-wide v6, p6

    .line 357
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void
.end method

.method private banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V
    .locals 2

    .line 372
    new-instance v0, Lru/stalker/anomaly/WarHud$Banner;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud$Banner;-><init>(Lru/stalker/anomaly/WarHud-IA;)V

    .line 373
    iput-object p8, v0, Lru/stalker/anomaly/WarHud$Banner;->badge:Ljava/lang/String;

    .line 374
    iput-object p1, v0, Lru/stalker/anomaly/WarHud$Banner;->big:Ljava/lang/String;

    .line 375
    iput-object p2, v0, Lru/stalker/anomaly/WarHud$Banner;->small:Ljava/lang/String;

    .line 376
    iput p3, v0, Lru/stalker/anomaly/WarHud$Banner;->color:I

    .line 377
    iput p4, v0, Lru/stalker/anomaly/WarHud$Banner;->icon:I

    .line 378
    iput-boolean p5, v0, Lru/stalker/anomaly/WarHud$Banner;->major:Z

    .line 379
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lru/stalker/anomaly/WarHud$Banner;->at:J

    .line 380
    iput-wide p6, v0, Lru/stalker/anomaly/WarHud$Banner;->dur:J

    if-eqz p5, :cond_0

    .line 382
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 383
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x3

    if-lt p1, p2, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 384
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private centerLine()Ljava/lang/String;
    .locals 3

    .line 747
    iget v0, p0, Lru/stalker/anomaly/WarHud;->phase:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const-string v0, "\u0418\u0422\u041e\u0413"

    return-object v0

    .line 748
    :cond_0
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lru/stalker/anomaly/WarHud;->round:I

    if-lez v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0420"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const-string v0, "\u2014"

    return-object v0

    .line 749
    :cond_2
    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->sudden:Z

    if-eqz v0, :cond_3

    const-string v0, "\u0417\u041e\u041b\u041e\u0422\u041e"

    return-object v0

    .line 750
    :cond_3
    const-string v0, "serdce"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x4b0

    goto :goto_0

    :cond_4
    const/16 v0, 0x384

    .line 751
    :goto_0
    iget v1, p0, Lru/stalker/anomaly/WarHud;->elapsed:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Lru/stalker/anomaly/WarHud;->mmss(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private colA()Ljava/lang/String;
    .locals 2

    .line 1448
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0412\u044b\u0436\u0438\u043b"

    return-object v0

    :cond_0
    const-string v0, "serdce"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u0414\u043e\u043d\u0451\u0441"

    return-object v0

    :cond_1
    const-string v0, "\u0422\u0440\u043e\u0444\u0435\u0438"

    return-object v0
.end method

.method private colB()Ljava/lang/String;
    .locals 2

    .line 1450
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u041a\u0430\u043c\u0435\u043d\u044c"

    return-object v0

    :cond_0
    const-string v0, "serdce"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u041f\u043e\u0434\u043e\u0431\u0440\u0430\u043b"

    return-object v0

    :cond_1
    const-string v0, "\u0421\u043f\u0430\u0441"

    return-object v0
.end method

.method private coverOf(Landroid/graphics/RectF;FF)F
    .locals 5

    const/high16 v0, 0x40000000    # 2.0f

    div-float v1, p2, v0

    div-float v0, p3, v0

    .line 591
    iget v2, p1, Landroid/graphics/RectF;->left:F

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr p2, v3

    add-float v4, v1, p2

    cmpg-float v2, v2, v4

    if-gez v2, :cond_0

    iget v2, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, p2

    cmpl-float p2, v2, v1

    if-lez p2, :cond_0

    iget p2, p1, Landroid/graphics/RectF;->top:F

    mul-float/2addr p3, v3

    add-float v1, v0, p3

    cmpg-float p2, p2, v1

    if-gez p2, :cond_0

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, p3

    cmpl-float p2, p2, v0

    if-lez p2, :cond_0

    const p1, 0x7f7fffff    # Float.MAX_VALUE

    return p1

    .line 593
    :cond_0
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    .line 594
    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v0, 0x0

    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    invoke-virtual {p2, p1, v1}, Landroid/graphics/RectF;->setIntersect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    goto :goto_0

    .line 595
    :cond_2
    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/RectF;->setIntersect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    mul-float/2addr p1, p2

    const/high16 p2, 0x40800000    # 4.0f

    mul-float/2addr p1, p2

    add-float/2addr v0, p1

    :cond_3
    return v0
.end method

.method private drawAliveRow(Landroid/graphics/Canvas;F)V
    .locals 20

    move-object/from16 v0, p0

    .line 808
    iget v1, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    const/4 v9, 0x1

    const/4 v10, 0x2

    if-ne v1, v10, :cond_0

    move v11, v10

    goto :goto_0

    :cond_0
    move v11, v9

    :goto_0
    rsub-int/lit8 v12, v11, 0x3

    .line 809
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x40e00000    # 7.0f

    mul-float v4, v1, v2

    const/high16 v2, 0x40200000    # 2.5f

    mul-float v14, v1, v2

    const/4 v15, 0x0

    move v7, v15

    :goto_1
    if-ge v7, v10, :cond_7

    if-nez v7, :cond_1

    move v8, v11

    goto :goto_2

    :cond_1
    move v8, v12

    .line 811
    :goto_2
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->totalN:[I

    aget v1, v1, v8

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    aget v2, v2, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x10

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 812
    invoke-direct {v0, v8}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v16

    move v2, v15

    :goto_3
    if-ge v2, v1, :cond_5

    const/high16 v3, 0x42080000    # 34.0f

    .line 814
    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v3

    if-nez v7, :cond_2

    sub-float v3, v13, v5

    int-to-float v5, v2

    add-float v6, v4, v14

    mul-float/2addr v5, v6

    sub-float/2addr v3, v5

    sub-float/2addr v3, v4

    goto :goto_4

    :cond_2
    add-float/2addr v5, v13

    int-to-float v3, v2

    add-float v6, v4, v14

    mul-float/2addr v3, v6

    add-float/2addr v3, v5

    .line 815
    :goto_4
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    aget v5, v5, v8

    if-ge v2, v5, :cond_3

    move v6, v9

    goto :goto_5

    :cond_3
    move v6, v15

    :goto_5
    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v4, v5

    add-float/2addr v3, v5

    const/high16 v17, 0x40c00000    # 6.0f

    .line 816
    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v5, v17

    add-float v5, p2, v5

    if-eqz v6, :cond_4

    move/from16 v18, v2

    move v2, v3

    move v3, v5

    move/from16 v5, v16

    goto :goto_6

    :cond_4
    const v17, 0x55ffffff    # 3.518437E13f

    move/from16 v18, v2

    move v2, v3

    move v3, v5

    move/from16 v5, v17

    :goto_6
    move/from16 v17, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/WarHud;->figure(Landroid/graphics/Canvas;FFFIZ)V

    move/from16 v19, v4

    add-int/lit8 v2, v18, 0x1

    move/from16 v1, v17

    goto :goto_3

    :cond_5
    move/from16 v19, v4

    .line 818
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    aget v1, v1, v8

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v1, 0x41800000    # 16.0f

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v1

    if-nez v7, :cond_6

    sub-float v1, v13, v3

    goto :goto_7

    :cond_6
    add-float v1, v13, v3

    :goto_7
    move v3, v1

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v4, v1

    add-float v4, p2, v4

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v1

    move v1, v7

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move/from16 v6, v16

    move/from16 v16, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    add-int/lit8 v7, v16, 0x1

    move-object/from16 v0, p0

    move/from16 v4, v19

    goto/16 :goto_1

    :cond_7
    return-void
.end method

.method private drawBanners(Landroid/graphics/Canvas;FFJ)V
    .locals 29

    move-object/from16 v0, p0

    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p3

    .line 1253
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v9, 0x1

    sub-int/2addr v2, v9

    move v5, v1

    move v10, v2

    :goto_0
    if-ltz v10, :cond_a

    .line 1254
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lru/stalker/anomaly/WarHud$Banner;

    .line 1255
    iget-wide v1, v11, Lru/stalker/anomaly/WarHud$Banner;->at:J

    sub-long v1, p4, v1

    .line 1256
    iget-wide v3, v11, Lru/stalker/anomaly/WarHud$Banner;->dur:J

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 1257
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto/16 :goto_7

    :cond_0
    const-wide/16 v3, 0xdc

    cmp-long v3, v1, v3

    const/high16 v4, 0x435c0000    # 220.0f

    const/high16 v6, 0x3f800000    # 1.0f

    if-gez v3, :cond_1

    long-to-float v7, v1

    div-float/2addr v7, v4

    :goto_1
    move v12, v7

    goto :goto_2

    .line 1260
    :cond_1
    iget-wide v7, v11, Lru/stalker/anomaly/WarHud$Banner;->dur:J

    const-wide/16 v12, 0x1c2

    sub-long/2addr v7, v12

    cmp-long v7, v1, v7

    if-lez v7, :cond_2

    iget-wide v7, v11, Lru/stalker/anomaly/WarHud$Banner;->dur:J

    sub-long/2addr v7, v1

    long-to-float v7, v7

    const/high16 v8, 0x43e10000    # 450.0f

    div-float/2addr v7, v8

    goto :goto_1

    :cond_2
    move v12, v6

    :goto_2
    if-gez v3, :cond_3

    const v3, 0x3e19999a    # 0.15f

    long-to-float v1, v1

    mul-float/2addr v1, v3

    div-float/2addr v1, v4

    const v2, 0x3f59999a    # 0.85f

    add-float v6, v1, v2

    .line 1262
    :cond_3
    iget-boolean v1, v11, Lru/stalker/anomaly/WarHud$Banner;->major:Z

    if-eqz v1, :cond_4

    const/16 v1, 0x22

    goto :goto_3

    :cond_4
    const/16 v1, 0x18

    :goto_3
    int-to-float v1, v1

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v2

    mul-float v13, v1, v6

    const/high16 v1, 0x41480000    # 12.5f

    mul-float v14, v2, v1

    .line 1263
    iget-object v1, v11, Lru/stalker/anomaly/WarHud$Banner;->big:Ljava/lang/String;

    invoke-direct {v0, v1, v13, v9}, Lru/stalker/anomaly/WarHud;->measure(Ljava/lang/String;FZ)F

    move-result v1

    iget-object v2, v11, Lru/stalker/anomaly/WarHud$Banner;->small:Ljava/lang/String;

    if-nez v2, :cond_5

    const-string v2, ""

    goto :goto_4

    :cond_5
    iget-object v2, v11, Lru/stalker/anomaly/WarHud$Banner;->small:Ljava/lang/String;

    :goto_4
    const/4 v15, 0x0

    invoke-direct {v0, v2, v14, v15}, Lru/stalker/anomaly/WarHud;->measure(Ljava/lang/String;FZ)F

    move-result v2

    .line 1264
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x428c0000    # 70.0f

    mul-float/2addr v4, v3

    add-float/2addr v4, v1

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v3, v6

    add-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    add-float v3, v13, v14

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v16, 0x41b00000    # 22.0f

    mul-float v4, v4, v16

    add-float v17, v3, v4

    const/high16 v18, 0x40000000    # 2.0f

    div-float v19, p2, v18

    .line 1266
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1267
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/LinearGradient;

    sub-float v4, v19, v2

    add-float v6, v19, v2

    const v2, -0x1ff8f5f2

    invoke-static {v2, v12}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v7

    invoke-static {v2, v12}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v2

    filled-new-array {v15, v7, v2, v15}, [I

    move-result-object v25

    const/4 v2, 0x4

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v24, 0x0

    move-object/from16 v26, v2

    move/from16 v21, v4

    move/from16 v23, v6

    invoke-direct/range {v20 .. v27}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v20

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    add-float v7, v5, v17

    .line 1269
    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v2, v7

    .line 1270
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/LinearGradient;

    iget v7, v11, Lru/stalker/anomaly/WarHud$Banner;->color:I

    invoke-static {v7, v12}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v7

    filled-new-array {v15, v7, v15}, [I

    move-result-object v26

    const/16 v27, 0x0

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    const/16 v25, 0x0

    move/from16 v22, v4

    move/from16 v24, v6

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v7, v21

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1271
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v15, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v15

    add-float v7, v5, v3

    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v20, v5

    .line 1272
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v15

    sub-float v23, v2, v3

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v21, p1

    move/from16 v25, v2

    move-object/from16 v26, v3

    invoke-virtual/range {v21 .. v26}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1273
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    div-float v1, v1, v18

    sub-float v1, v19, v1

    .line 1274
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v2, v2, v16

    sub-float/2addr v1, v2

    .line 1275
    iget-object v2, v11, Lru/stalker/anomaly/WarHud$Banner;->badge:Ljava/lang/String;

    invoke-direct {v0, v2}, Lru/stalker/anomaly/WarHud;->art(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const v4, 0x3f0ccccd    # 0.55f

    const/high16 v15, 0x40c00000    # 6.0f

    if-eqz v2, :cond_6

    const v5, 0x3fd9999a    # 1.7f

    mul-float/2addr v5, v13

    .line 1278
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    div-float v5, v5, v18

    sub-float v7, v1, v5

    iget v8, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v16, v8, v15

    add-float v16, v20, v16

    mul-float/2addr v4, v13

    add-float v16, v16, v4

    sub-float v9, v16, v5

    add-float/2addr v1, v5

    mul-float/2addr v8, v15

    add-float v8, v20, v8

    add-float/2addr v8, v4

    add-float/2addr v8, v5

    invoke-virtual {v6, v7, v9, v1, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1279
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v4, v12

    float-to-int v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1280
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1281
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_5

    :cond_6
    move-object/from16 v5, p1

    .line 1282
    iget v2, v11, Lru/stalker/anomaly/WarHud$Banner;->icon:I

    if-eqz v2, :cond_7

    iget v2, v11, Lru/stalker/anomaly/WarHud$Banner;->icon:I

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v15

    add-float v3, v20, v3

    mul-float/2addr v4, v13

    add-float/2addr v4, v3

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v13

    iget v6, v11, Lru/stalker/anomaly/WarHud$Banner;->color:I

    invoke-static {v6, v12}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    move v7, v3

    move v3, v1

    move-object v1, v5

    move v5, v7

    move-wide/from16 v7, p4

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    .line 1283
    :cond_7
    :goto_5
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    const v2, 0x3d75c28f    # 0.06f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1284
    iget-object v2, v11, Lru/stalker/anomaly/WarHud$Banner;->big:Ljava/lang/String;

    iget v1, v11, Lru/stalker/anomaly/WarHud$Banner;->icon:I

    const/4 v9, 0x0

    if-eqz v1, :cond_8

    const/high16 v1, 0x41200000    # 10.0f

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v1

    goto :goto_6

    :cond_8
    move v3, v9

    :goto_6
    add-float v3, v19, v3

    const/high16 v1, 0x40800000    # 4.0f

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v4, v1

    add-float v5, v20, v4

    add-float v4, v5, v13

    iget v1, v11, Lru/stalker/anomaly/WarHud$Banner;->color:I

    invoke-static {v1, v12}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move v5, v13

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1285
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1286
    iget-object v1, v11, Lru/stalker/anomaly/WarHud$Banner;->small:Ljava/lang/String;

    if-eqz v1, :cond_9

    iget-object v1, v11, Lru/stalker/anomaly/WarHud$Banner;->small:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v2, v11, Lru/stalker/anomaly/WarHud$Banner;->small:Ljava/lang/String;

    const/high16 v1, 0x41000000    # 8.0f

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v1

    sub-float v4, v25, v3

    const v1, -0x121724

    invoke-static {v1, v12}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move v5, v14

    move/from16 v3, v19

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1287
    :cond_9
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v15

    add-float v17, v17, v1

    add-float v5, v20, v17

    :goto_7
    add-int/lit8 v10, v10, -0x1

    const/4 v9, 0x1

    goto/16 :goto_0

    :cond_a
    return-void

    :array_0
    .array-data 4
        0x0
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawBar(Landroid/graphics/Canvas;FJ)V
    .locals 35

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    .line 660
    iget v1, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    const/4 v12, 0x2

    if-ne v1, v12, :cond_0

    move v13, v12

    goto :goto_0

    :cond_0
    const/4 v13, 0x1

    :goto_0
    rsub-int/lit8 v14, v13, 0x3

    .line 661
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v15, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v9, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v10, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 662
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v24, 0x41f00000    # 30.0f

    mul-float v19, v2, v24

    const/high16 v4, 0x41800000    # 16.0f

    mul-float v6, v2, v4

    const/4 v4, 0x0

    :goto_1
    const/high16 v25, 0x41400000    # 12.0f

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/high16 v26, 0x40000000    # 2.0f

    if-ge v4, v12, :cond_11

    if-nez v4, :cond_1

    move v12, v13

    goto :goto_2

    :cond_1
    move v12, v14

    :goto_2
    const v16, 0x3f4ccccd    # 0.8f

    if-nez v4, :cond_2

    move/from16 v17, v15

    goto :goto_3

    :cond_2
    mul-float v17, v19, v16

    add-float v17, v3, v17

    :goto_3
    if-nez v4, :cond_3

    mul-float v16, v16, v19

    sub-float v16, v3, v16

    goto :goto_4

    :cond_3
    move/from16 v16, v10

    :goto_4
    move/from16 v20, v1

    .line 667
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v27, 0x40c00000    # 6.0f

    mul-float v21, v2, v27

    add-float v21, v9, v21

    mul-float v2, v2, v27

    sub-float v2, v20, v2

    if-nez v4, :cond_4

    const/4 v7, 0x1

    goto :goto_5

    :cond_4
    const/4 v7, 0x0

    :goto_5
    move/from16 v29, v3

    move/from16 v31, v4

    move-object v11, v5

    move/from16 v4, v16

    move/from16 v30, v19

    move/from16 v3, v21

    move v5, v2

    move/from16 v2, v17

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/WarHud;->slanted(Landroid/graphics/Path;FFFFFZ)V

    move/from16 v33, v2

    move/from16 v34, v4

    move/from16 v32, v6

    move-object v6, v0

    .line 668
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 669
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/LinearGradient;

    const v22, -0x26f5f1ed

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v19, 0x0

    const v21, -0xfede7e0

    move/from16 v18, v9

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v16

    move/from16 v23, v20

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 670
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget-object v1, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 671
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 672
    invoke-direct {v6, v12}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v11

    .line 674
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 675
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v1, v6, Lru/stalker/anomaly/WarHud;->dp:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 676
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v1, 0x40ffffff    # 7.9999995f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 677
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget-object v1, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 678
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x40200000    # 2.5f

    iget v2, v6, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 679
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 680
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v1, v6, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v1, v1, v27

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v11}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 681
    iget v0, v6, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v1, v0, v27

    sub-float v2, v23, v1

    if-nez v31, :cond_5

    mul-float v1, v0, v27

    goto :goto_6

    :cond_5
    mul-float v1, v0, v26

    :goto_6
    add-float v17, v33, v1

    move/from16 v1, v17

    if-nez v31, :cond_6

    mul-float v0, v0, v26

    goto :goto_7

    :cond_6
    mul-float v0, v0, v27

    :goto_7
    sub-float v16, v34, v0

    move/from16 v3, v16

    .line 682
    iget-object v5, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 683
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 685
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->clanColor:[I

    aget v0, v0, v12

    const/4 v1, -0x1

    const/high16 v7, 0x40800000    # 4.0f

    if-eq v0, v1, :cond_8

    .line 686
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 687
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget-object v1, v6, Lru/stalker/anomaly/WarHud;->clanColor:[I

    aget v1, v1, v12

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v0, v0, v32

    if-nez v31, :cond_7

    add-float v17, v33, v0

    goto :goto_8

    :cond_7
    sub-float v16, v34, v0

    .line 688
    iget v0, v6, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v0, v7

    sub-float v17, v16, v0

    :goto_8
    move/from16 v1, v17

    .line 689
    iget v0, v6, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v2, v0, v25

    add-float v2, v18, v2

    mul-float v3, v0, v7

    add-float/2addr v3, v1

    mul-float v0, v0, v25

    sub-float v4, v23, v0

    iget-object v5, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 692
    :cond_8
    iget v0, v6, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v4, v0, v24

    add-float v9, v18, v23

    div-float v9, v9, v26

    div-float v1, v4, v26

    sub-float v3, v9, v1

    if-nez v31, :cond_9

    add-float v17, v33, v32

    mul-float/2addr v0, v7

    add-float v17, v17, v0

    goto :goto_9

    :cond_9
    sub-float v16, v34, v32

    mul-float/2addr v0, v7

    sub-float v16, v16, v0

    sub-float v17, v16, v4

    :goto_9
    move/from16 v2, v17

    .line 694
    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->emblem:[I

    aget v0, v0, v12

    if-ltz v0, :cond_a

    invoke-virtual {v6}, Lru/stalker/anomaly/WarHud;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, v6, Lru/stalker/anomaly/WarHud;->emblem:[I

    aget v0, v0, v12

    iget-object v5, v6, Lru/stalker/anomaly/WarHud;->colorIdx:[I

    aget v7, v5, v12

    iget-object v8, v6, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget-object v9, v6, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    move v5, v10

    iget-object v10, v6, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    move/from16 v16, v5

    move v5, v4

    move v6, v0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v10}, Lru/stalker/anomaly/SocialViews$Hex;->draw(Landroid/graphics/Canvas;Landroid/content/Context;FFFFIILandroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/Path;)V

    move/from16 v17, v2

    move v6, v4

    move-object/from16 v0, p0

    move v9, v11

    goto :goto_a

    :cond_a
    move/from16 v17, v2

    move v6, v4

    move/from16 v16, v10

    add-float v2, v17, v1

    add-float/2addr v3, v1

    const v0, 0x3ed70a3d    # 0.42f

    mul-float v4, v6, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v5, v11

    .line 695
    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/WarHud;->shield(Landroid/graphics/Canvas;FFFI)V

    move v9, v5

    :goto_a
    if-nez v31, :cond_b

    add-float v2, v17, v6

    .line 697
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v1, v1, v27

    add-float/2addr v2, v1

    goto :goto_b

    :cond_b
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v1, v1, v27

    sub-float v2, v17, v1

    :goto_b
    move v3, v2

    const/high16 v1, 0x41200000    # 10.0f

    .line 698
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v2, v1

    if-nez v31, :cond_c

    sub-float v2, v34, v2

    goto :goto_c

    :cond_c
    add-float v2, v33, v2

    :goto_c
    move v10, v2

    if-nez v31, :cond_d

    .line 699
    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_d

    :cond_d
    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    :goto_d
    move-object v8, v2

    if-nez v31, :cond_e

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_e

    :cond_e
    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_e
    move-object v11, v2

    .line 700
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->score:[I

    aget v2, v2, v12

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 701
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v4, v4, v24

    const/4 v5, 0x1

    invoke-direct {v0, v2, v4, v5}, Lru/stalker/anomaly/WarHud;->measure(Ljava/lang/String;FZ)F

    move-result v4

    sub-float v6, v10, v3

    .line 702
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    sub-float/2addr v6, v4

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v4, v1

    sub-float v1, v6, v4

    .line 703
    invoke-direct {v0, v12}, Lru/stalker/anomaly/WarHud;->teamName(I)Ljava/lang/String;

    move-result-object v4

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v7, 0x41480000    # 12.5f

    mul-float/2addr v6, v7

    invoke-direct {v0, v4, v6, v5, v1}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v4

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v17, 0x41c80000    # 25.0f

    mul-float v17, v17, v6

    add-float v17, v18, v17

    mul-float/2addr v6, v7

    move/from16 v28, v5

    move v5, v6

    const v6, -0x121724

    const/4 v7, 0x1

    move/from16 v19, v17

    move-object/from16 v17, v2

    move-object v2, v4

    move/from16 v4, v19

    move/from16 v19, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move/from16 v20, v3

    .line 704
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x42180000    # 38.0f

    mul-float/2addr v2, v1

    add-float v4, v18, v2

    mul-float v5, v1, v24

    move-object/from16 v1, p1

    move v6, v9

    move v3, v10

    move-object v8, v11

    move-object/from16 v2, v17

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    if-nez v31, :cond_f

    move/from16 v2, v20

    goto :goto_f

    :cond_f
    sub-float v3, v20, v19

    move v2, v3

    :goto_f
    const/high16 v1, 0x42040000    # 33.0f

    .line 705
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v1

    add-float v3, v18, v3

    if-nez v31, :cond_10

    move/from16 v7, v28

    goto :goto_10

    :cond_10
    const/4 v7, 0x0

    :goto_10
    move-object/from16 v1, p1

    move v5, v12

    move/from16 v4, v19

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/WarHud;->drawPips(Landroid/graphics/Canvas;FFFIIZ)V

    add-int/lit8 v4, v31, 0x1

    move-object v8, v1

    move/from16 v10, v16

    move/from16 v9, v18

    move/from16 v1, v23

    move/from16 v3, v29

    move/from16 v19, v30

    move/from16 v6, v32

    const/4 v12, 0x2

    goto/16 :goto_1

    :cond_11
    move/from16 v23, v1

    move/from16 v29, v3

    move-object v11, v5

    move v2, v7

    move-object v1, v8

    move/from16 v18, v9

    move/from16 v30, v19

    .line 708
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    add-float v9, v18, v23

    div-float v9, v9, v26

    move/from16 v4, v29

    move/from16 v5, v30

    invoke-direct {v0, v3, v4, v9, v5}, Lru/stalker/anomaly/WarHud;->hexPath(Landroid/graphics/Path;FFF)V

    .line 709
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 710
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v16, Landroid/graphics/RadialGradient;

    const v21, -0xf8f6f4

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v20, -0xe4dcd4

    move/from16 v17, v4

    move/from16 v19, v5

    move/from16 v18, v9

    invoke-direct/range {v16 .. v22}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v16

    move/from16 v29, v17

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 711
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 712
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 713
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 714
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v4, 0x3fcccccd    # 1.6f

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v4

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 715
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->accent:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 716
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v4, v5

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    invoke-virtual {v3, v4, v2, v2, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 717
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 718
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 719
    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->modeIcon()I

    move-result v2

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v3

    sub-float v4, v18, v5

    const/high16 v9, 0x41100000    # 9.0f

    mul-float v5, v3, v9

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    move-wide/from16 v7, p3

    move/from16 v3, v29

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    .line 720
    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->centerLine()Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41500000    # 13.0f

    mul-float/2addr v4, v1

    add-float v4, v18, v4

    mul-float v5, v1, v25

    iget-boolean v1, v0, Lru/stalker/anomaly/WarHud;->sudden:Z

    if-eqz v1, :cond_12

    const/16 v1, -0x5ba6

    goto :goto_11

    :cond_12
    const v1, -0x121724

    :goto_11
    move v6, v1

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 723
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->banners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->subLine()Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    goto :goto_12

    :cond_13
    move-object v2, v11

    :goto_12
    const/high16 v10, 0x41c00000    # 24.0f

    if-eqz v2, :cond_14

    .line 724
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_14

    .line 725
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x41380000    # 11.5f

    mul-float/2addr v4, v5

    const/4 v6, 0x0

    invoke-direct {v0, v2, v4, v6}, Lru/stalker/anomaly/WarHud;->measure(Ljava/lang/String;FZ)F

    move-result v4

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v7, v6, v10

    add-float/2addr v4, v7

    .line 726
    iget-object v7, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    div-float v4, v4, v26

    sub-float v8, v3, v4

    mul-float v26, v26, v6

    add-float v11, v23, v26

    add-float/2addr v4, v3

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float/2addr v6, v12

    add-float v6, v23, v6

    invoke-virtual {v7, v8, v11, v4, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 727
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 728
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v6, -0x4ff7f4f1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 729
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v7, v6, v9

    mul-float/2addr v6, v9

    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 730
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 731
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 732
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    const v7, 0x3f0ccccd    # 0.55f

    invoke-static {v6, v7}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 733
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v7, v6, v9

    mul-float/2addr v6, v9

    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v7, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 734
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v6, 0x41700000    # 15.0f

    mul-float/2addr v6, v4

    add-float v6, v23, v6

    mul-float/2addr v5, v4

    move v4, v6

    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->subColor()I

    move-result v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 736
    :cond_14
    const-string v2, "koltso"

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v2, v10

    add-float v2, v23, v2

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/WarHud;->drawAliveRow(Landroid/graphics/Canvas;F)V

    :cond_15
    return-void
.end method

.method private drawBoard(Landroid/graphics/Canvas;FF)V
    .locals 30

    move-object/from16 v0, p0

    .line 1453
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1454
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x38000000    # -131072.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    .line 1455
    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object/from16 v3, p1

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1456
    iget v1, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    const/4 v15, 0x1

    const/4 v9, 0x2

    if-ne v1, v9, :cond_0

    move/from16 v16, v9

    goto :goto_0

    :cond_0
    move/from16 v16, v15

    .line 1457
    :goto_0
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x43d20000    # 420.0f

    mul-float/2addr v2, v1

    const/high16 v3, 0x42400000    # 48.0f

    mul-float/2addr v1, v3

    sub-float v1, p2, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v17

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x42200000    # 40.0f

    mul-float v10, v1, v2

    const/high16 v2, 0x41a80000    # 21.0f

    mul-float v18, v1, v2

    .line 1458
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->score:[I

    aget v4, v2, v16

    rsub-int/lit8 v19, v16, 0x3

    aget v2, v2, v19

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    div-float v3, p2, v3

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v20, 0x41400000    # 12.0f

    mul-float v4, v1, v20

    sub-float v4, v10, v4

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v1

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move/from16 v21, v3

    const/16 v22, 0x0

    move/from16 v11, v22

    :goto_1
    if-ge v11, v9, :cond_d

    if-nez v11, :cond_1

    move/from16 v12, v16

    goto :goto_2

    :cond_1
    move/from16 v12, v19

    .line 1462
    :goto_2
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v1, v1, v20

    if-nez v11, :cond_2

    sub-float v3, v21, v1

    sub-float v3, v3, v17

    goto :goto_3

    :cond_2
    add-float v3, v21, v1

    :goto_3
    move v13, v3

    .line 1463
    invoke-direct {v0, v12}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v6

    .line 1464
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    add-float v14, v13, v17

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v23, 0x41c00000    # 24.0f

    mul-float v2, v2, v23

    add-float/2addr v2, v10

    invoke-virtual {v1, v13, v10, v14, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1465
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {v6, v2}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1466
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1467
    invoke-direct {v0, v12}, Lru/stalker/anomaly/WarHud;->teamName(I)Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v24, 0x41600000    # 14.0f

    mul-float v2, v2, v24

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v4, v4, v17

    invoke-direct {v0, v1, v2, v15, v4}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v25, 0x41000000    # 8.0f

    mul-float v4, v1, v25

    add-float/2addr v4, v13

    const/high16 v26, 0x41880000    # 17.0f

    mul-float v5, v1, v26

    add-float/2addr v5, v10

    mul-float v1, v1, v24

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move/from16 v29, v5

    move v5, v1

    move-object v1, v3

    move v3, v4

    move/from16 v4, v29

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1468
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x43160000    # 150.0f

    mul-float/2addr v2, v1

    sub-float v2, v17, v2

    const/high16 v3, 0x42dc0000    # 110.0f

    mul-float/2addr v3, v1

    sub-float v3, v17, v3

    const/high16 v4, 0x42840000    # 66.0f

    mul-float/2addr v4, v1

    sub-float v4, v17, v4

    mul-float v1, v1, v24

    sub-float v1, v17, v1

    const/4 v5, 0x4

    new-array v6, v5, [F

    aput v2, v6, v22

    aput v3, v6, v15

    aput v4, v6, v9

    const/4 v2, 0x3

    aput v1, v6, v2

    .line 1469
    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->colA()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->colB()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0423"

    const-string v4, "\u0421"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v24

    move/from16 v1, v22

    :goto_4
    if-ge v1, v5, :cond_3

    .line 1470
    aget-object v2, v24, v1

    aget v3, v6, v1

    add-float/2addr v3, v13

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v7, v4, v26

    add-float/2addr v7, v10

    const/high16 v8, 0x41280000    # 10.5f

    mul-float/2addr v4, v8

    move v8, v5

    move v5, v4

    move v4, v7

    const/4 v7, 0x1

    move/from16 v27, v8

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object/from16 v28, v6

    const v6, -0x716b65

    move/from16 v15, v27

    move/from16 v27, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    add-int/lit8 v1, v27, 0x1

    move v5, v15

    move-object/from16 v6, v28

    const/4 v15, 0x1

    goto :goto_4

    :cond_3
    move v15, v5

    move-object/from16 v28, v6

    .line 1471
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1472
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/WarHud$Row;

    iget v4, v3, Lru/stalker/anomaly/WarHud$Row;->team:I

    if-ne v4, v12, :cond_4

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1473
    :cond_5
    new-instance v2, Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/WarHud;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1474
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v2, v2, v23

    add-float/2addr v2, v10

    add-float v2, v2, v18

    .line 1475
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    move v4, v2

    :goto_6
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/WarHud$Row;

    const/high16 v2, 0x41200000    # 10.0f

    .line 1476
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v2

    sub-float v2, p3, v3

    cmpl-float v2, v4, v2

    if-lez v2, :cond_6

    goto/16 :goto_c

    .line 1477
    :cond_6
    iget-boolean v2, v1, Lru/stalker/anomaly/WarHud$Row;->me:Z

    if-eqz v2, :cond_7

    .line 1478
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v3, 0x30ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v4, v18

    .line 1479
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float v6, v3, v5

    add-float/2addr v2, v6

    mul-float/2addr v3, v5

    add-float/2addr v3, v4

    move v12, v14

    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v24, v10

    move/from16 v26, v11

    move v10, v13

    move v11, v2

    move v13, v3

    move v2, v9

    move-object/from16 v9, p1

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_7
    move v2, v9

    move/from16 v24, v10

    move/from16 v26, v11

    move v10, v13

    move v12, v14

    .line 1481
    :goto_7
    iget-boolean v3, v1, Lru/stalker/anomaly/WarHud$Row;->alive:Z

    if-eqz v3, :cond_8

    const v3, -0x121724

    goto :goto_8

    :cond_8
    const v3, -0x716b65

    :goto_8
    move v6, v3

    .line 1482
    iget-object v3, v1, Lru/stalker/anomaly/WarHud$Row;->name:Ljava/lang/String;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v9, 0x41480000    # 12.5f

    mul-float/2addr v5, v9

    iget-boolean v7, v1, Lru/stalker/anomaly/WarHud$Row;->me:Z

    aget v8, v28, v22

    const/high16 v11, 0x41f00000    # 30.0f

    iget v13, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v13, v11

    sub-float/2addr v8, v13

    invoke-direct {v0, v3, v5, v7, v8}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v3

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v7, v5, v25

    add-float v13, v10, v7

    mul-float/2addr v5, v9

    iget-boolean v7, v1, Lru/stalker/anomaly/WarHud$Row;->me:Z

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move v11, v13

    move v13, v2

    move-object v2, v3

    move v3, v11

    move-object v11, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move v14, v6

    .line 1483
    iget v1, v11, Lru/stalker/anomaly/WarHud$Row;->k:I

    iget v2, v11, Lru/stalker/anomaly/WarHud$Row;->d:I

    iget v3, v11, Lru/stalker/anomaly/WarHud$Row;->a:I

    iget v5, v11, Lru/stalker/anomaly/WarHud$Row;->b:I

    filled-new-array {v1, v2, v3, v5}, [I

    move-result-object v11

    move/from16 v1, v22

    :goto_9
    if-ge v1, v15, :cond_b

    .line 1484
    aget v2, v11, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aget v3, v28, v1

    add-float/2addr v3, v10

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v9

    if-ne v1, v13, :cond_9

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    goto :goto_a

    :cond_9
    move v6, v14

    :goto_a
    if-ne v1, v13, :cond_a

    const/4 v7, 0x1

    goto :goto_b

    :cond_a
    move/from16 v7, v22

    :goto_b
    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move/from16 v27, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    add-int/lit8 v1, v27, 0x1

    goto :goto_9

    :cond_b
    add-float v4, v4, v18

    move v14, v12

    move v9, v13

    move/from16 v11, v26

    move v13, v10

    move/from16 v10, v24

    goto/16 :goto_6

    :cond_c
    :goto_c
    move v13, v9

    move/from16 v24, v10

    move/from16 v26, v11

    add-int/lit8 v11, v26, 0x1

    move v9, v13

    move/from16 v10, v24

    const/4 v15, 0x1

    goto/16 :goto_1

    .line 1488
    :cond_d
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v20, v20, v1

    sub-float v4, p3, v20

    const/high16 v2, 0x41300000    # 11.0f

    mul-float v5, v1, v2

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "\u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u0437\u0430\u043a\u0440\u044b\u0442\u044c"

    const v6, -0x716b65

    move-object/from16 v1, p1

    move/from16 v3, v21

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    return-void
.end method

.method private drawCarrierHint(Landroid/graphics/Canvas;FFJ)V
    .locals 13

    .line 1307
    iget v1, p0, Lru/stalker/anomaly/WarHud;->myTeam:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    .line 1310
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->haveBase:[Z

    aget-boolean v1, v1, v2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->base:[[F

    aget-object v1, v1, v2

    const/4 v2, 0x3

    aget v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0434\u043e \u0431\u0430\u0437\u044b "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u043c"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, "\u043a \u0441\u0432\u043e\u0435\u0439 \u0431\u0430\u0437\u0435"

    :goto_1
    move-object v9, v1

    const v1, 0x3f333333    # 0.7f

    mul-float v4, p3, v1

    .line 1312
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1313
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v2, 0x700a2a26

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1314
    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x43660000    # 230.0f

    mul-float/2addr v2, v1

    .line 1315
    iget-object v3, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v10, p2, v5

    div-float/2addr v2, v5

    sub-float v5, v10, v2

    const/high16 v6, 0x41b00000    # 22.0f

    mul-float v7, v1, v6

    sub-float v7, v4, v7

    add-float/2addr v2, v10

    mul-float/2addr v1, v6

    add-float/2addr v1, v4

    invoke-virtual {v3, v5, v7, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1316
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v2, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v7, v2, v3

    mul-float/2addr v2, v3

    iget-object v3, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v7, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1317
    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v6, v1

    add-float v3, v5, v6

    const/high16 v2, 0x41300000    # 11.0f

    mul-float v5, v1, v2

    const v6, -0xc0192e

    const/4 v2, 0x2

    move-object v0, p0

    move-object v1, p1

    move-wide/from16 v7, p4

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    move v11, v4

    .line 1318
    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v12, 0x41200000    # 10.0f

    mul-float v2, v1, v12

    add-float v3, v10, v2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v1

    sub-float v4, v11, v2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v5, v1, v2

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "\u0421\u0415\u0420\u0414\u0426\u0415 \u0423 \u0412\u0410\u0421"

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1319
    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v12, v1

    add-float v3, v10, v12

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v2, v1

    add-float v4, v11, v2

    const/high16 v2, 0x41380000    # 11.5f

    mul-float v5, v1, v2

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const v6, -0x121724

    move-object v1, p1

    move-object v2, v9

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    return-void
.end method

.method private drawDeath(Landroid/graphics/Canvas;FFJ)V
    .locals 20

    move-object/from16 v0, p0

    .line 1325
    iget-wide v1, v0, Lru/stalker/anomaly/WarHud;->deadAt:J

    sub-long v9, p4, v1

    long-to-float v1, v9

    const/high16 v2, 0x43c80000    # 400.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1326
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 1327
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1328
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    const v2, 0x3ee66666    # 0.45f

    mul-float v14, p3, v2

    const/high16 v2, -0x30000000

    invoke-static {v2, v11}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v18

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    move/from16 v16, p3

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v4, 0x0

    .line 1329
    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move v5, v14

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1330
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v1, 0x3f051eb8    # 0.52f

    mul-float v4, p3, v1

    .line 1334
    iget-boolean v1, v0, Lru/stalker/anomaly/WarHud;->killedByRing:Z

    const/4 v12, 0x3

    const-string v13, "koltso"

    const v14, -0x121724

    const/4 v15, 0x1

    if-eqz v1, :cond_0

    .line 1337
    const-string v1, "\u041d\u0410\u041a\u0420\u042b\u041b\u041e \u041a\u041e\u041b\u042c\u0426\u041e\u041c"

    const-string v2, "\u0412\u044b\u0431\u0440\u043e\u0441 \u043d\u0435 \u043f\u0440\u043e\u0449\u0430\u0435\u0442 \u2014 \u0434\u0435\u0440\u0436\u0438\u0442\u0435\u0441\u044c \u0432\u043d\u0443\u0442\u0440\u0438 \u043a\u043e\u043b\u044c\u0446\u0430"

    const v3, -0x95d4

    :goto_0
    move-object/from16 v16, v2

    goto :goto_3

    .line 1338
    :cond_0
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->killedBy:Ljava/lang/String;

    const-string v2, ""

    if-eqz v1, :cond_3

    .line 1339
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0412\u0410\u0421 \u0423\u0411\u0418\u041b "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1340
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->killedWith:Ljava/lang/String;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->killedWith:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v3, v2

    :goto_1
    iget-boolean v5, v0, Lru/stalker/anomaly/WarHud;->killedHs:Z

    if-eqz v5, :cond_2

    const-string v2, " \u00b7 \u0432 \u0433\u043e\u043b\u043e\u0432\u0443"

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1341
    iget v3, v0, Lru/stalker/anomaly/WarHud;->killedByTeam:I

    invoke-direct {v0, v3}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    goto :goto_0

    .line 1342
    :cond_3
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget v1, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-eq v1, v15, :cond_4

    if-ne v1, v12, :cond_5

    .line 1346
    :cond_4
    const-string v1, "\u041d\u0410 \u0411\u0410\u0417\u0423"

    const-string v2, "\u041d\u043e\u0432\u044b\u0439 \u0440\u0430\u0443\u043d\u0434 \u2014 \u0432\u0441\u0435 \u043d\u0430\u0447\u0438\u043d\u0430\u044e\u0442 \u0443 \u0441\u0432\u043e\u0438\u0445 \u0431\u0430\u0437"

    goto :goto_2

    .line 1350
    :cond_5
    const-string v1, "\u0412\u042b \u041f\u041e\u0413\u0418\u0411\u041b\u0418"

    :goto_2
    move-object/from16 v16, v2

    move v3, v14

    .line 1352
    :goto_3
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v2, v5

    const v6, 0x3f666666    # 0.9f

    mul-float v6, v6, p2

    invoke-direct {v0, v1, v2, v15, v6}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p2, v1

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v6

    invoke-static {v3, v11}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move v3, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move/from16 v17, v4

    .line 1353
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v1

    add-float v4, v17, v2

    const/high16 v2, 0x41500000    # 13.0f

    mul-float v5, v1, v2

    invoke-static {v14, v11}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1355
    :cond_6
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1356
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    iget v2, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_7

    goto :goto_4

    :cond_7
    move v4, v15

    :goto_4
    aget v1, v1, v4

    .line 1357
    iget v2, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-ne v2, v15, :cond_8

    const-string v1, "\u0421\u043d\u043e\u0432\u0430 \u0432 \u0431\u043e\u044e \u0447\u0435\u0440\u0435\u0437 \u043c\u0433\u043d\u043e\u0432\u0435\u043d\u0438\u0435"

    goto :goto_5

    :cond_8
    if-ne v2, v12, :cond_9

    const-string v1, "\u041d\u043e\u0432\u044b\u0439 \u0440\u0430\u0443\u043d\u0434 \u0432\u043e\u0442-\u0432\u043e\u0442 \u043d\u0430\u0447\u043d\u0451\u0442\u0441\u044f"

    goto :goto_5

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u044b \u0432\u044b\u0431\u044b\u043b\u0438 \u0434\u043e \u043a\u043e\u043d\u0446\u0430 \u0440\u0430\u0443\u043d\u0434\u0430 \u00b7 \u0441\u0432\u043e\u0438\u0445 \u0432 \u0436\u0438\u0432\u044b\u0445: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_a
    const-wide/16 v1, 0x1194

    sub-long/2addr v1, v9

    const-wide/16 v4, 0x0

    .line 1359
    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    cmp-long v4, v1, v4

    if-lez v4, :cond_b

    const-wide/16 v4, 0x3e7

    add-long/2addr v1, v4

    const-wide/16 v4, 0x3e8

    .line 1360
    div-long/2addr v1, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0421\u043d\u043e\u0432\u0430 \u0432 \u0431\u043e\u044e \u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_b
    const-string v1, "\u0412\u043e\u0437\u0432\u0440\u0430\u0449\u0435\u043d\u0438\u0435\u2026"

    :goto_5
    move-object v2, v1

    .line 1362
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x42280000    # 42.0f

    mul-float/2addr v4, v1

    add-float v4, v17, v4

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v1

    iget v1, v0, Lru/stalker/anomaly/WarHud;->accent:I

    invoke-static {v1, v11}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v3, p3, v0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move/from16 v2, p2

    move-wide/from16 v4, p4

    .line 1363
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/WarHud;->drawKits(Landroid/graphics/Canvas;FFJZ)V

    return-void
.end method

.method private drawEnd(Landroid/graphics/Canvas;FFJ)V
    .locals 33

    move-object/from16 v0, p0

    .line 1501
    iget-wide v1, v0, Lru/stalker/anomaly/WarHud;->endAt:J

    sub-long v1, p4, v1

    const-wide/16 v3, 0x578

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x44160000    # 600.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1502
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 1503
    iget v1, v0, Lru/stalker/anomaly/WarHud;->myTeamRow:I

    if-eqz v1, :cond_0

    iput v1, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    .line 1504
    :cond_0
    iget v1, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ne v1, v10, :cond_1

    move v12, v10

    goto :goto_0

    :cond_1
    move v12, v11

    .line 1505
    :goto_0
    iget v1, v0, Lru/stalker/anomaly/WarHud;->winner:I

    const/4 v13, 0x0

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->score:[I

    aget v2, v1, v11

    aget v1, v1, v10

    if-le v2, v1, :cond_3

    move v1, v11

    goto :goto_1

    :cond_3
    if-le v1, v2, :cond_4

    move v1, v10

    goto :goto_1

    :cond_4
    move v1, v13

    :goto_1
    if-ne v1, v12, :cond_5

    move v7, v11

    goto :goto_2

    :cond_5
    move v7, v13

    :goto_2
    if-nez v1, :cond_6

    move v8, v11

    goto :goto_3

    :cond_6
    move v8, v13

    :goto_3
    const v15, -0x121724

    if-eqz v8, :cond_7

    move v1, v15

    goto :goto_4

    :cond_7
    if-eqz v7, :cond_8

    const/16 v1, -0x5ba6

    goto :goto_4

    :cond_8
    const v1, -0xaeb9

    .line 1508
    :goto_4
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1509
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v3, -0x19faf8f7

    invoke-static {v3, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    .line 1510
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move/from16 v4, p2

    move/from16 v5, p3

    move v14, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1511
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/RadialGradient;

    const/high16 v24, 0x40000000    # 2.0f

    div-float v3, p2, v24

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v19, p3, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v20, p2, v2

    const v25, 0x3e6147ae    # 0.22f

    mul-float v2, v9, v25

    invoke-static {v14, v2}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v21

    const/16 v22, 0x0

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v18, v3

    invoke-direct/range {v17 .. v23}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v17

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 1512
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1513
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    if-eqz v8, :cond_9

    move-object v2, v3

    goto :goto_5

    :cond_9
    if-eqz v7, :cond_a

    .line 1514
    const-string v2, "war_victory"

    goto :goto_5

    :cond_a
    const-string v2, "war_defeat"

    :goto_5
    invoke-direct {v0, v2}, Lru/stalker/anomaly/WarHud;->art(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 1516
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const v6, 0x3eae147b    # 0.34f

    mul-float/2addr v5, v6

    .line 1517
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    div-float v17, v5, v24

    const v19, 0x3e75c28f    # 0.24f

    sub-float v4, v18, v17

    mul-float v20, p3, v19

    const v21, 0x3f47ae14    # 0.78f

    mul-float v21, v21, v5

    sub-float v10, v20, v21

    add-float v11, v18, v17

    mul-float v5, v5, v25

    add-float v5, v20, v5

    invoke-virtual {v6, v4, v10, v11, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1518
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x43480000    # 200.0f

    mul-float/2addr v5, v9

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1519
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1520
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_6

    :cond_b
    const v19, 0x3e75c28f    # 0.24f

    :goto_6
    const/high16 v2, 0x42580000    # 54.0f

    .line 1522
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v3, v2

    .line 1523
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    const v3, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    if-eqz v8, :cond_c

    .line 1524
    const-string v2, "\u041d\u0418\u0427\u042c\u042f"

    goto :goto_7

    :cond_c
    if-eqz v7, :cond_d

    const-string v2, "\u041f\u041e\u0411\u0415\u0414\u0410"

    goto :goto_7

    :cond_d
    const-string v2, "\u041f\u041e\u0420\u0410\u0416\u0415\u041d\u0418\u0415"

    :goto_7
    mul-float v4, p3, v19

    invoke-static {v14, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move/from16 v3, v18

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move v10, v4

    .line 1525
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 1526
    invoke-direct {v0, v12}, Lru/stalker/anomaly/WarHud;->teamName(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->score:[I

    aget v4, v2, v12

    const/4 v14, 0x3

    rsub-int/lit8 v5, v12, 0x3

    aget v2, v2, v5

    invoke-direct {v0, v5}, Lru/stalker/anomaly/WarHud;->teamName(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "   "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float/2addr v4, v1

    add-float/2addr v4, v10

    const/high16 v5, 0x41880000    # 17.0f

    mul-float/2addr v5, v1

    invoke-static {v15, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1528
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x42480000    # 50.0f

    mul-float/2addr v4, v1

    add-float/2addr v4, v10

    const/high16 v10, 0x41400000    # 12.0f

    mul-float v5, v1, v10

    iget v1, v0, Lru/stalker/anomaly/WarHud;->accent:I

    invoke-static {v1, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1530
    new-instance v12, Ljava/util/ArrayList;

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    invoke-direct {v12, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1531
    new-instance v2, Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/WarHud;)V

    invoke-static {v12, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const v2, 0x3f1eb852    # 0.62f

    mul-float v17, p3, v2

    const/high16 v2, 0x432a0000    # 170.0f

    .line 1532
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v2

    const/high16 v2, 0x40800000    # 4.0f

    div-float v2, p2, v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v19

    const/4 v2, 0x2

    const/4 v3, 0x1

    .line 1533
    filled-new-array {v3, v13, v2}, [I

    move-result-object v20

    const/high16 v4, 0x41d00000    # 26.0f

    .line 1534
    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v4

    new-array v4, v14, [F

    aput v11, v4, v13

    aput v5, v4, v3

    aput v11, v4, v2

    .line 1535
    const-string v3, "\u0412\u0422\u041e\u0420\u041e\u0419"

    const-string v5, "\u0422\u0420\u0415\u0422\u0418\u0419"

    const-string v6, "\u041b\u0423\u0427\u0428\u0418\u0419 \u0411\u041e\u0415\u0426"

    filled-new-array {v6, v3, v5}, [Ljava/lang/String;

    move-result-object v11

    move v3, v13

    .line 1536
    :goto_8
    const-string v6, " \u0443\u0431\u0438\u0439\u0441\u0442\u0432 \u00b7 "

    const/high16 v22, 0x41300000    # 11.0f

    const-string v7, " "

    const/high16 v23, 0x40c00000    # 6.0f

    if-ge v3, v14, :cond_15

    .line 1537
    aget v8, v20, v3

    .line 1538
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    if-lt v8, v2, :cond_e

    move/from16 v30, v3

    move-object/from16 p2, v4

    move/from16 v26, v10

    const/4 v10, 0x1

    const/16 v25, 0x2

    goto/16 :goto_f

    .line 1539
    :cond_e
    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/WarHud$Row;

    add-int/lit8 v5, v3, -0x1

    int-to-float v5, v5

    move/from16 v26, v10

    .line 1540
    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v27, v10, v26

    add-float v27, v19, v27

    mul-float v5, v5, v27

    add-float v5, v18, v5

    div-float v27, v19, v24

    sub-float v5, v5, v27

    const/high16 v28, 0x42700000    # 60.0f

    mul-float v28, v28, v10

    sub-float v28, v17, v28

    if-nez v8, :cond_f

    const/16 v29, 0x1

    goto :goto_9

    :cond_f
    move/from16 v29, v13

    :goto_9
    aget v29, v4, v29

    sub-float v14, v28, v29

    .line 1541
    iget-object v15, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    add-float v13, v5, v19

    const/high16 v30, 0x42080000    # 34.0f

    mul-float v10, v10, v30

    add-float v10, v17, v10

    invoke-virtual {v15, v5, v14, v13, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1542
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1543
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v13, -0x1fefe7e0

    invoke-static {v13, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v13

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1544
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v13, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v15, v13, v23

    mul-float v13, v13, v23

    move/from16 v30, v3

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v15, v13, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1545
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1546
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    if-nez v8, :cond_10

    const/4 v10, 0x2

    goto :goto_a

    :cond_10
    const/4 v10, 0x1

    :goto_a
    int-to-float v10, v10

    iget v13, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v10, v13

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1547
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    if-nez v8, :cond_11

    const/16 v10, -0x5ba6

    goto :goto_b

    :cond_11
    iget v10, v2, Lru/stalker/anomaly/WarHud$Row;->team:I

    invoke-direct {v0, v10}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v10

    :goto_b
    invoke-static {v10, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v10

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1548
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v13, v10, v23

    mul-float v10, v10, v23

    iget-object v15, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v13, v10, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1549
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-nez v8, :cond_12

    add-float v3, v5, v27

    .line 1550
    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v13, 0x41800000    # 16.0f

    mul-float/2addr v13, v10

    add-float/2addr v13, v14

    const/high16 v15, 0x41100000    # 9.0f

    mul-float/2addr v10, v15

    move-object/from16 v16, v6

    const/16 v15, -0x5ba6

    invoke-static {v15, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    move-object/from16 v23, v2

    const/4 v2, 0x7

    move-object/from16 p2, v4

    move-object/from16 v32, v7

    move v4, v13

    move-object/from16 v31, v16

    move-object/from16 v15, v23

    const/16 v25, 0x2

    move/from16 v23, v5

    move v13, v8

    move v5, v10

    const v10, -0x716b65

    move-wide/from16 v7, p4

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    goto :goto_c

    :cond_12
    move-object v15, v2

    move-object/from16 p2, v4

    move/from16 v23, v5

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move v13, v8

    const v10, -0x716b65

    const/16 v25, 0x2

    .line 1551
    :goto_c
    aget-object v2, v11, v13

    add-float v3, v23, v27

    if-nez v13, :cond_13

    const/16 v1, 0x26

    goto :goto_d

    :cond_13
    const/16 v1, 0x14

    :goto_d
    int-to-float v1, v1

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v4

    add-float/2addr v1, v14

    const/high16 v5, 0x41280000    # 10.5f

    mul-float/2addr v5, v4

    invoke-static {v10, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move v4, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1552
    iget-object v1, v15, Lru/stalker/anomaly/WarHud$Row;->name:Ljava/lang/String;

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41700000    # 15.0f

    mul-float v5, v2, v4

    mul-float v2, v2, v26

    sub-float v2, v19, v2

    const/4 v10, 0x1

    invoke-direct {v0, v1, v5, v10, v2}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    if-nez v13, :cond_14

    const/16 v1, 0x3a

    goto :goto_e

    :cond_14
    const/16 v1, 0x28

    :goto_e
    int-to-float v1, v1

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v5

    add-float/2addr v14, v1

    mul-float/2addr v5, v4

    iget v1, v15, Lru/stalker/anomaly/WarHud$Row;->team:I

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v1

    invoke-static {v1, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move v4, v14

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1554
    iget v1, v15, Lru/stalker/anomaly/WarHud$Row;->k:I

    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->colA()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iget v4, v15, Lru/stalker/anomaly/WarHud$Row;->a:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v1, v31

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v32

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1555
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v4, v2, v22

    mul-float v2, v2, v26

    sub-float v2, v19, v2

    const/4 v13, 0x0

    invoke-direct {v0, v1, v4, v13, v2}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41b00000    # 22.0f

    mul-float/2addr v4, v1

    add-float v4, v17, v4

    mul-float v5, v1, v22

    const v1, -0x121724

    invoke-static {v1, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    :goto_f
    add-int/lit8 v3, v30, 0x1

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move/from16 v2, v25

    move/from16 v10, v26

    const/4 v14, 0x3

    const v15, -0x121724

    goto/16 :goto_8

    :cond_15
    move-object v1, v6

    move-object v2, v7

    const v10, -0x716b65

    .line 1558
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/WarHud$Row;

    .line 1559
    iget-boolean v5, v4, Lru/stalker/anomaly/WarHud$Row;->me:Z

    if-eqz v5, :cond_16

    .line 1560
    iget v3, v4, Lru/stalker/anomaly/WarHud$Row;->k:I

    iget v5, v4, Lru/stalker/anomaly/WarHud$Row;->d:I

    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->colA()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    iget v7, v4, Lru/stalker/anomaly/WarHud$Row;->a:I

    .line 1561
    invoke-direct {v0}, Lru/stalker/anomaly/WarHud;->colB()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    iget v4, v4, Lru/stalker/anomaly/WarHud$Row;->b:I

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0412\u044b: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0441\u043c\u0435\u0440\u0442\u0435\u0439 \u00b7 "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v3, 0x42800000    # 64.0f

    mul-float/2addr v3, v1

    add-float v4, v17, v3

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v5, v1, v3

    const v1, -0x121724

    invoke-static {v1, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move/from16 v3, v18

    .line 1560
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1566
    :cond_17
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/WarHud$Row;

    iget-object v3, v2, Lru/stalker/anomaly/WarHud$Row;->name:Ljava/lang/String;

    if-eqz v3, :cond_18

    iget-object v2, v2, Lru/stalker/anomaly/WarHud$Row;->name:Ljava/lang/String;

    const-string v3, "\u0411\u043e\u0435\u0446 \u0417\u043e\u043d\u044b"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 1567
    const-string v1, "\u0422\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u043f\u0440\u043e\u0442\u0438\u0432 \u0431\u043e\u0439\u0446\u043e\u0432 \u0417\u043e\u043d\u044b \u2014 \u0431\u0435\u0437 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430 \u0438 \u0441\u0442\u0430\u0442\u0438\u0441\u0442\u0438\u043a\u0438"

    goto :goto_10

    :cond_19
    const-string v1, "\u0418\u0442\u043e\u0433 \u0431\u043e\u044f \u0443\u0439\u0434\u0451\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433 \u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0451\u0432 \u0438 \u0432\u043e\u0439\u043d\u0443 \u043a\u043b\u0430\u043d\u043e\u0432"

    :goto_10
    move-object v2, v1

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v3, 0x42a80000    # 84.0f

    mul-float/2addr v3, v1

    add-float v4, v17, v3

    mul-float v5, v1, v22

    .line 1568
    invoke-static {v10, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move/from16 v3, v18

    .line 1567
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1569
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x42f00000    # 120.0f

    mul-float/2addr v4, v2

    .line 1570
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->endClose:Landroid/graphics/RectF;

    div-float v4, v4, v24

    sub-float v6, v3, v4

    const/high16 v7, 0x42500000    # 52.0f

    mul-float/2addr v7, v2

    sub-float v7, p3, v7

    add-float/2addr v4, v3

    const/high16 v8, 0x41900000    # 18.0f

    mul-float/2addr v2, v8

    sub-float v2, p3, v2

    invoke-virtual {v5, v6, v7, v4, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1571
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1572
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x3fc00000    # 1.5f

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1573
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->accent:I

    invoke-static {v4, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1574
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->endClose:Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v4, v23

    mul-float v4, v4, v23

    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1575
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1576
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->endClose:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float/2addr v5, v4

    add-float/2addr v2, v5

    const/high16 v5, 0x41600000    # 14.0f

    mul-float/2addr v5, v4

    const v4, -0x121724

    invoke-static {v4, v9}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move v4, v2

    const-string v2, "\u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    return-void
.end method

.method private drawFeed(Landroid/graphics/Canvas;FJ)V
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p2

    const/high16 v2, 0x43960000    # 300.0f

    .line 1204
    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v2

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x41b00000    # 22.0f

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v9, v4, v3

    .line 1207
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v10, 0x0

    move v4, v10

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-wide/16 v11, 0x1b58

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/WarHud$Feed;

    iget-wide v5, v5, Lru/stalker/anomaly/WarHud$Feed;->at:J

    sub-long v5, p3, v5

    cmp-long v5, v5, v11

    if-gtz v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x6

    .line 1208
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v13, 0x1

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v9

    .line 1209
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    sub-float v4, v1, v4

    sub-float/2addr v4, v2

    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    iget v7, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v14, 0x41f00000    # 30.0f

    mul-float v8, v7, v14

    add-float/2addr v6, v8

    const/4 v8, 0x2

    new-array v15, v8, [F

    aput v4, v15, v10

    aput v6, v15, v13

    mul-float/2addr v7, v5

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v6, v14

    add-float/2addr v4, v6

    new-array v6, v8, [F

    aput v7, v6, v10

    aput v4, v6, v13

    sub-float v4, v1, v2

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    iget-object v7, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    move/from16 v16, v5

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v17, 0x41d00000    # 26.0f

    mul-float v17, v17, v5

    add-float v7, v7, v17

    move-wide/from16 v17, v11

    new-array v11, v8, [F

    aput v4, v11, v10

    aput v7, v11, v13

    mul-float v4, v5, v16

    sub-float v4, v1, v4

    sub-float/2addr v4, v2

    mul-float v7, v5, v16

    new-array v12, v8, [F

    aput v4, v12, v10

    aput v7, v12, v13

    mul-float v4, v5, v16

    mul-float v5, v5, v16

    new-array v7, v8, [F

    aput v4, v7, v10

    aput v5, v7, v13

    filled-new-array {v15, v6, v11, v12, v7}, [[F

    move-result-object v4

    .line 1211
    aget-object v5, v4, v10

    aget v6, v5, v10

    aget v5, v5, v13

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    move v8, v10

    :goto_1
    const/4 v15, 0x5

    if-ge v8, v15, :cond_5

    .line 1212
    aget-object v15, v4, v8

    const/high16 v16, 0x3f800000    # 1.0f

    .line 1213
    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    const/16 v19, 0x0

    aget v12, v15, v10

    move/from16 v20, v14

    aget v14, v15, v13

    move/from16 v21, v10

    add-float v10, v12, v2

    move/from16 v22, v13

    add-float v13, v14, v3

    invoke-virtual {v11, v12, v14, v10, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1214
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    cmpl-float v11, v1, v19

    if-lez v11, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/WarHud;->getHeight()I

    move-result v11

    int-to-float v11, v11

    goto :goto_2

    :cond_2
    move/from16 v11, v19

    :goto_2
    invoke-direct {v0, v10, v1, v11}, Lru/stalker/anomaly/WarHud;->coverOf(Landroid/graphics/RectF;FF)F

    move-result v10

    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    iget-object v12, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    invoke-static {v11, v12}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v11

    if-eqz v11, :cond_3

    const v12, 0x4b189680    # 1.0E7f

    goto :goto_3

    :cond_3
    move/from16 v12, v19

    :goto_3
    add-float/2addr v10, v12

    sub-float v11, v7, v16

    cmpg-float v11, v10, v11

    if-gez v11, :cond_4

    .line 1215
    aget v5, v15, v21

    aget v6, v15, v22

    move v7, v6

    move v6, v5

    move v5, v7

    move v7, v10

    :cond_4
    add-int/lit8 v8, v8, 0x1

    move/from16 v14, v20

    move/from16 v10, v21

    move/from16 v13, v22

    goto :goto_1

    :cond_5
    move/from16 v21, v10

    move/from16 v22, v13

    move/from16 v20, v14

    const/high16 v16, 0x3f800000    # 1.0f

    const/16 v19, 0x0

    .line 1217
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    add-float/2addr v2, v6

    const/high16 v10, 0x40c00000    # 6.0f

    mul-float v3, v9, v10

    add-float/2addr v3, v5

    invoke-virtual {v1, v6, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1218
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    move v4, v1

    move/from16 v11, v21

    .line 1219
    :goto_4
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v11, v1, :cond_f

    .line 1220
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lru/stalker/anomaly/WarHud$Feed;

    .line 1221
    iget-wide v1, v12, Lru/stalker/anomaly/WarHud$Feed;->at:J

    sub-long v1, p3, v1

    cmp-long v3, v1, v17

    if-lez v3, :cond_6

    move/from16 p2, v10

    move/from16 v15, v22

    goto/16 :goto_c

    :cond_6
    const-wide/16 v5, 0xc8

    cmp-long v3, v1, v5

    const/high16 v5, 0x43480000    # 200.0f

    if-gez v3, :cond_7

    long-to-float v6, v1

    div-float/2addr v6, v5

    :goto_5
    move v13, v6

    goto :goto_6

    :cond_7
    const-wide/16 v6, 0x1838

    cmp-long v6, v1, v6

    if-lez v6, :cond_8

    sub-long v6, v17, v1

    long-to-float v6, v6

    const/high16 v7, 0x44480000    # 800.0f

    div-float/2addr v6, v7

    goto :goto_5

    :cond_8
    move/from16 v13, v16

    :goto_6
    if-gez v3, :cond_9

    long-to-float v1, v1

    div-float/2addr v1, v5

    sub-float v1, v16, v1

    mul-float v1, v1, v20

    .line 1224
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v2

    goto :goto_7

    :cond_9
    move/from16 v1, v19

    .line 1225
    :goto_7
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float v3, v2, v1

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->feedArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v2

    .line 1226
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    add-float v14, v4, v9

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v5, v6

    sub-float v5, v14, v5

    invoke-virtual {v2, v3, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1227
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1228
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget-boolean v5, v12, Lru/stalker/anomaly/WarHud$Feed;->mine:Z

    if-eqz v5, :cond_a

    const v5, -0x1fdce8f3

    goto :goto_8

    :cond_a
    const v5, -0x3ff5f2ef

    :goto_8
    invoke-static {v5, v13}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1229
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v2, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1230
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget-boolean v5, v12, Lru/stalker/anomaly/WarHud$Feed;->mine:Z

    if-eqz v5, :cond_b

    const v5, -0xb6ec0

    goto :goto_9

    :cond_b
    iget v5, v12, Lru/stalker/anomaly/WarHud$Feed;->lc:I

    if-eqz v5, :cond_c

    iget v5, v12, Lru/stalker/anomaly/WarHud$Feed;->lc:I

    goto :goto_9

    :cond_c
    iget v5, v12, Lru/stalker/anomaly/WarHud$Feed;->rc:I

    :goto_9
    invoke-static {v5, v13}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1231
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v2, v6

    add-float/2addr v5, v3

    mul-float/2addr v2, v6

    sub-float v6, v14, v2

    iget-object v7, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v15, v3

    .line 1232
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v3, 0x41100000    # 9.0f

    mul-float/2addr v3, v2

    sub-float v4, v14, v3

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v5, v2, v3

    mul-float/2addr v2, v10

    sub-float v3, v1, v2

    .line 1235
    iget-object v2, v12, Lru/stalker/anomaly/WarHud$Feed;->right:Ljava/lang/String;

    sub-float v23, v1, v15

    const v1, 0x3eb851ec    # 0.36f

    mul-float v1, v1, v23

    move/from16 v6, v22

    invoke-direct {v0, v2, v5, v6, v1}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    iget v1, v12, Lru/stalker/anomaly/WarHud$Feed;->rc:I

    invoke-static {v1, v13}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    move/from16 v24, v4

    .line 1236
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v10

    add-float/2addr v2, v1

    sub-float v25, v3, v2

    .line 1237
    iget-boolean v1, v12, Lru/stalker/anomaly/WarHud$Feed;->hs:Z

    if-eqz v1, :cond_d

    .line 1238
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float v3, v1, v2

    sub-float v3, v25, v3

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v4, v1

    sub-float v4, v24, v4

    mul-float/2addr v1, v2

    const v2, -0x8fa0

    invoke-static {v2, v13}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v2, 0x4

    move-wide/from16 v7, p3

    move/from16 p2, v10

    move v10, v5

    move v5, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 1239
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v2, v1

    sub-float v25, v25, v2

    goto :goto_a

    :cond_d
    move/from16 p2, v10

    move v10, v5

    :goto_a
    move/from16 v3, v25

    .line 1241
    iget-object v1, v12, Lru/stalker/anomaly/WarHud$Feed;->mid:Ljava/lang/String;

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41280000    # 10.5f

    mul-float/2addr v2, v4

    const v5, 0x3e99999a    # 0.3f

    mul-float v5, v5, v23

    move/from16 v6, v21

    invoke-direct {v0, v1, v2, v6, v5}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    .line 1242
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v1, v4

    iget v1, v12, Lru/stalker/anomaly/WarHud$Feed;->mc:I

    invoke-static {v1, v13}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v1

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move/from16 v4, v24

    move v6, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    move-result v2

    .line 1243
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v1, v1, p2

    add-float/2addr v2, v1

    sub-float/2addr v3, v2

    .line 1244
    iget-object v1, v12, Lru/stalker/anomaly/WarHud$Feed;->left:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    iget-object v1, v12, Lru/stalker/anomaly/WarHud$Feed;->left:Ljava/lang/String;

    sub-float v2, v3, v15

    const/high16 v5, 0x41000000    # 8.0f

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v6, v5

    sub-float/2addr v2, v6

    const/4 v15, 0x1

    invoke-direct {v0, v1, v10, v15, v2}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    iget v1, v12, Lru/stalker/anomaly/WarHud$Feed;->lc:I

    invoke-static {v1, v13}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v6

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    move v5, v10

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    goto :goto_b

    :cond_e
    const/4 v15, 0x1

    :goto_b
    move v4, v14

    :goto_c
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, p0

    move/from16 v10, p2

    move/from16 v22, v15

    goto/16 :goto_4

    :cond_f
    return-void
.end method

.method private drawHeartWorld(Landroid/graphics/Canvas;FFJ)V
    .locals 16

    move-object/from16 v0, p0

    const/4 v14, 0x1

    move v15, v14

    :goto_0
    const/4 v1, 0x2

    if-gt v15, v1, :cond_9

    .line 1049
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->haveBase:[Z

    aget-boolean v2, v2, v15

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 1050
    :cond_0
    invoke-direct {v0, v15}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1051
    iget v4, v0, Lru/stalker/anomaly/WarHud;->hState:I

    if-ne v4, v1, :cond_1

    iget v4, v0, Lru/stalker/anomaly/WarHud;->hTeam:I

    invoke-direct {v0, v4}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v4

    if-eqz v4, :cond_1

    move v13, v14

    goto :goto_1

    :cond_1
    move v13, v3

    :goto_1
    if-nez v2, :cond_2

    .line 1052
    iget v4, v0, Lru/stalker/anomaly/WarHud;->hState:I

    if-ne v4, v1, :cond_8

    iget v4, v0, Lru/stalker/anomaly/WarHud;->hTeam:I

    invoke-direct {v0, v4}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_5

    .line 1053
    :cond_2
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->base:[[F

    aget-object v4, v4, v15

    move-object v5, v4

    aget v4, v5, v3

    move-object v6, v5

    aget v5, v6, v14

    aget v1, v6, v1

    const/4 v7, 0x0

    cmpl-float v1, v1, v7

    if-lez v1, :cond_3

    move v3, v14

    :cond_3
    const/4 v1, 0x3

    aget v7, v6, v1

    if-eqz v2, :cond_4

    const v1, -0xb02974

    goto :goto_2

    :cond_4
    const v1, -0xaeb9

    :goto_2
    move v8, v1

    if-eqz v2, :cond_6

    if-eqz v13, :cond_5

    .line 1054
    const-string v1, "\u0414\u041e\u0421\u0422\u0410\u0412\u041a\u0410"

    goto :goto_3

    :cond_5
    const-string v1, "\u041d\u0410\u0428\u0410 \u0411\u0410\u0417\u0410"

    goto :goto_3

    :cond_6
    const-string v1, "\u0411\u0410\u0417\u0410 \u0412\u0420\u0410\u0413\u0410"

    :goto_3
    move-object v9, v1

    if-eqz v13, :cond_7

    const/high16 v1, 0x41400000    # 12.0f

    goto :goto_4

    :cond_7
    const/high16 v1, 0x41000000    # 8.0f

    :goto_4
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v2, v1

    move-object/from16 v1, p1

    move-wide/from16 v11, p4

    move v10, v2

    move v6, v3

    move/from16 v2, p2

    move/from16 v3, p3

    .line 1053
    invoke-direct/range {v0 .. v13}, Lru/stalker/anomaly/WarHud;->worldMark(Landroid/graphics/Canvas;FFFFZFILjava/lang/String;FJZ)V

    :cond_8
    :goto_5
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 1056
    :cond_9
    iget v2, v0, Lru/stalker/anomaly/WarHud;->hState:I

    if-eqz v2, :cond_e

    iget-boolean v3, v0, Lru/stalker/anomaly/WarHud;->hMine:Z

    if-eqz v3, :cond_a

    goto :goto_9

    :cond_a
    if-ne v2, v1, :cond_b

    .line 1057
    iget v2, v0, Lru/stalker/anomaly/WarHud;->hTeam:I

    invoke-direct {v0, v2}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v2

    goto :goto_6

    :cond_b
    const v2, -0xc0192e

    :goto_6
    move v8, v2

    .line 1058
    iget v2, v0, Lru/stalker/anomaly/WarHud;->hState:I

    if-ne v2, v1, :cond_c

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->hName:Ljava/lang/String;

    :goto_7
    move-object v9, v1

    goto :goto_8

    :cond_c
    iget v1, v0, Lru/stalker/anomaly/WarHud;->hReturn:I

    if-lez v1, :cond_d

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0415\u0420\u0414\u0426\u0415 \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_d
    const-string v1, "\u0421\u0415\u0420\u0414\u0426\u0415"

    goto :goto_7

    .line 1059
    :goto_8
    iget v4, v0, Lru/stalker/anomaly/WarHud;->hx:F

    iget v5, v0, Lru/stalker/anomaly/WarHud;->hy:F

    iget-boolean v6, v0, Lru/stalker/anomaly/WarHud;->hVis:Z

    iget v7, v0, Lru/stalker/anomaly/WarHud;->hDist:F

    const/high16 v1, 0x41500000    # 13.0f

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v10, v2, v1

    const/4 v13, 0x1

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-wide/from16 v11, p4

    invoke-direct/range {v0 .. v13}, Lru/stalker/anomaly/WarHud;->worldMark(Landroid/graphics/Canvas;FFFFZFILjava/lang/String;FJZ)V

    :cond_e
    :goto_9
    return-void
.end method

.method private drawKits(Landroid/graphics/Canvas;FFJZ)V
    .locals 25

    move-object/from16 v0, p0

    const/4 v9, 0x1

    .line 1367
    iput-boolean v9, v0, Lru/stalker/anomaly/WarHud;->kitShown:Z

    .line 1368
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x42ec0000    # 118.0f

    mul-float/2addr v2, v1

    const/high16 v3, 0x42200000    # 40.0f

    mul-float/2addr v3, v1

    sub-float v3, p2, v3

    const/high16 v10, 0x40a00000    # 5.0f

    div-float/2addr v3, v10

    const/high16 v11, 0x41000000    # 8.0f

    mul-float/2addr v1, v11

    sub-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v12

    if-eqz p6, :cond_0

    const/high16 v1, 0x42380000    # 46.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x42780000    # 62.0f

    :goto_0
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v2, v1

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v13, v1, v11

    mul-float v1, v12, v10

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v4, v13, v3

    add-float/2addr v1, v4

    sub-float v4, p2, v1

    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v4, v14

    .line 1371
    invoke-virtual {v0}, Lru/stalker/anomaly/WarHud;->getHeight()I

    move-result v4

    int-to-float v4, v4

    .line 1375
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v6, v4

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v7, v4

    const v8, 0x3f5c28f6    # 0.86f

    mul-float/2addr v8, v4

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v16, v16, v4

    const v17, 0x3ecccccd    # 0.4f

    mul-float v17, v17, v4

    move/from16 p4, v3

    const/4 v3, 0x6

    move/from16 p5, v10

    .line 1376
    new-array v10, v3, [F

    move/from16 v18, v11

    const/4 v11, 0x0

    aput p3, v10, v11

    aput v6, v10, v9

    const/4 v6, 0x2

    aput v7, v10, v6

    const/4 v6, 0x3

    aput v8, v10, v6

    const/4 v6, 0x4

    aput v16, v10, v6

    const/4 v6, 0x5

    aput v17, v10, v6

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    move v8, v7

    move v6, v11

    move/from16 v17, v14

    move/from16 v7, p3

    :goto_1
    if-ge v6, v3, :cond_6

    aget v19, v10, v6

    .line 1377
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    div-float v21, v2, v17

    sub-float v22, v19, v21

    const/high16 v23, 0x41b00000    # 22.0f

    iget v11, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v11, v11, v23

    sub-float v11, v22, v11

    add-float v9, v15, v1

    const/16 p3, 0x0

    add-float v14, v19, v21

    invoke-virtual {v3, v15, v11, v9, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1378
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    iget v11, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v11, v11, p4

    add-float/2addr v9, v11

    cmpg-float v3, v3, v9

    if-ltz v3, :cond_5

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget v9, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v9, v9, v17

    sub-float v9, v4, v9

    cmpl-float v3, v3, v9

    if-lez v3, :cond_1

    goto :goto_3

    .line 1380
    :cond_1
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move/from16 v9, p3

    :cond_2
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/RectF;

    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v5, v14, v11}, Landroid/graphics/RectF;->setIntersect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v11

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v14

    mul-float/2addr v11, v14

    add-float/2addr v9, v11

    goto :goto_2

    :cond_3
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v8, v3

    cmpg-float v3, v9, v3

    if-gez v3, :cond_4

    move v8, v9

    move/from16 v7, v19

    :cond_4
    cmpg-float v3, v9, p3

    if-gtz v3, :cond_5

    goto :goto_4

    :cond_5
    :goto_3
    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x6

    const/4 v9, 0x1

    const/4 v11, 0x0

    goto :goto_1

    :cond_6
    const/16 p3, 0x0

    :goto_4
    move v9, v7

    div-float v3, p2, v17

    div-float v10, v2, v17

    sub-float v11, v9, v10

    .line 1385
    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v2, v1, v18

    sub-float v4, v11, v2

    const/high16 v2, 0x41300000    # 11.0f

    mul-float v5, v1, v2

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "\u0421\u041d\u0410\u0420\u042f\u0416\u0415\u041d\u0418\u0415 \u00b7 \u043d\u0430 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0435 \u043f\u043e\u044f\u0432\u043b\u0435\u043d\u0438\u0435"

    const v6, -0x716b65

    move-object/from16 v1, p1

    const/4 v14, 0x5

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v14, :cond_12

    int-to-float v3, v2

    add-float v4, v12, v13

    mul-float/2addr v3, v4

    add-float/2addr v3, v15

    .line 1388
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->kitRect:[Landroid/graphics/RectF;

    aget-object v4, v4, v2

    add-float v5, v3, v12

    add-float v7, v9, v10

    invoke-virtual {v4, v3, v11, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1389
    iget v4, v0, Lru/stalker/anomaly/WarHud;->kit:I

    if-ne v2, v4, :cond_7

    const/4 v8, 0x1

    goto :goto_6

    :cond_7
    const/4 v8, 0x0

    .line 1390
    :goto_6
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1391
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_8

    const v5, -0xfe9dfd8

    goto :goto_7

    :cond_8
    const v5, -0x3ff5f2ef

    :goto_7
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1392
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->kitRect:[Landroid/graphics/RectF;

    aget-object v4, v4, v2

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v6, v5, p5

    mul-float v5, v5, p5

    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v5, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1393
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1394
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    if-eqz v8, :cond_9

    mul-float v5, v5, v17

    :cond_9
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1395
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_a

    iget v5, v0, Lru/stalker/anomaly/WarHud;->accent:I

    goto :goto_8

    :cond_a
    const v5, 0x40ffffff    # 7.9999995f

    :goto_8
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v8, :cond_b

    .line 1396
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v5, v18

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    move/from16 v14, p3

    invoke-virtual {v4, v5, v14, v14, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    goto :goto_9

    :cond_b
    move/from16 v14, p3

    .line 1397
    :goto_9
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->kitRect:[Landroid/graphics/RectF;

    aget-object v4, v4, v2

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v6, v5, p5

    mul-float v5, v5, p5

    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v5, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1398
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->clearShadowLayer()V

    div-float v4, v12, v17

    add-float/2addr v3, v4

    if-eqz p6, :cond_c

    const/16 v4, 0xe

    goto :goto_a

    :cond_c
    const/16 v4, 0x12

    :goto_a
    int-to-float v4, v4

    .line 1399
    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v4, v5

    add-float/2addr v4, v11

    if-eqz p6, :cond_d

    mul-float v5, v5, v18

    goto :goto_b

    :cond_d
    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v5, v6

    :goto_b
    const v14, -0x121724

    if-eqz v8, :cond_e

    iget v6, v0, Lru/stalker/anomaly/WarHud;->accent:I

    goto :goto_c

    :cond_e
    move v6, v14

    :goto_c
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/WarHud;->kitIcon(Landroid/graphics/Canvas;IFFFI)V

    move/from16 v19, v2

    .line 1400
    sget-object v1, Lru/stalker/anomaly/WarHud;->KIT_NAME:[Ljava/lang/String;

    aget-object v1, v1, v19

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41400000    # 12.0f

    mul-float v5, v2, v4

    const/high16 v20, 0x40c00000    # 6.0f

    mul-float v2, v2, v20

    sub-float v2, v12, v2

    const/4 v6, 0x1

    invoke-direct {v0, v1, v5, v6, v2}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    if-eqz p6, :cond_f

    const/16 v1, 0x8

    goto :goto_d

    :cond_f
    const/16 v1, 0x14

    :goto_d
    int-to-float v1, v1

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v5

    sub-float v1, v7, v1

    mul-float/2addr v5, v4

    if-eqz v8, :cond_10

    goto :goto_e

    :cond_10
    const v14, -0x716b65

    :goto_e
    move v4, v7

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move/from16 v22, v6

    move v6, v14

    move v14, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    if-nez p6, :cond_11

    .line 1403
    sget-object v1, Lru/stalker/anomaly/WarHud;->KIT_ABOUT:[Ljava/lang/String;

    aget-object v1, v1, v19

    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41100000    # 9.0f

    mul-float v5, v2, v4

    mul-float v2, v2, v20

    sub-float v2, v12, v2

    const/4 v6, 0x0

    invoke-direct {v0, v1, v5, v6, v2}, Lru/stalker/anomaly/WarHud;->fit(Ljava/lang/String;FZF)Ljava/lang/String;

    move-result-object v2

    iget v1, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v5, v1

    sub-float v7, v14, v5

    mul-float v5, v1, v4

    move v4, v7

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move/from16 v24, v6

    const v6, -0x716b65

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    goto :goto_f

    :cond_11
    const/16 v24, 0x0

    :goto_f
    add-int/lit8 v2, v19, 0x1

    const/16 p3, 0x0

    const/4 v14, 0x5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_5

    :cond_12
    return-void
.end method

.method private drawOutside(Landroid/graphics/Canvas;FFJ)V
    .locals 11

    move-wide v1, p4

    long-to-double v1, v1

    const-wide/high16 v3, 0x4064000000000000L    # 160.0

    div-double/2addr v1, v3

    .line 1294
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v2

    const v2, 0x3f0ccccd    # 0.55f

    add-float/2addr v1, v2

    .line 1295
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1296
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RadialGradient;

    const/high16 v4, 0x40000000    # 2.0f

    move v5, v4

    div-float v4, p2, v5

    div-float v5, p3, v5

    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v6, v7

    const v7, -0x3f00d5f0

    invoke-static {v7, v1}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v1

    const/4 v7, 0x0

    filled-new-array {v7, v7, v1}, [I

    move-result-object v7

    const/4 v1, 0x3

    new-array v8, v1, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v7, 0x0

    .line 1298
    iget-object v10, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v6, 0x0

    move-object v5, p1

    move v8, p2

    move v9, p3

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1299
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, p3

    const/high16 v2, 0x41d00000    # 26.0f

    .line 1301
    iget v3, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v3, v2

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const-string v2, "\u0412\u041d\u0415 \u041a\u041e\u041b\u042c\u0426\u0410"

    const v6, -0x95d4

    move-object v0, p0

    move v3, v4

    move v4, v1

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1302
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v2, p0, Lru/stalker/anomaly/WarHud;->outLeftMs:I

    int-to-float v2, v2

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v5, "%.1f"

    invoke-static {v1, v5, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lru/stalker/anomaly/WarHud;->edge:F

    neg-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0433\u0438\u0431\u0435\u043b\u044c \u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0441 \u00b7 \u043a \u0446\u0435\u043d\u0442\u0440\u0443 "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u043c"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x41b00000    # 22.0f

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v5, v1

    const/4 v7, 0x0

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const v6, -0x121724

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawPips(Landroid/graphics/Canvas;FFFIIZ)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p6

    const/4 v5, 0x1

    .line 778
    iget v6, v0, Lru/stalker/anomaly/WarHud;->target:I

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->score:[I

    aget v6, v6, p5

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/16 v7, 0x9

    const v8, 0x40ffffff    # 7.9999995f

    const/4 v9, 0x0

    const/high16 v10, 0x40800000    # 4.0f

    if-gt v5, v7, :cond_4

    .line 780
    iget v7, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v11, 0x41800000    # 16.0f

    mul-float/2addr v11, v7

    add-int/lit8 v12, v5, -0x1

    mul-int/lit8 v12, v12, 0x3

    int-to-float v12, v12

    mul-float/2addr v12, v7

    sub-float v7, v3, v12

    int-to-float v12, v5

    div-float/2addr v7, v12

    invoke-static {v11, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    iget v11, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v11, v10

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v5, :cond_3

    if-eqz p7, :cond_0

    int-to-float v13, v12

    const/high16 v14, 0x40400000    # 3.0f

    .line 782
    iget v15, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v15, v14

    add-float/2addr v15, v7

    mul-float/2addr v13, v15

    add-float v13, p2, v13

    goto :goto_1

    :cond_0
    add-float v13, p2, v3

    add-int/lit8 v14, v12, 0x1

    int-to-float v14, v14

    mul-float/2addr v14, v7

    sub-float/2addr v13, v14

    mul-int/lit8 v14, v12, 0x3

    int-to-float v14, v14

    iget v15, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v14, v15

    sub-float/2addr v13, v14

    .line 783
    :goto_1
    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    add-float v15, v13, v7

    move/from16 p5, v10

    add-float v10, v2, v11

    invoke-virtual {v14, v13, v2, v15, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 784
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 785
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    if-ge v12, v6, :cond_1

    move v13, v4

    goto :goto_2

    :cond_1
    move v13, v8

    :goto_2
    invoke-virtual {v10, v13}, Landroid/graphics/Paint;->setColor(I)V

    if-ge v12, v6, :cond_2

    .line 786
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v13, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v13, v13, p5

    invoke-virtual {v10, v13, v9, v9, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 787
    :cond_2
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v13, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v13}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 788
    iget-object v10, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v10}, Landroid/graphics/Paint;->clearShadowLayer()V

    add-int/lit8 v12, v12, 0x1

    move/from16 v10, p5

    goto :goto_0

    :cond_3
    return-void

    :cond_4
    move/from16 p5, v10

    const/high16 v7, 0x430c0000    # 140.0f

    .line 791
    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v10, v7

    invoke-static {v3, v10}, Ljava/lang/Math;->min(FF)F

    move-result v7

    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v10, v10, p5

    if-eqz p7, :cond_5

    move/from16 v3, p2

    goto :goto_3

    :cond_5
    add-float v3, p2, v3

    sub-float/2addr v3, v7

    .line 793
    :goto_3
    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    add-float v12, v3, v7

    add-float/2addr v10, v2

    invoke-virtual {v11, v3, v2, v12, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 794
    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v13, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 795
    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 796
    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v11}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    int-to-float v6, v6

    mul-float/2addr v7, v6

    int-to-float v5, v5

    div-float/2addr v7, v5

    .line 798
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    if-eqz p7, :cond_6

    move v6, v3

    goto :goto_4

    :cond_6
    sub-float v6, v12, v7

    :goto_4
    if-eqz p7, :cond_7

    add-float v12, v3, v7

    :cond_7
    invoke-virtual {v5, v6, v2, v12, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 799
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 800
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v3, v3, p5

    invoke-virtual {v2, v3, v9, v9, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 801
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 802
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    return-void
.end method

.method private drawRadar(Landroid/graphics/Canvas;FFJ)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 1091
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x42400000    # 48.0f

    mul-float v9, v4, v5

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v4, v5

    add-float/2addr v4, v9

    .line 1093
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    iget v7, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v8, 0x41f00000    # 30.0f

    mul-float/2addr v8, v7

    add-float/2addr v6, v8

    add-float/2addr v6, v9

    mul-float v8, v7, v5

    add-float/2addr v8, v9

    mul-float v10, v7, v5

    sub-float v10, v2, v10

    sub-float/2addr v10, v9

    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v11, v2

    const v12, 0x3f428f5c    # 0.76f

    mul-float/2addr v12, v2

    mul-float v13, v7, v5

    const v14, 0x404ccccd    # 3.2f

    mul-float/2addr v14, v9

    add-float/2addr v13, v14

    mul-float/2addr v7, v5

    sub-float v7, v2, v7

    sub-float/2addr v7, v14

    const/4 v14, 0x6

    .line 1094
    new-array v15, v14, [F

    const/16 v16, 0x0

    aput v8, v15, v16

    const/16 v17, 0x1

    aput v10, v15, v17

    const/4 v8, 0x2

    aput v11, v15, v8

    const/16 v18, 0x3

    aput v12, v15, v18

    const/16 v19, 0x4

    aput v13, v15, v19

    const/4 v13, 0x5

    aput v7, v15, v13

    .line 1095
    iget-object v7, v0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v11, 0x41900000    # 18.0f

    mul-float/2addr v11, v10

    add-float/2addr v7, v11

    add-float/2addr v7, v9

    const v11, 0x3eb851ec    # 0.36f

    mul-float/2addr v11, v3

    const/high16 v20, 0x3f000000    # 0.5f

    mul-float v12, v3, v20

    const v21, 0x3f23d70a    # 0.64f

    mul-float v21, v21, v3

    mul-float/2addr v10, v5

    add-float/2addr v10, v9

    new-array v5, v13, [F

    aput v7, v5, v16

    aput v11, v5, v17

    aput v12, v5, v8

    aput v21, v5, v18

    aput v10, v5, v19

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    move v10, v7

    move v7, v4

    move v4, v10

    move/from16 v10, v16

    :goto_0
    const/high16 v21, 0x40800000    # 4.0f

    if-ge v10, v13, :cond_3

    .line 1096
    aget v11, v5, v10

    move/from16 v12, v16

    :goto_1
    if-ge v12, v14, :cond_2

    .line 1097
    aget v22, v15, v12

    .line 1098
    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    sub-float v13, v22, v9

    sub-float v14, v11, v9

    move/from16 v24, v4

    add-float v4, v22, v9

    move-object/from16 v25, v5

    add-float v5, v11, v9

    invoke-virtual {v8, v13, v14, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1099
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v5, v21

    cmpg-float v4, v4, v5

    if-ltz v4, :cond_1

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v5, v21

    sub-float v5, v3, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_0

    goto :goto_2

    .line 1100
    :cond_0
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    invoke-direct {v0, v4, v2, v3}, Lru/stalker/anomaly/WarHud;->coverOf(Landroid/graphics/RectF;FF)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v5, v24, v5

    cmpg-float v5, v4, v5

    if-gez v5, :cond_1

    move v6, v11

    move/from16 v7, v22

    goto :goto_3

    :cond_1
    :goto_2
    move/from16 v4, v24

    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, v25

    const/4 v8, 0x2

    const/4 v13, 0x5

    const/4 v14, 0x6

    goto :goto_1

    :cond_2
    move/from16 v24, v4

    move-object/from16 v25, v5

    add-int/lit8 v10, v10, 0x1

    const/4 v8, 0x2

    const/4 v13, 0x5

    const/4 v14, 0x6

    goto :goto_0

    .line 1103
    :cond_3
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    sub-float v3, v7, v9

    sub-float v13, v6, v9

    add-float v4, v7, v9

    add-float v14, v6, v9

    invoke-virtual {v2, v3, v13, v4, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1104
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    new-instance v5, Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->radar:Landroid/graphics/RectF;

    invoke-direct {v5, v8}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1105
    const-string v2, "koltso"

    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-boolean v2, v0, Lru/stalker/anomaly/WarHud;->haveRing:Z

    if-eqz v2, :cond_4

    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcR:F

    const v5, 0x3f933333    # 1.15f

    mul-float/2addr v2, v5

    iget v5, v0, Lru/stalker/anomaly/WarHud;->rcX:F

    float-to-double v10, v5

    iget v5, v0, Lru/stalker/anomaly/WarHud;->rcY:F

    move/from16 p3, v2

    move/from16 p2, v3

    float-to-double v2, v5

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v2, v2, v20

    add-float v2, p3, v2

    const/high16 v3, 0x43820000    # 260.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x42a00000    # 80.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_4

    :cond_4
    move/from16 p2, v3

    const/high16 v2, 0x42dc0000    # 110.0f

    :goto_4
    div-float v15, v9, v2

    .line 1107
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1108
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v3, v6

    new-instance v6, Landroid/graphics/RadialGradient;

    const v11, -0x1ff9f7f7

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v10, -0x1fefe7e0

    move v8, v3

    const/16 v23, 0x2

    invoke-direct/range {v6 .. v12}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1109
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v9, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1110
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1111
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 1112
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1113
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v7, v3, v9, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 1114
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1116
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1117
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1118
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v5, 0x22ffffff

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v2, v9, v20

    .line 1119
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1120
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v5, v3

    move/from16 v2, p2

    move/from16 v10, v23

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v11, v2

    move v12, v3

    .line 1121
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v1, v4

    move v4, v7

    move v2, v7

    move v3, v13

    move v5, v14

    move v7, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v13, v2

    const-wide/16 v1, 0xbb8

    .line 1122
    rem-long v1, p4, v1

    long-to-float v1, v1

    const v2, 0x453b8000    # 3000.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v1, v2

    .line 1123
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1124
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->accent:I

    const v6, 0x3df5c28f    # 0.12f

    invoke-static {v4, v6}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1125
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    invoke-virtual {v2, v11, v3, v7, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1126
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const/high16 v3, 0x42200000    # 40.0f

    sub-float v3, v1, v3

    const/4 v5, 0x1

    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x42200000    # 40.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 1128
    iget-boolean v2, v0, Lru/stalker/anomaly/WarHud;->haveRing:Z

    const/high16 v11, 0x40400000    # 3.0f

    const/high16 v14, 0x40000000    # 2.0f

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcR:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_5

    .line 1129
    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcX:F

    mul-float/2addr v2, v15

    add-float v7, v13, v2

    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcY:F

    mul-float/2addr v2, v15

    sub-float v6, v12, v2

    .line 1130
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1131
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v4, v14

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1132
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v4, -0x95d4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1133
    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcR:F

    mul-float/2addr v2, v15

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v6, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1134
    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcNext:F

    iget v4, v0, Lru/stalker/anomaly/WarHud;->rcR:F

    cmpg-float v2, v2, v4

    if-gez v2, :cond_5

    .line 1135
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1136
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v4, -0x33000001    # -1.3421772E8f

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1137
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/DashPathEffect;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v20, v5, v21

    mul-float/2addr v5, v11

    move/from16 p2, v11

    new-array v11, v10, [F

    aput v20, v11, v16

    aput v5, v11, v17

    invoke-direct {v4, v11, v3}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const/high16 v2, 0x3fc00000    # 1.5f

    .line 1138
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v4, v2

    iget v2, v0, Lru/stalker/anomaly/WarHud;->rcNext:F

    mul-float/2addr v2, v15

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v6, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1139
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto :goto_5

    :cond_5
    move/from16 p2, v11

    :goto_5
    move/from16 v11, v16

    .line 1143
    :goto_6
    iget v2, v0, Lru/stalker/anomaly/WarHud;->nRad:I

    if-ge v11, v2, :cond_13

    .line 1144
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->radKind:[Ljava/lang/String;

    aget-object v2, v2, v11

    .line 1145
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->radX:[F

    aget v5, v5, v11

    mul-float/2addr v5, v15

    add-float v7, v13, v5

    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->radY:[F

    aget v5, v5, v11

    mul-float/2addr v5, v15

    sub-float v6, v12, v5

    sub-float v5, v7, v13

    sub-float v8, v6, v12

    const/high16 v20, 0x40a00000    # 5.0f

    float-to-double v3, v5

    move/from16 v22, v11

    float-to-double v10, v8

    .line 1146
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    double-to-float v3, v3

    .line 1147
    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v10, v4, v20

    sub-float v10, v9, v10

    cmpl-float v10, v3, v10

    if-lez v10, :cond_6

    div-float/2addr v5, v3

    mul-float v6, v4, v20

    sub-float v6, v9, v6

    mul-float/2addr v5, v6

    add-float v7, v13, v5

    div-float/2addr v8, v3

    mul-float v4, v4, v20

    sub-float v3, v9, v4

    mul-float/2addr v8, v3

    add-float v6, v12, v8

    :cond_6
    move v4, v6

    move v3, v7

    .line 1152
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1153
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const-string v6, "te"

    const-string v7, "hc"

    const-string v8, "h"

    const-string v10, "b"

    const/4 v11, -0x1

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_7

    :sswitch_0
    const-string v5, "ts"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_7

    :cond_7
    const/4 v5, 0x7

    move v11, v5

    goto :goto_7

    :sswitch_1
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_7

    :cond_8
    const/4 v11, 0x6

    goto :goto_7

    :sswitch_2
    const-string v5, "hx"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    goto :goto_7

    :cond_9
    const/4 v11, 0x5

    goto :goto_7

    :sswitch_3
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto :goto_7

    :cond_a
    move/from16 v11, v19

    goto :goto_7

    :sswitch_4
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    goto :goto_7

    :cond_b
    move/from16 v11, v18

    goto :goto_7

    :sswitch_5
    const-string v5, "e"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_7

    :cond_c
    const/4 v11, 0x2

    goto :goto_7

    :sswitch_6
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_7

    :cond_d
    move/from16 v11, v17

    goto :goto_7

    :sswitch_7
    const-string v5, "a"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto :goto_7

    :cond_e
    move/from16 v11, v16

    :goto_7
    const v5, -0xb02974

    packed-switch v11, :pswitch_data_0

    :goto_8
    const/4 v11, 0x0

    goto/16 :goto_c

    .line 1175
    :pswitch_0
    iget-object v7, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    const v5, -0xb6ec0

    :cond_f
    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1176
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v6, v5, v14

    sub-float v6, v3, v6

    mul-float v11, v5, p2

    sub-float v7, v4, v11

    mul-float v8, v5, v14

    add-float/2addr v3, v8

    mul-float v5, v5, p2

    add-float/2addr v4, v5

    invoke-virtual {v2, v6, v7, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1177
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_8

    .line 1169
    :pswitch_1
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    const v5, -0xc0192e

    :goto_9
    move v6, v5

    goto :goto_a

    :cond_10
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_9

    :cond_11
    const v5, -0xaeb9

    goto :goto_9

    .line 1170
    :goto_a
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v5, v2, v20

    const/4 v2, 0x2

    move-wide/from16 v7, p4

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    goto :goto_c

    :pswitch_2
    const/4 v11, 0x0

    .line 1160
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_b

    :cond_12
    const v5, -0xaeb9

    :goto_b
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1161
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float v6, v5, v21

    sub-float v6, v3, v6

    mul-float v7, v5, v21

    sub-float v7, v4, v7

    mul-float v8, v5, v21

    add-float/2addr v3, v8

    mul-float v5, v5, v21

    add-float/2addr v4, v5

    invoke-virtual {v2, v6, v7, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1162
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1163
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v3, 0x3fcccccd    # 1.6f

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1164
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_c

    :pswitch_3
    const/4 v11, 0x0

    .line 1155
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const v2, 0x40266666    # 2.6f

    .line 1156
    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v2

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :goto_c
    add-int/lit8 v2, v22, 0x1

    move v3, v11

    const/4 v10, 0x2

    move v11, v2

    goto/16 :goto_6

    :cond_13
    move v11, v3

    const/high16 v20, 0x40a00000    # 5.0f

    .line 1181
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 1183
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1184
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v3, v4

    sub-float v6, v12, v3

    invoke-virtual {v2, v13, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1185
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x40900000    # 4.5f

    mul-float v6, v3, v5

    add-float v7, v13, v6

    mul-float v3, v3, v20

    add-float v6, v12, v3

    invoke-virtual {v2, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1186
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    const/high16 v3, 0x40200000    # 2.5f

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v6, v3

    add-float/2addr v6, v12

    invoke-virtual {v2, v13, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1187
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v3

    sub-float v7, v13, v5

    mul-float v3, v3, v20

    add-float v6, v12, v3

    invoke-virtual {v2, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1188
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 1189
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1190
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v3, -0x121724

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1191
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1192
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1193
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v3, 0x3fb33333    # 1.4f

    iget v5, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v3

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1194
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/WarHud;->accent:I

    const v5, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v5}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1195
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v3, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v4

    iget v4, v0, Lru/stalker/anomaly/WarHud;->accent:I

    invoke-virtual {v2, v3, v11, v11, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 1196
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v12, v9, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1197
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 1198
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x61 -> :sswitch_7
        0x62 -> :sswitch_6
        0x65 -> :sswitch_5
        0x68 -> :sswitch_4
        0xcfb -> :sswitch_3
        0xd10 -> :sswitch_2
        0xe71 -> :sswitch_1
        0xe7f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private drawTags(Landroid/graphics/Canvas;FFJ)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    move v9, v2

    .line 1063
    :goto_0
    iget v2, v0, Lru/stalker/anomaly/WarHud;->nTags:I

    if-ge v9, v2, :cond_6

    .line 1064
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->tagVis:[Z

    aget-boolean v2, v2, v9

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 1065
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->tagX:[F

    aget v2, v2, v9

    mul-float v3, v2, p2

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->tagY:[F

    aget v2, v2, v9

    mul-float v12, v2, p3

    const/4 v2, 0x0

    cmpg-float v4, v3, v2

    if-ltz v4, :cond_5

    cmpl-float v4, v3, p2

    if-gtz v4, :cond_5

    cmpg-float v2, v12, v2

    if-ltz v2, :cond_5

    cmpl-float v2, v12, p3

    if-lez v2, :cond_1

    goto/16 :goto_4

    .line 1067
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->tagTeam:[I

    aget v2, v2, v9

    invoke-direct {v0, v2}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v17

    if-nez v17, :cond_2

    const v2, -0xb6ec0

    goto :goto_1

    :cond_2
    const v2, -0xb02974

    :goto_1
    move v6, v2

    .line 1069
    iget v2, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v4, v2

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v7, v2, v5

    mul-float/2addr v2, v5

    const/high16 v5, 0x41c80000    # 25.0f

    mul-float/2addr v2, v5

    iget-object v8, v0, Lru/stalker/anomaly/WarHud;->tagD:[F

    aget v8, v8, v9

    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v2, v5

    invoke-static {v7, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 1070
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1071
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    const v4, 0x4019999a    # 2.4f

    mul-float v13, v5, v4

    const v4, 0x3ecccccd    # 0.4f

    invoke-static {v6, v4}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v14

    const/4 v15, 0x0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v11, v3

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1072
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v12, v13, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1073
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v2, 0x3

    move-wide/from16 v7, p4

    move v4, v12

    .line 1074
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->icon(Landroid/graphics/Canvas;IFFFIJ)V

    move v10, v5

    .line 1075
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->tagD:[F

    aget v1, v1, v9

    const/high16 v2, 0x420c0000    # 35.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_4

    if-nez v17, :cond_3

    .line 1076
    const-string v1, "+1"

    goto :goto_2

    :cond_3
    const-string v1, "\u0421\u041f\u0410\u0421\u0422\u0418"

    :goto_2
    move-object v2, v1

    sub-float v1, v12, v10

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v5, 0x40a00000    # 5.0f

    mul-float/2addr v5, v4

    sub-float/2addr v1, v5

    const/high16 v5, 0x41280000    # 10.5f

    mul-float/2addr v5, v4

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move v4, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    goto :goto_3

    :cond_4
    move-object/from16 v1, p1

    .line 1078
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->tagLeft:[I

    aget v2, v2, v9

    const/4 v4, 0x5

    if-gt v2, v4, :cond_5

    const-wide/16 v4, 0xfa

    div-long v4, p4, v4

    const-wide/16 v7, 0x2

    rem-long/2addr v4, v7

    const-wide/16 v7, 0x0

    cmp-long v2, v4, v7

    if-nez v2, :cond_5

    .line 1079
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1080
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/WarHud;->dp:F

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1081
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v4, 0x3f4ccccd    # 0.8f

    invoke-static {v6, v4}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float v5, v10, v2

    .line 1082
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v12, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1083
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_5
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private drawWall(Landroid/graphics/Canvas;FFJ)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p4

    .line 959
    iget v4, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    const/4 v7, 0x3

    if-lt v4, v7, :cond_d

    iget v4, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-eq v4, v7, :cond_d

    const/4 v5, 0x4

    if-ne v4, v5, :cond_0

    goto/16 :goto_8

    .line 960
    :cond_0
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 961
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 963
    :goto_0
    iget v8, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    const/high16 v9, 0x40800000    # 4.0f

    if-ge v5, v8, :cond_5

    add-int/lit8 v10, v5, 0x1

    .line 964
    rem-int v8, v10, v8

    .line 965
    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->wallVis:[Z

    aget-boolean v12, v11, v5

    if-eqz v12, :cond_3

    aget-boolean v11, v11, v8

    if-nez v11, :cond_1

    goto :goto_1

    .line 966
    :cond_1
    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->wall:[F

    mul-int/lit8 v5, v5, 0x4

    aget v12, v11, v5

    mul-float v12, v12, p2

    add-int/lit8 v13, v5, 0x1

    aget v13, v11, v13

    mul-float v13, v13, p3

    add-int/lit8 v14, v5, 0x2

    aget v14, v11, v14

    mul-float v14, v14, p2

    add-int/2addr v5, v7

    aget v5, v11, v5

    mul-float v5, v5, p3

    mul-int/lit8 v8, v8, 0x4

    .line 967
    aget v15, v11, v8

    mul-float v15, v15, p2

    add-int/lit8 v16, v8, 0x1

    aget v16, v11, v16

    mul-float v4, v16, p3

    add-int/lit8 v16, v8, 0x2

    aget v16, v11, v16

    move/from16 v18, v7

    mul-float v7, v16, p2

    add-int/lit8 v8, v8, 0x3

    aget v8, v11, v8

    mul-float v8, v8, p3

    sub-float v11, v15, v12

    .line 969
    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    const/high16 v16, 0x3fc00000    # 1.5f

    mul-float v16, v16, p2

    cmpl-float v11, v11, v16

    if-gtz v11, :cond_4

    sub-float v11, v13, v5

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v11

    mul-float v9, v9, p3

    cmpl-float v9, v11, v9

    if-lez v9, :cond_2

    goto :goto_2

    .line 970
    :cond_2
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v9, v12, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 971
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v9, v15, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 972
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v9, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 973
    iget-object v7, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v7, v14, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 974
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 975
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v5, v12, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 976
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v5, v15, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    move/from16 v18, v7

    :cond_4
    :goto_2
    move v5, v10

    move/from16 v7, v18

    goto/16 :goto_0

    :cond_5
    move/from16 v18, v7

    if-nez v6, :cond_6

    goto/16 :goto_8

    :cond_6
    long-to-double v7, v2

    const-wide v4, 0x4072c00000000000L    # 300.0

    div-double v4, v7, v4

    .line 980
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f400000    # 0.75f

    add-float/2addr v4, v5

    const/4 v5, 0x0

    move v10, v5

    const/4 v6, 0x0

    .line 984
    :goto_3
    iget v11, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    if-ge v6, v11, :cond_8

    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->wallVis:[Z

    aget-boolean v11, v11, v6

    if-eqz v11, :cond_7

    iget-object v11, v0, Lru/stalker/anomaly/WarHud;->wall:[F

    mul-int/lit8 v12, v6, 0x4

    add-int/lit8 v13, v12, 0x1

    aget v13, v11, v13

    add-int/lit8 v12, v12, 0x3

    aget v11, v11, v12

    sub-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v11

    mul-float v11, v11, p3

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_8
    div-float v10, v10, p3

    const v11, 0x3eb33333    # 0.35f

    sub-float/2addr v10, v11

    const/high16 v6, 0x3f000000    # 0.5f

    div-float/2addr v10, v6

    const/high16 v6, 0x3f800000    # 1.0f

    .line 985
    invoke-static {v6, v10}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const v10, 0x3ca3d70a    # 0.02f

    cmpl-float v12, v6, v10

    const v13, 0x3e99999a    # 0.3f

    if-lez v12, :cond_9

    .line 987
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const v12, 0x3eae147b    # 0.34f

    mul-float v12, v12, p2

    mul-float v14, p3, v13

    const v15, 0x3f28f5c3    # 0.66f

    mul-float v15, v15, p2

    const v16, 0x3f333333    # 0.7f

    move/from16 v17, v9

    mul-float v9, p3, v16

    .line 988
    invoke-virtual {v1, v12, v14, v15, v9}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 990
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 991
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v12, 0x3cff4a1c

    mul-float v14, v4, v6

    invoke-static {v12, v14}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v12

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 992
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->path:Landroid/graphics/Path;

    iget-object v12, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v12}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 993
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_4

    :cond_9
    move/from16 v17, v9

    .line 995
    :goto_4
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 996
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v12, 0x40400000    # 3.0f

    iget v14, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v14, v12

    invoke-virtual {v9, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 997
    iget-object v9, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/16 v12, -0x6bc4

    invoke-static {v12, v4}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 998
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v9, 0x41200000    # 10.0f

    iget v12, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v12, v9

    const v9, -0x95d4

    invoke-virtual {v4, v12, v5, v5, v9}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 999
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1000
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->clearShadowLayer()V

    cmpg-float v4, v6, v10

    if-gtz v4, :cond_a

    .line 1002
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    .line 1003
    :cond_a
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v5, 0x3f99999a    # 1.2f

    iget v6, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const-wide/16 v4, 0x5a

    .line 1004
    div-long/2addr v2, v4

    const-wide/16 v4, 0x4

    rem-long/2addr v2, v4

    long-to-int v2, v2

    move v9, v2

    .line 1005
    :goto_5
    iget v2, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    if-ge v9, v2, :cond_d

    .line 1006
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->wallVis:[Z

    aget-boolean v2, v2, v9

    if-nez v2, :cond_b

    :goto_6
    move v10, v11

    goto :goto_7

    .line 1007
    :cond_b
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->wall:[F

    mul-int/lit8 v3, v9, 0x4

    aget v4, v2, v3

    mul-float v4, v4, p2

    add-int/lit8 v5, v3, 0x1

    aget v5, v2, v5

    mul-float v5, v5, p3

    add-int/lit8 v6, v3, 0x2

    aget v6, v2, v6

    mul-float v6, v6, p2

    add-int/lit8 v3, v3, 0x3

    aget v2, v2, v3

    mul-float v2, v2, p3

    sub-float v3, v5, v2

    .line 1008
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    mul-float v10, p3, v17

    cmpl-float v3, v3, v10

    if-lez v3, :cond_c

    goto :goto_6

    .line 1009
    :cond_c
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const-wide v14, 0x4062c00000000000L    # 150.0

    div-double v14, v7, v14

    move v10, v11

    int-to-double v11, v9

    add-double/2addr v14, v11

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v11, v13

    add-float/2addr v11, v10

    const/16 v12, -0x4f90

    invoke-static {v12, v11}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    move v3, v5

    move v5, v2

    move v2, v4

    move v4, v6

    .line 1010
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_7
    add-int/lit8 v9, v9, 0x4

    move-object/from16 v1, p1

    move v11, v10

    goto :goto_5

    :cond_d
    :goto_8
    return-void
.end method

.method private endVisible()Z
    .locals 4

    .line 548
    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->ended:Z

    if-nez v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/WarHud;->phase:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    :cond_0
    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->endHidden:Z

    if-nez v0, :cond_1

    iget-wide v0, p0, Lru/stalker/anomaly/WarHud;->endAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/WarHud;->endAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x578

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private event([Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    .line 406
    array-length v1, v9

    const-string v10, ""

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    aget-object v1, v9, v2

    goto :goto_0

    :cond_0
    move-object v1, v10

    .line 407
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 408
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x7

    const/4 v7, 0x5

    const/4 v8, 0x6

    const/4 v11, 0x0

    const/4 v12, 0x4

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, -0x1

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v5, "whdeliver"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    :cond_1
    const/16 v15, 0x12

    goto/16 :goto_1

    :sswitch_1
    const-string v5, "wtrophy"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_1

    :cond_2
    const/16 v15, 0x11

    goto/16 :goto_1

    :sswitch_2
    const-string v5, "wsudden"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_1

    :cond_3
    const/16 v15, 0x10

    goto/16 :goto_1

    :sswitch_3
    const-string v5, "wreaper"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_1

    :cond_4
    const/16 v15, 0xf

    goto/16 :goto_1

    :sswitch_4
    const-string v5, "whspawn"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_1

    :cond_5
    const/16 v15, 0xe

    goto/16 :goto_1

    :sswitch_5
    const-string v5, "wclutch"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_1

    :cond_6
    const/16 v15, 0xd

    goto/16 :goto_1

    :sswitch_6
    const-string v5, "wdeny"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_1

    :cond_7
    const/16 v15, 0xc

    goto/16 :goto_1

    :sswitch_7
    const-string v5, "wout"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_1

    :cond_8
    const/16 v15, 0xb

    goto/16 :goto_1

    :sswitch_8
    const-string v5, "wend"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_1

    :cond_9
    const/16 v15, 0xa

    goto/16 :goto_1

    :sswitch_9
    const-string v5, "kill"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_1

    :cond_a
    const/16 v15, 0x9

    goto/16 :goto_1

    :sswitch_a
    const-string v5, "ann"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_1

    :cond_b
    const/16 v15, 0x8

    goto/16 :goto_1

    :sswitch_b
    const-string v5, "wroundwin"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_1

    :cond_c
    move v15, v6

    goto :goto_1

    :sswitch_c
    const-string v5, "wstage"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_1

    :cond_d
    move v15, v8

    goto :goto_1

    :sswitch_d
    const-string v5, "wround"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_1

    :cond_e
    move v15, v7

    goto :goto_1

    :sswitch_e
    const-string v5, "whtake"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_1

    :cond_f
    move v15, v12

    goto :goto_1

    :sswitch_f
    const-string v5, "whdrop"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_1

    :cond_10
    move v15, v13

    goto :goto_1

    :sswitch_10
    const-string v5, "whdown"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_1

    :cond_11
    move v15, v14

    goto :goto_1

    :sswitch_11
    const-string v5, "wfight"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_1

    :cond_12
    move v15, v2

    goto :goto_1

    :sswitch_12
    const-string v5, "whreturn"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_1

    :cond_13
    move v15, v11

    :goto_1
    packed-switch v15, :pswitch_data_0

    goto/16 :goto_11

    .line 479
    :pswitch_0
    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 480
    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v2

    if-eqz v2, :cond_14

    const-string v2, "\u0414\u041e\u0421\u0422\u0410\u0412\u041b\u0415\u041d\u041e!"

    goto :goto_2

    :cond_14
    const-string v2, "\u0412\u0420\u0410\u0413 \u0414\u041e\u0421\u0422\u0410\u0412\u0418\u041b \u0421\u0415\u0420\u0414\u0426\u0415"

    :goto_2
    array-length v3, v9

    if-le v3, v14, :cond_15

    aget-object v10, v9, v14

    :cond_15
    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamName(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 +1 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v1

    const-wide/16 v6, 0xe10

    const-string v8, "heart_deliver"

    const/4 v4, 0x2

    const/4 v5, 0x1

    move-object/from16 v16, v3

    move v3, v1

    move-object v1, v2

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 487
    :pswitch_1
    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 488
    array-length v2, v9

    if-le v2, v14, :cond_16

    aget-object v2, v9, v14

    goto :goto_3

    :cond_16
    move-object v2, v10

    .line 489
    :goto_3
    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    array-length v4, v9

    if-le v4, v12, :cond_17

    aget-object v4, v9, v12

    move-object v5, v4

    goto :goto_4

    :cond_17
    move-object v5, v10

    :goto_4
    sub-int/2addr v13, v1

    invoke-direct {v0, v13}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v6

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    move-object v1, v2

    move v2, v3

    const-string v3, "\u0437\u0430\u0431\u0440\u0430\u043b \u041a\u041f\u041a"

    const v4, -0xb6ec0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->feedLine(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;IZZ)V

    .line 490
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    array-length v1, v9

    if-le v1, v12, :cond_18

    aget-object v10, v9, v12

    :cond_18
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041a\u041f\u041a "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v6, 0x5dc

    const-string v8, "trophy"

    const-string v1, "+1 \u0422\u0420\u041e\u0424\u0415\u0419"

    const v3, -0xb6ec0

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 504
    :pswitch_2
    iput-boolean v2, v0, Lru/stalker/anomaly/WarHud;->sudden:Z

    const/4 v5, 0x1

    const-wide/16 v6, 0x1194

    .line 505
    const-string v1, "\u0417\u041e\u041b\u041e\u0422\u041e\u0415 \u041e\u0427\u041a\u041e"

    const-string v2, "\u0412\u0440\u0435\u043c\u044f \u0432\u044b\u0448\u043b\u043e \u043f\u0440\u0438 \u0440\u0430\u0432\u043d\u043e\u043c \u0441\u0447\u0451\u0442\u0435 \u2014 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0435 \u043e\u0447\u043a\u043e \u0440\u0435\u0448\u0430\u0435\u0442 \u0431\u043e\u0439"

    const/16 v3, -0x5ba6

    const/4 v4, 0x7

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJ)V

    return-void

    .line 501
    :pswitch_3
    array-length v0, v9

    if-le v0, v14, :cond_19

    aget-object v10, v9, v14

    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2014 \u043f\u044f\u0442\u044c \u0442\u0440\u043e\u0444\u0435\u0435\u0432 \u043f\u043e\u0434\u0440\u044f\u0434"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v6, 0xd48

    const-string v8, "reaper"

    const-string v1, "\u0416\u041d\u0415\u0426"

    const v3, -0xb6ec0

    const/4 v4, 0x6

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    :pswitch_4
    const-wide/16 v6, 0xd48

    .line 463
    const-string v8, "heart_spawn"

    const-string v1, "\u0421\u0415\u0420\u0414\u0426\u0415 \u0417\u041e\u041d\u042b \u041f\u0420\u041e\u0411\u0423\u0414\u0418\u041b\u041e\u0421\u042c"

    const-string v2, "\u041e\u043d\u043e \u0432 \u0446\u0435\u043d\u0442\u0440\u0435 \u0430\u0440\u0435\u043d\u044b \u2014 \u0432\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u0435\u0433\u043e \u043f\u0435\u0440\u0432\u044b\u043c\u0438"

    const v3, -0xc0192e

    const/4 v4, 0x2

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 455
    :pswitch_5
    array-length v1, v9

    if-le v1, v14, :cond_1a

    aget-object v10, v9, v14

    :cond_1a
    invoke-static {v9, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 \u043e\u0434\u0438\u043d \u043f\u0440\u043e\u0442\u0438\u0432 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    const-wide/16 v6, 0xed8

    const-string v8, "clutch"

    const-string v1, "\u041a\u0410\u041c\u0415\u041d\u042c"

    const/4 v4, 0x5

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 494
    :pswitch_6
    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 495
    array-length v2, v9

    if-le v2, v14, :cond_1b

    aget-object v2, v9, v14

    goto :goto_5

    :cond_1b
    move-object v2, v10

    .line 496
    :goto_5
    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    array-length v4, v9

    if-le v4, v12, :cond_1c

    aget-object v10, v9, v12

    :cond_1c
    move-object v5, v10

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v6

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    move-object v1, v2

    move v2, v3

    const-string v3, "\u0441\u043f\u0430\u0441 \u041a\u041f\u041a"

    const v4, -0xb02974

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->feedLine(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;IZZ)V

    .line 497
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const-wide/16 v6, 0x5dc

    const-string v8, "deny"

    const-string v1, "\u041a\u041f\u041a \u0421\u041f\u0410\u0421\u0401\u041d"

    const-string v2, "\u0412\u0440\u0430\u0433 \u043d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u0442 \u043e\u0447\u043a\u043e"

    const v3, -0xb02974

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 458
    :pswitch_7
    array-length v1, v9

    if-le v1, v14, :cond_1d

    aget-object v10, v9, v14

    .line 459
    :cond_1d
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->ringOut:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 508
    :pswitch_8
    invoke-static {v9, v14}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/WarHud;->winner:I

    .line 509
    iput-boolean v2, v0, Lru/stalker/anomaly/WarHud;->ended:Z

    .line 510
    iget-wide v1, v0, Lru/stalker/anomaly/WarHud;->endAt:J

    const-wide/16 v5, 0x0

    cmp-long v1, v1, v5

    if-nez v1, :cond_2c

    iput-wide v3, v0, Lru/stalker/anomaly/WarHud;->endAt:J

    return-void

    .line 411
    :pswitch_9
    array-length v1, v9

    if-le v1, v14, :cond_1e

    aget-object v1, v9, v14

    move-object v14, v1

    goto :goto_6

    :cond_1e
    move-object v14, v10

    :goto_6
    array-length v1, v9

    if-le v1, v12, :cond_1f

    aget-object v1, v9, v12

    move-object v5, v1

    goto :goto_7

    :cond_1f
    move-object v5, v10

    :goto_7
    array-length v1, v9

    if-le v1, v8, :cond_20

    aget-object v10, v9, v8

    .line 412
    :cond_20
    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v12

    invoke-static {v9, v7}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 413
    invoke-static {v9, v6}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v6

    if-ne v6, v2, :cond_21

    move v9, v2

    goto :goto_8

    :cond_21
    move v9, v11

    .line 414
    :goto_8
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->ringOut:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    .line 415
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_22

    if-eqz v6, :cond_22

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v3, v6

    const-wide/16 v6, 0x9c4

    cmp-long v3, v3, v6

    if-gez v3, :cond_22

    move v13, v2

    goto :goto_9

    :cond_22
    move v13, v11

    .line 416
    :goto_9
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_25

    if-eqz v13, :cond_23

    .line 417
    const-string v2, "\u043a\u043e\u043b\u044c\u0446\u043e"

    goto :goto_a

    :cond_23
    const-string v2, "\u043f\u043e\u0433\u0438\u0431"

    :goto_a
    move-object v3, v2

    if-eqz v13, :cond_24

    const v2, -0x95d4

    goto :goto_b

    :cond_24
    const v2, -0x716b65

    :goto_b
    move v4, v2

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v6

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->feedLine(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;IZZ)V

    move v7, v9

    move-object v3, v10

    move-object v1, v14

    goto :goto_e

    :cond_25
    move v3, v2

    .line 419
    invoke-direct {v0, v12}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v2

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v6

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    goto :goto_c

    :cond_26
    move v8, v11

    goto :goto_d

    :cond_27
    :goto_c
    move v8, v3

    :goto_d
    const v4, -0x716b65

    move v7, v9

    move-object v3, v10

    move-object v1, v14

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->feedLine(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;IZZ)V

    .line 420
    :goto_e
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 421
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_28

    const/4 v14, 0x0

    goto :goto_f

    :cond_28
    move-object v14, v1

    :goto_f
    iput-object v14, v0, Lru/stalker/anomaly/WarHud;->killedBy:Ljava/lang/String;

    .line 422
    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->killedWith:Ljava/lang/String;

    .line 423
    iput v12, v0, Lru/stalker/anomaly/WarHud;->killedByTeam:I

    .line 424
    iput-boolean v7, v0, Lru/stalker/anomaly/WarHud;->killedHs:Z

    .line 425
    iput-boolean v13, v0, Lru/stalker/anomaly/WarHud;->killedByRing:Z

    return-void

    .line 430
    :pswitch_a
    array-length v1, v9

    if-le v1, v14, :cond_29

    aget-object v1, v9, v14

    goto :goto_10

    :cond_29
    move-object v1, v10

    :goto_10
    array-length v2, v9

    if-le v2, v13, :cond_2a

    aget-object v10, v9, v13

    :cond_2a
    move-object v2, v10

    .line 431
    invoke-static {v9, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    .line 432
    const-string v4, "first"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-direct {v0, v3}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    const/4 v5, 0x0

    const-wide/16 v6, 0xa28

    const-string v1, "\u041f\u0415\u0420\u0412\u0410\u042f \u041a\u0420\u041e\u0412\u042c"

    const/4 v4, 0x4

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJ)V

    return-void

    .line 433
    :cond_2b
    const-string v4, "streak"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-virtual {v1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0421\u0415\u0420\u0418\u042f "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043d\u0435 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v3}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    const/4 v5, 0x0

    const-wide/16 v6, 0xa28

    const/16 v4, 0x8

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJ)V

    :cond_2c
    :goto_11
    return-void

    :pswitch_b
    move v3, v2

    .line 448
    invoke-static {v9, v14}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v0

    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_2d

    if-eqz v0, :cond_2f

    .line 449
    const-string v10, "\u041f\u0440\u043e\u0442\u0438\u0432\u043d\u0438\u043a \u0432\u044b\u0431\u0438\u0442 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e"

    goto :goto_12

    :cond_2d
    if-ne v1, v3, :cond_2e

    const-string v10, "\u041a\u043e\u043b\u044c\u0446\u043e \u0437\u0430\u043a\u0440\u044b\u043b\u043e\u0441\u044c \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u044b\u0436\u0438\u0432\u0448\u0438\u0445"

    goto :goto_12

    :cond_2e
    const-string v10, "\u041f\u043e\u0440\u043e\u0432\u043d\u0443 \u0432\u044b\u0436\u0438\u0432\u0448\u0438\u0445"

    :cond_2f
    :goto_12
    move-object v2, v10

    if-nez v0, :cond_30

    const-wide/16 v6, 0x1068

    .line 450
    const-string v8, "round_draw"

    const-string v1, "\u041d\u0418\u0427\u042c\u042f \u0412 \u0420\u0410\u0423\u041d\u0414\u0415"

    const v3, -0x121724

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    move-object v1, v0

    return-void

    :cond_30
    move-object/from16 v1, p0

    .line 451
    invoke-direct {v1, v0}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v3

    if-eqz v3, :cond_31

    const-string v3, "\u0420\u0410\u0423\u041d\u0414 \u0417\u0410 \u041d\u0410\u041c\u0418"

    goto :goto_13

    :cond_31
    const-string v3, "\u0420\u0410\u0423\u041d\u0414 \u0417\u0410 \u0412\u0420\u0410\u0413\u041e\u041c"

    :goto_13
    invoke-direct {v1, v0}, Lru/stalker/anomaly/WarHud;->teamName(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v4, v3

    invoke-direct {v1, v0}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v3

    invoke-direct {v1, v0}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "round_win"

    goto :goto_14

    :cond_32
    const-string v0, "round_lose"

    :goto_14
    move-object v8, v0

    move-object v1, v4

    const/4 v4, 0x7

    const/4 v5, 0x1

    const-wide/16 v6, 0x1068

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 445
    :pswitch_c
    invoke-static {v9, v14}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0442\u0430\u0434\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0438\u0437 3 \u2014 \u0443\u0445\u043e\u0434\u0438\u0442\u0435 \u043a \u0446\u0435\u043d\u0442\u0440\u0443"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v6, 0xc80

    const-string v8, "ring_stage"

    const-string v1, "\u041a\u041e\u041b\u042c\u0426\u041e \u0421\u0416\u0418\u041c\u0410\u0415\u0422\u0421\u042f"

    const v3, -0x95d4

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 437
    :pswitch_d
    invoke-static {v9, v14}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/WarHud;->round:I

    .line 438
    iput-wide v3, v0, Lru/stalker/anomaly/WarHud;->roundBannerAt:J

    .line 439
    invoke-static {v9, v14}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0420\u0410\u0423\u041d\u0414 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lru/stalker/anomaly/WarHud;->accent:I

    const-wide/16 v6, 0xed8

    const-string v8, "ring_stage"

    const-string v2, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u00b7 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 466
    :pswitch_e
    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 467
    array-length v2, v9

    if-le v2, v14, :cond_33

    aget-object v10, v9, v14

    .line 468
    :cond_33
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    const-string v2, "\u0421\u0415\u0420\u0414\u0426\u0415 \u0423 \u0412\u0410\u0421"

    goto :goto_15

    :cond_34
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0412\u0417\u042f\u041b \u0421\u0415\u0420\u0414\u0426\u0415"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_15
    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->mine(I)Z

    move-result v3

    if-eqz v3, :cond_35

    const-string v3, "\u041f\u0440\u0438\u043a\u0440\u043e\u0439\u0442\u0435 \u2014 \u043d\u0435\u0441\u0438\u0442\u0435 \u043a \u0441\u0432\u043e\u0435\u0439 \u0431\u0430\u0437\u0435"

    goto :goto_16

    :cond_35
    const-string v3, "\u041f\u0435\u0440\u0435\u0445\u0432\u0430\u0442\u0438\u0442\u0435 \u043d\u0435\u0441\u0443\u0449\u0435\u0433\u043e!"

    .line 469
    :goto_16
    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v1

    const-wide/16 v6, 0xaf0

    const-string v8, "heart_take"

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v16, v3

    move v3, v1

    move-object v1, v2

    move-object/from16 v2, v16

    .line 468
    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    :pswitch_f
    const-wide/16 v6, 0xa28

    .line 473
    const-string v8, "heart_drop"

    const-string v1, "\u0421\u0415\u0420\u0414\u0426\u0415 \u041f\u041e\u0422\u0415\u0420\u042f\u041d\u041e"

    const-string v2, "\u041f\u043e\u0434\u043d\u0438\u043c\u0438\u0442\u0435 \u0435\u0433\u043e, \u043f\u043e\u043a\u0430 \u043e\u043d\u043e \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b\u043e\u0441\u044c \u0432 \u0446\u0435\u043d\u0442\u0440"

    const v3, -0xc0192e

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    .line 476
    :pswitch_10
    array-length v1, v9

    if-le v1, v14, :cond_36

    aget-object v1, v9, v14

    goto :goto_17

    :cond_36
    move-object v1, v10

    :goto_17
    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v2

    array-length v3, v9

    if-le v3, v12, :cond_37

    aget-object v10, v9, v12

    :cond_37
    move-object v5, v10

    invoke-static {v9, v13}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    sub-int/2addr v13, v3

    invoke-direct {v0, v13}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v3, "\u0441\u0431\u0438\u043b \u043d\u0435\u0441\u0443\u0449\u0435\u0433\u043e"

    const v4, -0xc0192e

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->feedLine(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;IZZ)V

    return-void

    .line 442
    :pswitch_11
    iget v3, v0, Lru/stalker/anomaly/WarHud;->accent:I

    const/4 v5, 0x1

    const-wide/16 v6, 0x898

    const-string v1, "\u0412 \u0411\u041e\u0419!"

    const-string v2, "\u041a\u043e\u043b\u044c\u0446\u043e \u0441\u043e\u0436\u043c\u0451\u0442\u0441\u044f \u0447\u0435\u0440\u0435\u0437 30 \u0441\u0435\u043a\u0443\u043d\u0434"

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJ)V

    return-void

    :pswitch_12
    const-wide/16 v6, 0x960

    .line 484
    const-string v8, "heart_return"

    const-string v1, "\u0421\u0415\u0420\u0414\u0426\u0415 \u0412\u0415\u0420\u041d\u0423\u041b\u041e\u0421\u042c"

    const-string v2, "\u0421\u043d\u043e\u0432\u0430 \u0432 \u0446\u0435\u043d\u0442\u0440\u0435 \u0430\u0440\u0435\u043d\u044b"

    const v3, -0xc0192e

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->banner(Ljava/lang/String;Ljava/lang/String;IIZJLjava/lang/String;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x707dd4bf -> :sswitch_12
        -0x2f20a607 -> :sswitch_11
        -0x2f069d0d -> :sswitch_10
        -0x2f0692c0 -> :sswitch_f
        -0x2eff8d28 -> :sswitch_e
        -0x2e749c89 -> :sswitch_d
        -0x2e648b19 -> :sswitch_c
        -0x14325efb -> :sswitch_b
        0x179e1 -> :sswitch_a
        0x323b5e -> :sswitch_9
        0x37a104 -> :sswitch_8
        0x37c777 -> :sswitch_7
        0x6bbeb03 -> :sswitch_6
        0x461e2a64 -> :sswitch_5
        0x4f067f4a -> :sswitch_4
        0x5f4b1106 -> :sswitch_3
        0x61e291c2 -> :sswitch_2
        0x63725167 -> :sswitch_1
        0x7bb5dd34 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static f([Ljava/lang/String;I)F
    .locals 2

    const/4 v0, 0x0

    .line 198
    :try_start_0
    array-length v1, p0

    if-ge p1, v1, :cond_0

    aget-object p0, p0, p1

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return v0
.end method

.method private feedLine(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;IZZ)V
    .locals 2

    .line 388
    new-instance v0, Lru/stalker/anomaly/WarHud$Feed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lru/stalker/anomaly/WarHud$Feed;-><init>(Lru/stalker/anomaly/WarHud-IA;)V

    .line 389
    iput-object p1, v0, Lru/stalker/anomaly/WarHud$Feed;->left:Ljava/lang/String;

    .line 390
    iput p2, v0, Lru/stalker/anomaly/WarHud$Feed;->lc:I

    .line 391
    iput-object p3, v0, Lru/stalker/anomaly/WarHud$Feed;->mid:Ljava/lang/String;

    .line 392
    iput p4, v0, Lru/stalker/anomaly/WarHud$Feed;->mc:I

    .line 393
    iput-object p5, v0, Lru/stalker/anomaly/WarHud$Feed;->right:Ljava/lang/String;

    .line 394
    iput p6, v0, Lru/stalker/anomaly/WarHud$Feed;->rc:I

    .line 395
    iput-boolean p7, v0, Lru/stalker/anomaly/WarHud$Feed;->hs:Z

    .line 396
    iput-boolean p8, v0, Lru/stalker/anomaly/WarHud$Feed;->mine:Z

    .line 397
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lru/stalker/anomaly/WarHud$Feed;->at:J

    .line 398
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    const/4 p2, 0x0

    invoke-interface {p1, p2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 399
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x6

    if-le p1, p2, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->feed:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private figure(Landroid/graphics/Canvas;FFFIZ)V
    .locals 2

    .line 823
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 824
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    if-eqz p6, :cond_0

    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_0

    :cond_0
    sget-object p6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_0
    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 825
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    iget p6, p0, Lru/stalker/anomaly/WarHud;->dp:F

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p5, 0x3ee66666    # 0.45f

    mul-float/2addr p5, p4

    sub-float p5, p3, p5

    const p6, 0x3e8f5c29    # 0.28f

    mul-float/2addr p6, p4

    .line 826
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p5, p6, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 827
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const p6, 0x3ed70a3d    # 0.42f

    mul-float/2addr p6, p4

    sub-float v0, p2, p6

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, p4

    sub-float v1, p3, v1

    add-float/2addr p2, p6

    const/high16 p6, 0x3f400000    # 0.75f

    mul-float/2addr p6, p4

    add-float/2addr p3, p6

    invoke-virtual {p5, v0, v1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 828
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const p3, 0x3e99999a    # 0.3f

    mul-float/2addr p4, p3

    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p4, p4, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private fit(Ljava/lang/String;FZF)Ljava/lang/String;
    .locals 5

    if-nez p1, :cond_0

    .line 571
    const-string p1, ""

    return-object p1

    .line 572
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/WarHud;->measure(Ljava/lang/String;FZ)F

    move-result v0

    cmpg-float v0, v0, p4

    if-gtz v0, :cond_1

    return-object p1

    .line 573
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    .line 574
    const-string v2, "\u2026"

    const/4 v3, 0x0

    if-le v0, v1, :cond_2

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p2, p3}, Lru/stalker/anomaly/WarHud;->measure(Ljava/lang/String;FZ)F

    move-result v1

    cmpl-float v1, v1, p4

    if-lez v1, :cond_2

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 575
    :cond_2
    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private hexPath(Landroid/graphics/Path;FFF)V
    .locals 5

    .line 850
    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x6

    if-ge v0, v1, :cond_1

    const-wide v1, 0x3ff0c152382d7365L    # 1.0471975511965976

    int-to-double v3, v0

    mul-double/2addr v3, v1

    const-wide v1, 0x3fe0c152382d7365L    # 0.5235987755982988

    add-double/2addr v3, v1

    .line 853
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, p4

    add-float/2addr v1, p2

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, p4

    add-float/2addr v2, p3

    if-nez v0, :cond_0

    .line 854
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    .line 855
    :cond_0
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 857
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private static i([Ljava/lang/String;I)I
    .locals 2

    const/4 v0, 0x0

    .line 194
    :try_start_0
    array-length v1, p0

    if-ge p1, v1, :cond_0

    aget-object p0, p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return v0
.end method

.method private icon(Landroid/graphics/Canvas;IFFFIJ)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v2, p6

    move-wide/from16 v3, p7

    .line 862
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 863
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v6, 0x3fb33333    # 1.4f

    iget v10, v0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v10, v6

    const v6, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v9

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 864
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 865
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v5, 0x3f0ccccd    # 0.55f

    const v11, 0x3e99999a    # 0.3f

    const v12, 0x3e19999a    # 0.15f

    const v13, 0x3f333333    # 0.7f

    const/4 v14, 0x0

    const/high16 v15, 0x3f400000    # 0.75f

    const v16, 0x3f19999a    # 0.6f

    const v17, 0x3eb33333    # 0.35f

    const v18, 0x3d4ccccd    # 0.05f

    const v10, 0x3ee66666    # 0.45f

    const v19, 0x3e4ccccd    # 0.2f

    const/high16 v20, 0x3e800000    # 0.25f

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_1

    .line 939
    :pswitch_0
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 940
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    mul-float v3, v9, v19

    add-float v4, v7, v3

    sub-float v6, v8, v9

    invoke-virtual {v2, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 941
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    mul-float v4, v9, v5

    sub-float v5, v7, v4

    const v6, 0x3dcccccd    # 0.1f

    mul-float/2addr v6, v9

    add-float/2addr v6, v8

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 942
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 943
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v3, v7, v3

    add-float v5, v8, v9

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 944
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    add-float v3, v7, v4

    mul-float v4, v9, v12

    sub-float v4, v8, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 945
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2, v7, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 946
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 947
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 926
    :pswitch_1
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 927
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v3, v7, v9

    mul-float v4, v9, v16

    add-float/2addr v4, v8

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 928
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v9

    sub-float v5, v8, v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 929
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    mul-float v3, v9, v10

    sub-float v6, v7, v3

    mul-float v10, v9, v18

    add-float/2addr v10, v8

    invoke-virtual {v2, v6, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 930
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    mul-float v6, v9, v15

    sub-float v6, v8, v6

    invoke-virtual {v2, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 931
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    add-float/2addr v3, v7

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 932
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    add-float v3, v7, v9

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 933
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 934
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 935
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_1

    :pswitch_2
    mul-float v2, v9, v16

    sub-float v2, v7, v2

    add-float v3, v8, v9

    mul-float v10, v9, v11

    add-float v4, v7, v10

    const v5, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v9

    sub-float v5, v8, v5

    .line 920
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 921
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    sub-float v2, v7, v10

    sub-float v3, v8, v9

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v4, v9

    add-float/2addr v4, v7

    mul-float v5, v9, v19

    add-float/2addr v5, v8

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 922
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const/4 v2, 0x0

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x43480000    # 200.0f

    const/high16 v5, 0x430c0000    # 140.0f

    move-object/from16 p2, p1

    move-object/from16 p3, v1

    move/from16 p6, v2

    move-object/from16 p7, v3

    move/from16 p4, v4

    move/from16 p5, v5

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 911
    :pswitch_3
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    mul-float v3, v9, v15

    sub-float v4, v7, v3

    mul-float/2addr v5, v9

    sub-float v5, v8, v5

    add-float v6, v7, v3

    add-float/2addr v3, v8

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 912
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    mul-float v3, v9, v20

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_0
    const/4 v2, 0x3

    if-ge v14, v2, :cond_0

    mul-float v2, v9, v10

    sub-float v2, v7, v2

    int-to-float v3, v14

    mul-float/2addr v3, v9

    mul-float/2addr v3, v10

    add-float/2addr v2, v3

    mul-float v3, v9, v18

    sub-float v3, v8, v3

    .line 915
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v4, v2

    move/from16 v21, v5

    move v5, v3

    move/from16 v3, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v14, v14, 0x1

    move v5, v3

    goto :goto_0

    :pswitch_4
    mul-float v2, v9, v12

    sub-float v2, v8, v2

    mul-float v3, v9, v15

    .line 902
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 903
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v2, v9, v11

    sub-float v3, v7, v2

    mul-float v4, v9, v19

    sub-float v4, v8, v4

    .line 904
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v2, v7

    .line 905
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 906
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float v2, v9, v17

    sub-float v3, v7, v2

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v4, v9

    add-float/2addr v4, v8

    add-float/2addr v2, v7

    .line 907
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v6, v4

    move-object/from16 p2, v1

    move/from16 p5, v2

    move/from16 p3, v3

    move/from16 p4, v4

    move-object/from16 p7, v5

    move/from16 p6, v6

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 891
    :pswitch_5
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v9

    sub-float v5, v7, v4

    sub-float v6, v8, v9

    add-float v11, v7, v4

    add-float v12, v8, v9

    invoke-virtual {v3, v5, v6, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 892
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    mul-float v5, v9, v19

    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 893
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, v9

    sub-float v6, v7, v5

    mul-float v11, v9, v13

    sub-float v11, v8, v11

    add-float/2addr v5, v7

    mul-float v12, v9, v20

    add-float/2addr v12, v8

    invoke-virtual {v3, v6, v11, v5, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 894
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 895
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-static {v2, v10}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 896
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 897
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    add-float v2, v8, v4

    const v3, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, v9

    .line 898
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 875
    :pswitch_6
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 876
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v6, v8, v9

    invoke-virtual {v5, v7, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 877
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    mul-float v6, v9, v13

    add-float v10, v7, v6

    invoke-virtual {v5, v10, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 878
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    add-float/2addr v9, v8

    invoke-virtual {v5, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 879
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v6, v7, v6

    invoke-virtual {v5, v6, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 880
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 881
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 882
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    long-to-double v3, v3

    const-wide v11, 0x4070400000000000L    # 260.0

    div-double/2addr v3, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, v20

    add-float v3, v3, v17

    invoke-static {v2, v3}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 883
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 884
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 885
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 886
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    move v2, v6

    .line 887
    iget-object v6, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v5, p4

    move v3, v8

    move v4, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 868
    :pswitch_7
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v9, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 869
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/DashPathEffect;

    mul-float v6, v9, v17

    mul-float v10, v9, v20

    const/4 v11, 0x2

    new-array v11, v11, [F

    aput v6, v11, v14

    const/4 v6, 0x1

    aput v10, v11, v6

    const-wide/16 v12, 0x28

    div-long/2addr v3, v12

    const-wide/16 v12, 0x64

    rem-long/2addr v3, v12

    long-to-float v3, v3

    invoke-direct {v5, v11, v3}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    mul-float v2, v9, v16

    .line 870
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 871
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 951
    :cond_0
    :goto_1
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 952
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private isShowingModal()Z
    .locals 1

    .line 546
    invoke-direct {p0}, Lru/stalker/anomaly/WarHud;->endVisible()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->showBoard:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private kitIcon(Landroid/graphics/Canvas;IFFFI)V
    .locals 14

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    .line 1409
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v6, p6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1410
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1411
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v7, 0x3fcccccd    # 1.6f

    iget v8, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v8, v7

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1412
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const v7, 0x3f19999a    # 0.6f

    const v8, 0x3e4ccccd    # 0.2f

    const v9, 0x3e99999a    # 0.3f

    if-eqz v2, :cond_4

    const/4 v5, 0x1

    if-eq v2, v5, :cond_3

    const/4 v10, 0x2

    if-eq v2, v10, :cond_2

    const/4 v5, 0x3

    if-eq v2, v5, :cond_1

    const/4 v5, 0x4

    if-eq v2, v5, :cond_0

    goto/16 :goto_1

    .line 1437
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    sub-float v5, v3, p5

    const v6, 0x3f0ccccd    # 0.55f

    mul-float v6, v6, p5

    sub-float v7, v4, v6

    add-float v8, v3, p5

    add-float/2addr v6, v4

    invoke-virtual {v2, v5, v7, v8, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1438
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-float v2, p5, v9

    .line 1439
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    :cond_1
    move-object v0, p0

    move-object v1, p1

    move v2, v3

    move v3, v4

    move v5, v6

    move/from16 v4, p5

    .line 1434
    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/WarHud;->shield(Landroid/graphics/Canvas;FFFI)V

    goto/16 :goto_1

    :cond_2
    move v10, v3

    move v2, v4

    const/4 v1, -0x1

    :goto_0
    if-gt v1, v5, :cond_5

    .line 1429
    iget-object v3, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    int-to-float v4, v1

    mul-float v4, v4, p5

    mul-float/2addr v4, v7

    add-float/2addr v4, v10

    const v9, 0x3e6147ae    # 0.22f

    mul-float v9, v9, p5

    sub-float v11, v4, v9

    const v12, 0x3f4ccccd    # 0.8f

    mul-float v12, v12, p5

    sub-float v13, v2, v12

    add-float/2addr v4, v9

    add-float v9, v2, v12

    invoke-virtual {v3, v11, v13, v4, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1430
    iget-object v3, p0, Lru/stalker/anomaly/WarHud;->rf:Landroid/graphics/RectF;

    mul-float v4, p5, v8

    iget-object v9, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    move v10, v3

    move v2, v4

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float v1, v1, p5

    .line 1421
    iget-object v3, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v10, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v1, v10, p5

    mul-float v7, p5, v9

    sub-float v3, v10, v7

    .line 1422
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v4, p4

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, v10, v7

    add-float v3, v10, p5

    .line 1423
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v2, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v2, p4, p5

    sub-float v4, p4, v7

    .line 1424
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v3, p3

    move v1, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, p4, v7

    add-float v4, p4, p5

    .line 1425
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move/from16 v1, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_4
    sub-float v1, p3, p5

    const v0, 0x3dcccccd    # 0.1f

    mul-float v0, v0, p5

    sub-float v2, p4, v0

    add-float v3, p3, p5

    .line 1415
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v10, v1

    mul-float v0, p5, v8

    sub-float v1, p3, v0

    const v0, 0x3eb33333    # 0.35f

    mul-float v8, p5, v0

    sub-float v3, p3, v8

    mul-float v0, p5, v7

    add-float v4, p4, v0

    .line 1416
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float v0, v0, p5

    add-float v1, p3, v0

    mul-float v0, p5, v9

    add-float v3, p3, v0

    const v0, 0x3ee66666    # 0.45f

    mul-float v0, v0, p5

    add-float v4, p4, v0

    .line 1417
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f8ccccd    # 1.1f

    mul-float v0, v0, p5

    sub-float v3, p3, v0

    add-float v4, p4, v8

    .line 1418
    iget-object v5, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1442
    :cond_5
    :goto_1
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1443
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private layoutBar(F)V
    .locals 8

    const/high16 v0, 0x440c0000    # 560.0f

    .line 638
    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v1, v0

    const v0, 0x3f1eb852    # 0.62f

    mul-float/2addr v0, p1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x42680000    # 58.0f

    mul-float/2addr v2, v1

    .line 639
    iget-object v3, p0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    sub-float v4, p1, v0

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    const/high16 v6, 0x41000000    # 8.0f

    mul-float v7, v1, v6

    add-float/2addr p1, v0

    div-float/2addr p1, v5

    mul-float/2addr v1, v6

    add-float/2addr v1, v2

    invoke-virtual {v3, v4, v7, p1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 640
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/WarHud;->pushDown(Landroid/graphics/RectF;)V

    return-void
.end method

.method private measure(Ljava/lang/String;FZ)F
    .locals 1

    .line 564
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    if-eqz p3, :cond_0

    sget-object p3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p3, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 565
    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 566
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    return p1
.end method

.method private mine(I)Z
    .locals 1

    .line 355
    iget v0, p0, Lru/stalker/anomaly/WarHud;->myTeam:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private static mmss(I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 742
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 743
    div-int/lit8 v0, p0, 0x3c

    rem-int/lit8 p0, p0, 0x3c

    const/16 v1, 0xa

    if-ge p0, v1, :cond_0

    const-string v1, "0"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private modeIcon()I
    .locals 2

    .line 739
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v0, "serdce"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    return v0

    :cond_1
    const/4 v0, 0x3

    return v0
.end method

.method static modeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 53
    const-string v0, "koltso"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u041a\u043e\u043b\u044c\u0446\u043e"

    return-object p0

    :cond_0
    const-string v0, "serdce"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u0421\u0435\u0440\u0434\u0446\u0435 \u0417\u043e\u043d\u044b"

    return-object p0

    :cond_1
    const-string v0, "trofei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "\u0422\u0440\u043e\u0444\u0435\u0438"

    return-object p0

    :cond_2
    const-string p0, "\u041e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0439"

    return-object p0
.end method

.method static modeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 48
    :cond_0
    const-string v1, "-arena_mode:(koltso|serdce|trofei)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method private overlaps(Landroid/graphics/RectF;)Z
    .locals 2

    .line 584
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    invoke-static {p1, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private parse(Ljava/lang/String;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_2c

    .line 202
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_18

    .line 205
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->haveBase:[Z

    const/4 v3, 0x2

    const/4 v4, 0x0

    aput-boolean v4, v2, v3

    const/4 v5, 0x1

    aput-boolean v4, v2, v5

    .line 206
    iput v4, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    .line 207
    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rowsNext:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 208
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v6, v4

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    :goto_0
    const/4 v12, 0x4

    if-ge v6, v2, :cond_29

    aget-object v13, v1, v6

    .line 209
    const-string v14, "\\|"

    const/4 v15, -0x1

    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v13

    .line 210
    array-length v14, v13

    if-nez v14, :cond_1

    :goto_1
    move v15, v3

    goto/16 :goto_17

    .line 211
    :cond_1
    aget-object v14, v13, v4

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    move-result v16

    const/4 v4, 0x3

    sparse-switch v16, :sswitch_data_0

    :goto_2
    const/4 v15, -0x1

    goto/16 :goto_3

    :sswitch_0
    const-string v15, "RC"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    goto :goto_2

    :cond_2
    const/16 v15, 0xa

    goto/16 :goto_3

    :sswitch_1
    const-string v15, "W"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_3

    goto :goto_2

    :cond_3
    const/16 v15, 0x9

    goto/16 :goto_3

    :sswitch_2
    const-string v15, "T"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_4

    goto :goto_2

    :cond_4
    const/16 v15, 0x8

    goto/16 :goto_3

    :sswitch_3
    const-string v15, "S"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_5

    goto :goto_2

    :cond_5
    const/4 v15, 0x7

    goto :goto_3

    :sswitch_4
    const-string v15, "R"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_6

    goto :goto_2

    :cond_6
    const/4 v15, 0x6

    goto :goto_3

    :sswitch_5
    const-string v15, "K"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_7

    goto :goto_2

    :cond_7
    const/4 v15, 0x5

    goto :goto_3

    :sswitch_6
    const-string v15, "H"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_8

    goto :goto_2

    :cond_8
    move v15, v12

    goto :goto_3

    :sswitch_7
    const-string v15, "E"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    goto :goto_2

    :cond_9
    move v15, v4

    goto :goto_3

    :sswitch_8
    const-string v15, "C"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_a

    goto :goto_2

    :cond_a
    move v15, v3

    goto :goto_3

    :sswitch_9
    const-string v15, "B"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_b

    goto :goto_2

    :cond_b
    move v15, v5

    goto :goto_3

    :sswitch_a
    const-string v15, "A"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_c

    goto :goto_2

    :cond_c
    const/4 v15, 0x0

    :goto_3
    const/4 v14, 0x0

    const-string v19, ""

    packed-switch v15, :pswitch_data_0

    goto/16 :goto_1

    .line 252
    :pswitch_0
    invoke-static {v13, v5}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v9

    iput v9, v0, Lru/stalker/anomaly/WarHud;->rcX:F

    .line 253
    invoke-static {v13, v3}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v9

    iput v9, v0, Lru/stalker/anomaly/WarHud;->rcY:F

    .line 254
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v4

    iput v4, v0, Lru/stalker/anomaly/WarHud;->rcR:F

    .line 255
    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v4

    iput v4, v0, Lru/stalker/anomaly/WarHud;->rcNext:F

    move v15, v3

    move v9, v5

    goto/16 :goto_17

    .line 217
    :pswitch_1
    invoke-static {v13, v3}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v15

    iput v15, v0, Lru/stalker/anomaly/WarHud;->phase:I

    .line 218
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lru/stalker/anomaly/WarHud;->phaseLeft:I

    .line 219
    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lru/stalker/anomaly/WarHud;->elapsed:I

    .line 220
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->score:[I

    const/4 v15, 0x5

    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v15

    aput v15, v4, v5

    .line 221
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->score:[I

    const/4 v15, 0x6

    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v15

    aput v15, v4, v3

    const/4 v4, 0x7

    .line 222
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v0, Lru/stalker/anomaly/WarHud;->target:I

    const/16 v4, 0x8

    .line 225
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    if-eq v4, v5, :cond_e

    if-ne v4, v3, :cond_d

    goto :goto_5

    :cond_d
    :goto_4
    const/16 v4, 0x9

    goto :goto_6

    :cond_e
    :goto_5
    iget v15, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-ne v15, v12, :cond_f

    iget v15, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    if-nez v15, :cond_d

    :cond_f
    iput v4, v0, Lru/stalker/anomaly/WarHud;->myTeam:I

    goto :goto_4

    .line 226
    :goto_6
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v5, :cond_10

    move v4, v5

    goto :goto_7

    :cond_10
    const/4 v4, 0x0

    :goto_7
    iput-boolean v4, v0, Lru/stalker/anomaly/WarHud;->alive:Z

    const/16 v4, 0xb

    .line 227
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v5, :cond_11

    move v4, v5

    goto :goto_8

    :cond_11
    const/4 v4, 0x0

    :goto_8
    iput-boolean v4, v0, Lru/stalker/anomaly/WarHud;->inProgress:Z

    .line 228
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 229
    iget-boolean v13, v0, Lru/stalker/anomaly/WarHud;->wasAlive:Z

    if-eqz v13, :cond_12

    iget-boolean v15, v0, Lru/stalker/anomaly/WarHud;->alive:Z

    if-nez v15, :cond_12

    iput-wide v3, v0, Lru/stalker/anomaly/WarHud;->deadAt:J

    .line 230
    :cond_12
    iget-boolean v15, v0, Lru/stalker/anomaly/WarHud;->alive:Z

    if-eqz v15, :cond_13

    if-nez v13, :cond_13

    iput-object v14, v0, Lru/stalker/anomaly/WarHud;->killedBy:Ljava/lang/String;

    const/4 v13, 0x0

    iput-boolean v13, v0, Lru/stalker/anomaly/WarHud;->killedByRing:Z

    .line 231
    :cond_13
    iput-boolean v15, v0, Lru/stalker/anomaly/WarHud;->wasAlive:Z

    .line 232
    iget v13, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-ne v13, v12, :cond_14

    iget v5, v0, Lru/stalker/anomaly/WarHud;->wasPhase:I

    if-eq v5, v12, :cond_14

    const-wide/16 v16, 0x0

    iget-wide v14, v0, Lru/stalker/anomaly/WarHud;->endAt:J

    cmp-long v5, v14, v16

    if-nez v5, :cond_15

    iput-wide v3, v0, Lru/stalker/anomaly/WarHud;->endAt:J

    goto :goto_9

    :cond_14
    const-wide/16 v16, 0x0

    :cond_15
    :goto_9
    if-eq v13, v12, :cond_16

    .line 233
    iget v3, v0, Lru/stalker/anomaly/WarHud;->wasPhase:I

    if-ne v3, v12, :cond_16

    move-wide/from16 v3, v16

    iput-wide v3, v0, Lru/stalker/anomaly/WarHud;->endAt:J

    const/4 v3, 0x0

    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->ended:Z

    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->endHidden:Z

    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->sudden:Z

    .line 234
    :cond_16
    iput v13, v0, Lru/stalker/anomaly/WarHud;->wasPhase:I

    goto :goto_b

    :pswitch_2
    const/16 v3, 0x10

    if-ge v7, v3, :cond_18

    .line 295
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tagTeam:[I

    const/4 v5, 0x1

    invoke-static {v13, v5}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v14

    aput v14, v3, v7

    .line 296
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tagLeft:[I

    const/4 v15, 0x2

    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v5

    aput v5, v3, v7

    .line 297
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tagX:[F

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v4

    aput v4, v3, v7

    .line 298
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tagY:[F

    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v4

    aput v4, v3, v7

    .line 299
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tagVis:[Z

    const/4 v4, 0x5

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_17

    const/4 v4, 0x1

    goto :goto_a

    :cond_17
    const/4 v4, 0x0

    :goto_a
    aput-boolean v4, v3, v7

    .line 300
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->tagD:[F

    const/4 v4, 0x6

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v4

    aput v4, v3, v7

    add-int/lit8 v7, v7, 0x1

    :cond_18
    :goto_b
    const/4 v5, 0x1

    goto/16 :goto_e

    .line 315
    :pswitch_3
    new-instance v3, Lru/stalker/anomaly/WarHud$Row;

    invoke-direct {v3, v14}, Lru/stalker/anomaly/WarHud$Row;-><init>(Lru/stalker/anomaly/WarHud-IA;)V

    .line 316
    array-length v5, v13

    const/4 v10, 0x1

    if-le v5, v10, :cond_19

    aget-object v19, v13, v10

    :cond_19
    move-object/from16 v5, v19

    iput-object v5, v3, Lru/stalker/anomaly/WarHud$Row;->name:Ljava/lang/String;

    const/4 v15, 0x2

    .line 317
    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v5

    iput v5, v3, Lru/stalker/anomaly/WarHud$Row;->team:I

    .line 318
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v3, Lru/stalker/anomaly/WarHud$Row;->k:I

    .line 319
    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v3, Lru/stalker/anomaly/WarHud$Row;->d:I

    const/4 v4, 0x5

    .line 320
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v3, Lru/stalker/anomaly/WarHud$Row;->a:I

    const/4 v4, 0x6

    .line 321
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    iput v4, v3, Lru/stalker/anomaly/WarHud$Row;->b:I

    const/4 v4, 0x7

    .line 322
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1a

    move v4, v5

    goto :goto_c

    :cond_1a
    const/4 v4, 0x0

    :goto_c
    iput-boolean v4, v3, Lru/stalker/anomaly/WarHud$Row;->alive:Z

    const/16 v4, 0x8

    .line 323
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v5, :cond_1b

    move v4, v5

    goto :goto_d

    :cond_1b
    const/4 v4, 0x0

    :goto_d
    iput-boolean v4, v3, Lru/stalker/anomaly/WarHud$Row;->me:Z

    .line 326
    iget-boolean v4, v3, Lru/stalker/anomaly/WarHud$Row;->me:Z

    if-eqz v4, :cond_1d

    iget v4, v3, Lru/stalker/anomaly/WarHud$Row;->team:I

    if-eq v4, v5, :cond_1c

    iget v4, v3, Lru/stalker/anomaly/WarHud$Row;->team:I

    const/4 v15, 0x2

    if-ne v4, v15, :cond_1d

    :cond_1c
    iget v4, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-eq v4, v12, :cond_1d

    iget v4, v3, Lru/stalker/anomaly/WarHud$Row;->team:I

    iput v4, v0, Lru/stalker/anomaly/WarHud;->myTeamRow:I

    .line 327
    :cond_1d
    iget-object v4, v0, Lru/stalker/anomaly/WarHud;->rowsNext:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    const/4 v10, 0x1

    goto :goto_e

    :pswitch_4
    const/16 v3, 0x40

    if-ge v8, v3, :cond_1e

    .line 305
    array-length v3, v13

    if-le v3, v4, :cond_1e

    .line 306
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->radKind:[Ljava/lang/String;

    const/16 v20, 0x1

    aget-object v5, v13, v20

    aput-object v5, v3, v8

    .line 307
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->radX:[F

    const/4 v15, 0x2

    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v5

    aput v5, v3, v8

    .line 308
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->radY:[F

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v4

    aput v4, v3, v8

    add-int/lit8 v8, v8, 0x1

    :cond_1e
    const/4 v5, 0x1

    const/4 v11, 0x1

    :goto_e
    const/4 v15, 0x2

    goto/16 :goto_17

    .line 238
    :pswitch_5
    invoke-static {v13, v5}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->round:I

    .line 239
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    const/4 v15, 0x2

    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v14

    aput v14, v3, v5

    .line 240
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->aliveN:[I

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    aput v4, v3, v15

    .line 241
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->totalN:[I

    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    aput v4, v3, v5

    .line 242
    iget-object v3, v0, Lru/stalker/anomaly/WarHud;->totalN:[I

    const/4 v4, 0x5

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v4

    aput v4, v3, v15

    const/4 v4, 0x6

    .line 243
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->stage:I

    const/4 v4, 0x7

    .line 244
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->stageLeft:I

    const/16 v4, 0x8

    .line 245
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->edge:F

    const/16 v4, 0x9

    .line 246
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v5, :cond_1f

    const/4 v3, 0x1

    goto :goto_f

    :cond_1f
    const/4 v3, 0x0

    :goto_f
    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->outside:Z

    const/16 v3, 0xa

    .line 247
    invoke-static {v13, v3}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->outLeftMs:I

    const/16 v4, 0xb

    .line 248
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->ringR:F

    const/16 v3, 0xc

    .line 249
    invoke-static {v13, v3}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->ringNext:F

    goto/16 :goto_b

    .line 271
    :pswitch_6
    invoke-static {v13, v5}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hState:I

    const/4 v15, 0x2

    .line 272
    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hTeam:I

    .line 273
    array-length v3, v13

    if-le v3, v4, :cond_20

    aget-object v19, v13, v4

    :cond_20
    move-object/from16 v3, v19

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->hName:Ljava/lang/String;

    .line 274
    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hReturn:I

    const/4 v4, 0x5

    .line 275
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hNext:I

    const/4 v4, 0x6

    .line 276
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_21

    move v3, v5

    goto :goto_10

    :cond_21
    const/4 v3, 0x0

    :goto_10
    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->hMine:Z

    const/4 v4, 0x7

    .line 277
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hx:F

    const/16 v4, 0x8

    .line 278
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hy:F

    const/16 v4, 0x9

    .line 279
    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v5, :cond_22

    move v3, v5

    goto :goto_11

    :cond_22
    const/4 v3, 0x0

    :goto_11
    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->hVis:Z

    const/16 v3, 0xa

    .line 280
    invoke-static {v13, v3}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/WarHud;->hDist:F

    goto/16 :goto_e

    .line 331
    :pswitch_7
    invoke-direct {v0, v13}, Lru/stalker/anomaly/WarHud;->event([Ljava/lang/String;)V

    goto/16 :goto_e

    .line 259
    :pswitch_8
    array-length v3, v13

    if-le v3, v5, :cond_23

    aget-object v3, v13, v5

    const-string v4, ";"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    goto :goto_12

    :cond_23
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/String;

    move-object v3, v4

    :goto_12
    const/16 v4, 0x30

    .line 260
    array-length v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    iput v4, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    const/4 v4, 0x0

    .line 261
    :goto_13
    iget v5, v0, Lru/stalker/anomaly/WarHud;->wallN:I

    if-ge v4, v5, :cond_18

    .line 262
    aget-object v5, v3, v4

    const-string v13, ","

    invoke-virtual {v5, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 263
    iget-object v13, v0, Lru/stalker/anomaly/WarHud;->wallVis:[Z

    array-length v14, v5

    if-ne v14, v12, :cond_24

    const/4 v14, 0x1

    goto :goto_14

    :cond_24
    const/4 v14, 0x0

    :goto_14
    aput-boolean v14, v13, v4

    if-eqz v14, :cond_25

    const/4 v13, 0x0

    :goto_15
    if-ge v13, v12, :cond_25

    .line 266
    :try_start_0
    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->wall:[F

    mul-int/lit8 v16, v4, 0x4

    add-int v16, v16, v13

    aget-object v17, v5, v13

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v17

    aput v17, v14, v16
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_16

    :catch_0
    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->wallVis:[Z

    const/16 v18, 0x0

    aput-boolean v18, v14, v4

    :goto_16
    add-int/lit8 v13, v13, 0x1

    goto :goto_15

    :cond_25
    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    .line 283
    :pswitch_9
    invoke-static {v13, v5}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v3

    const/4 v15, 0x2

    if-eq v3, v5, :cond_26

    if-ne v3, v15, :cond_28

    .line 285
    :cond_26
    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->haveBase:[Z

    aput-boolean v5, v14, v3

    .line 286
    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->base:[[F

    aget-object v14, v14, v3

    invoke-static {v13, v15}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v17

    const/16 v18, 0x0

    aput v17, v14, v18

    .line 287
    iget-object v14, v0, Lru/stalker/anomaly/WarHud;->base:[[F

    aget-object v14, v14, v3

    invoke-static {v13, v4}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v17

    aput v17, v14, v5

    .line 288
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->base:[[F

    aget-object v5, v5, v3

    invoke-static {v13, v12}, Lru/stalker/anomaly/WarHud;->i([Ljava/lang/String;I)I

    move-result v12

    int-to-float v12, v12

    aput v12, v5, v15

    .line 289
    iget-object v5, v0, Lru/stalker/anomaly/WarHud;->base:[[F

    aget-object v3, v5, v3

    const/4 v5, 0x5

    invoke-static {v13, v5}, Lru/stalker/anomaly/WarHud;->f([Ljava/lang/String;I)F

    move-result v5

    aput v5, v3, v4

    const/4 v5, 0x1

    goto :goto_17

    :pswitch_a
    move v15, v3

    .line 213
    array-length v3, v13

    const/4 v5, 0x1

    if-le v3, v5, :cond_27

    aget-object v19, v13, v5

    :cond_27
    move-object/from16 v3, v19

    const-string v4, "1"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    iput-boolean v3, v0, Lru/stalker/anomaly/WarHud;->have:Z

    .line 214
    array-length v3, v13

    const/16 v4, 0xe

    if-le v3, v4, :cond_28

    aget-object v3, v13, v4

    iput-object v3, v0, Lru/stalker/anomaly/WarHud;->myName:Ljava/lang/String;

    :cond_28
    :goto_17
    add-int/lit8 v6, v6, 0x1

    move v3, v15

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 335
    :cond_29
    iput v7, v0, Lru/stalker/anomaly/WarHud;->nTags:I

    .line 336
    iput v8, v0, Lru/stalker/anomaly/WarHud;->nRad:I

    .line 337
    iput-boolean v9, v0, Lru/stalker/anomaly/WarHud;->haveRing:Z

    if-eqz v10, :cond_2b

    .line 340
    iget v1, v0, Lru/stalker/anomaly/WarHud;->phase:I

    if-ne v1, v12, :cond_2a

    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 341
    :cond_2a
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 342
    iget-object v1, v0, Lru/stalker/anomaly/WarHud;->rows:Ljava/util/List;

    iget-object v2, v0, Lru/stalker/anomaly/WarHud;->rowsNext:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2b
    if-nez v11, :cond_2c

    const/4 v3, 0x0

    .line 344
    iput v3, v0, Lru/stalker/anomaly/WarHud;->nRad:I

    :cond_2c
    :goto_18
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_a
        0x42 -> :sswitch_9
        0x43 -> :sswitch_8
        0x45 -> :sswitch_7
        0x48 -> :sswitch_6
        0x4b -> :sswitch_5
        0x52 -> :sswitch_4
        0x53 -> :sswitch_3
        0x54 -> :sswitch_2
        0x57 -> :sswitch_1
        0xa31 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private pushDown(Landroid/graphics/RectF;)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_3

    .line 603
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-static {p1, v2}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_2

    goto :goto_2

    .line 605
    :cond_2
    iget v1, v2, Landroid/graphics/RectF;->bottom:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x40800000    # 4.0f

    iget v3, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v3, v2

    add-float/2addr v1, v3

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Landroid/graphics/RectF;->offset(FF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method private score(Lru/stalker/anomaly/WarHud$Row;)I
    .locals 2

    .line 1493
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Lru/stalker/anomaly/WarHud$Row;->k:I

    mul-int/lit8 v0, v0, 0x2

    iget v1, p1, Lru/stalker/anomaly/WarHud$Row;->a:I

    mul-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    iget p1, p1, Lru/stalker/anomaly/WarHud$Row;->b:I

    mul-int/lit8 p1, p1, 0x5

    :goto_0
    add-int/2addr v0, p1

    return v0

    .line 1494
    :cond_0
    const-string v0, "serdce"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p1, Lru/stalker/anomaly/WarHud$Row;->a:I

    mul-int/lit8 v0, v0, 0xa

    iget v1, p1, Lru/stalker/anomaly/WarHud$Row;->b:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget p1, p1, Lru/stalker/anomaly/WarHud$Row;->k:I

    goto :goto_0

    .line 1495
    :cond_1
    iget v0, p1, Lru/stalker/anomaly/WarHud$Row;->a:I

    mul-int/lit8 v0, v0, 0x3

    iget v1, p1, Lru/stalker/anomaly/WarHud$Row;->b:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget p1, p1, Lru/stalker/anomaly/WarHud$Row;->k:I

    goto :goto_0
.end method

.method private shield(Landroid/graphics/Canvas;FFFI)V
    .locals 6

    .line 832
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 833
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v1, p3, p4

    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 834
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v1, p4

    add-float v2, p2, v1

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v3, p4

    sub-float v3, p3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 835
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, p4

    add-float v4, p2, v2

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v5, p4

    add-float/2addr v5, p3

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 836
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    add-float/2addr p3, p4

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 837
    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float p4, p2, v2

    invoke-virtual {p3, p4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 838
    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float/2addr p2, v1

    invoke-virtual {p3, p2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 839
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 840
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 841
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/high16 p3, 0x3e800000    # 0.25f

    invoke-static {p5, p3}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 842
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 843
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 844
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const p3, 0x3fcccccd    # 1.6f

    iget p4, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr p4, p3

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 845
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 846
    iget-object p2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object p3, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private slanted(Landroid/graphics/Path;FFFFFZ)V
    .locals 0

    .line 644
    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    if-eqz p7, :cond_0

    add-float/2addr p6, p2

    .line 646
    invoke-virtual {p1, p6, p3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 647
    invoke-virtual {p1, p4, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 648
    invoke-virtual {p1, p4, p5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 649
    invoke-virtual {p1, p2, p5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 651
    :cond_0
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float p6, p4, p6

    .line 652
    invoke-virtual {p1, p6, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 653
    invoke-virtual {p1, p4, p5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 654
    invoke-virtual {p1, p2, p5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 656
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private subColor()I
    .locals 3

    .line 771
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/WarHud;->stage:I

    rem-int/2addr v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget v0, p0, Lru/stalker/anomaly/WarHud;->phase:I

    if-ne v0, v1, :cond_0

    const v0, -0x95d4

    return v0

    .line 772
    :cond_0
    const-string v0, "serdce"

    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lru/stalker/anomaly/WarHud;->hState:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lru/stalker/anomaly/WarHud;->hTeam:I

    invoke-direct {p0, v0}, Lru/stalker/anomaly/WarHud;->teamColor(I)I

    move-result v0

    return v0

    :cond_1
    const v0, -0x121724

    return v0
.end method

.method private subLine()Ljava/lang/String;
    .locals 4

    .line 755
    iget v0, p0, Lru/stalker/anomaly/WarHud;->phase:I

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->inProgress:Z

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 756
    :cond_0
    const-string v0, "koltso"

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_5

    .line 757
    iget v0, p0, Lru/stalker/anomaly/WarHud;->phase:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    iget v0, p0, Lru/stalker/anomaly/WarHud;->phaseLeft:I

    invoke-static {v0}, Lru/stalker/anomaly/WarHud;->mmss(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u0440\u0430\u0443\u043d\u0434\u0430 \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    .line 758
    const-string v0, "\u0420\u0430\u0443\u043d\u0434 \u043e\u043a\u043e\u043d\u0447\u0435\u043d"

    return-object v0

    .line 759
    :cond_2
    iget v0, p0, Lru/stalker/anomaly/WarHud;->stage:I

    const/4 v3, 0x6

    if-lt v0, v3, :cond_3

    const-string v0, "\u041a\u043e\u043b\u044c\u0446\u043e \u0437\u0430\u043a\u0440\u044b\u043b\u043e\u0441\u044c"

    return-object v0

    .line 760
    :cond_3
    rem-int/2addr v0, v1

    if-ne v0, v2, :cond_4

    iget v0, p0, Lru/stalker/anomaly/WarHud;->stageLeft:I

    invoke-static {v0}, Lru/stalker/anomaly/WarHud;->mmss(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041a\u043e\u043b\u044c\u0446\u043e \u0441\u0436\u0438\u043c\u0430\u0435\u0442\u0441\u044f \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    iget v0, p0, Lru/stalker/anomaly/WarHud;->stageLeft:I

    invoke-static {v0}, Lru/stalker/anomaly/WarHud;->mmss(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041a\u043e\u043b\u044c\u0446\u043e \u0441\u0442\u043e\u0438\u0442 \u00b7 \u0441\u0436\u0430\u0442\u0438\u0435 \u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 762
    :cond_5
    const-string v0, "serdce"

    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 763
    iget v0, p0, Lru/stalker/anomaly/WarHud;->hState:I

    if-nez v0, :cond_7

    iget v0, p0, Lru/stalker/anomaly/WarHud;->hNext:I

    if-lez v0, :cond_6

    invoke-static {v0}, Lru/stalker/anomaly/WarHud;->mmss(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u043e\u0432\u043e\u0435 \u0441\u0435\u0440\u0434\u0446\u0435 \u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_6
    const-string v0, "\u0421\u0435\u0440\u0434\u0446\u0435 \u043f\u0440\u043e\u0431\u0443\u0436\u0434\u0430\u0435\u0442\u0441\u044f"

    return-object v0

    :cond_7
    if-ne v0, v1, :cond_9

    .line 764
    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->hMine:Z

    if-eqz v0, :cond_8

    const-string v0, "\u0421\u0435\u0440\u0434\u0446\u0435 \u0443 \u0432\u0430\u0441 \u2014 \u043a \u0441\u0432\u043e\u0435\u0439 \u0431\u0430\u0437\u0435!"

    return-object v0

    :cond_8
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->hName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0435\u0440\u0434\u0446\u0435 \u0443 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 765
    :cond_9
    iget v0, p0, Lru/stalker/anomaly/WarHud;->hReturn:I

    if-lez v0, :cond_a

    invoke-static {v0}, Lru/stalker/anomaly/WarHud;->mmss(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0435\u0440\u0434\u0446\u0435 \u043b\u0435\u0436\u0438\u0442 \u00b7 \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f \u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_a
    const-string v0, "\u0421\u0435\u0440\u0434\u0446\u0435 \u0432 \u0446\u0435\u043d\u0442\u0440\u0435 \u0430\u0440\u0435\u043d\u044b"

    return-object v0

    .line 767
    :cond_b
    iget v0, p0, Lru/stalker/anomaly/WarHud;->target:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u043e \u043f\u043e\u0431\u0435\u0434\u044b \u2014 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0442\u0440\u043e\u0444\u0435\u0435\u0432"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 755
    :cond_c
    :goto_0
    const-string v0, "\u041e\u0436\u0438\u0434\u0430\u043d\u0438\u0435 \u0431\u043e\u0439\u0446\u043e\u0432"

    return-object v0
.end method

.method private teamColor(I)I
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    const p1, -0x716b65

    return p1

    .line 350
    :cond_0
    iget v1, p0, Lru/stalker/anomaly/WarHud;->myTeam:I

    if-eq p1, v1, :cond_2

    if-nez v1, :cond_1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const p1, -0xaeb9

    return p1

    :cond_2
    :goto_0
    const p1, -0xb02974

    return p1
.end method

.method private teamName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    const-string p1, ""

    return-object p1

    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->clanName:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F
    .locals 1

    .line 553
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    if-eqz p7, :cond_0

    sget-object p7, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p7, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 554
    iget-object p7, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p7, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 555
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 556
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p5, p8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 557
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    iget p6, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 p7, 0x40400000    # 3.0f

    mul-float/2addr p7, p6

    const/4 p8, 0x0

    const/high16 v0, -0x34000000    # -3.3554432E7f

    invoke-virtual {p5, p7, p8, p6, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 558
    iget-object p5, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 559
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 560
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    return p1
.end method

.method private worldMark(Landroid/graphics/Canvas;FFFFZFILjava/lang/String;FJZ)V
    .locals 14

    move/from16 v6, p8

    mul-float v0, p4, p2

    mul-float v1, p5, p3

    const/4 v2, 0x0

    if-eqz p6, :cond_1

    cmpg-float v3, v0, v2

    if-ltz v3, :cond_1

    cmpl-float v3, v0, p2

    if-gtz v3, :cond_1

    cmpg-float v3, v1, v2

    if-ltz v3, :cond_1

    cmpl-float v3, v1, p3

    if-lez v3, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    move v3, v0

    move v9, v1

    goto :goto_2

    :cond_1
    :goto_1
    const/high16 v3, -0x41000000    # -0.5f

    cmpg-float v3, p4, v3

    if-ltz v3, :cond_7

    const/high16 v3, 0x3fc00000    # 1.5f

    cmpl-float v3, p4, v3

    if-lez v3, :cond_2

    goto/16 :goto_5

    .line 1020
    :cond_2
    iget v3, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float v5, v3, v4

    mul-float/2addr v3, v4

    sub-float v3, p2, v3

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1021
    iget v3, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v4, 0x42b40000    # 90.0f

    mul-float v5, v3, v4

    const/high16 v7, 0x42700000    # 60.0f

    mul-float/2addr v7, v3

    sub-float v7, p3, v7

    cmpg-float v2, v1, v2

    if-gez v2, :cond_3

    mul-float v1, v3, v4

    :cond_3
    invoke-static {v7, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_0

    :goto_2
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p13, :cond_4

    move-wide/from16 v1, p11

    long-to-double v1, v1

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr v1, v4

    .line 1023
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, v2

    add-float/2addr v1, v0

    goto :goto_3

    :cond_4
    move v1, v0

    :goto_3
    mul-float v1, v1, p10

    .line 1024
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1025
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RadialGradient;

    const v4, 0x40266666    # 2.6f

    mul-float v10, v1, v4

    const v4, 0x3ee66666    # 0.45f

    invoke-static {v6, v4}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v11

    const/4 v12, 0x0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v8, v3

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1026
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v9, v10, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1027
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1028
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1029
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v4, v9, v1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1030
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, v1

    add-float v7, v3, v5

    invoke-virtual {v2, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1031
    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    add-float v10, v9, v1

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1032
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    sub-float v2, v3, v5

    invoke-virtual {v1, v2, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1033
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1034
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v2, 0x3eb33333    # 0.35f

    invoke-static {v6, v2}, Lru/stalker/anomaly/WarHud;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1035
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1036
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1037
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    const v2, 0x3fe66666    # 1.8f

    iget v5, p0, Lru/stalker/anomaly/WarHud;->dp:F

    mul-float/2addr v5, v2

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1038
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1039
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->path2:Landroid/graphics/Path;

    iget-object v2, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1040
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    cmpl-float v0, p7, v0

    if-ltz v0, :cond_5

    .line 1041
    invoke-static/range {p7 .. p7}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u043c"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    const-string v0, ""

    :goto_4
    move-object v9, v0

    if-eqz p9, :cond_6

    .line 1042
    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    iget v0, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v0

    sub-float/2addr v4, v1

    const/high16 v1, 0x41300000    # 11.0f

    mul-float v5, v0, v1

    const/4 v7, 0x1

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p9

    invoke-direct/range {v0 .. v8}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    .line 1043
    :cond_6
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    iget v1, p0, Lru/stalker/anomaly/WarHud;->dp:F

    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v2, v1

    add-float/2addr v10, v2

    const/high16 v2, 0x41280000    # 10.5f

    mul-float/2addr v1, v2

    const/4 v2, 0x0

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const v5, -0x121724

    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move/from16 p7, v1

    move/from16 p9, v2

    move/from16 p5, v3

    move-object/from16 p10, v4

    move/from16 p8, v5

    move-object/from16 p4, v9

    move/from16 p6, v10

    invoke-direct/range {p2 .. p10}, Lru/stalker/anomaly/WarHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZLandroid/graphics/Paint$Align;)F

    :cond_7
    :goto_5
    return-void
.end method


# virtual methods
.method synthetic lambda$drawBoard$0$ru-stalker-anomaly-WarHud(Lru/stalker/anomaly/WarHud$Row;Lru/stalker/anomaly/WarHud$Row;)I
    .locals 0

    .line 1473
    invoke-direct {p0, p2}, Lru/stalker/anomaly/WarHud;->score(Lru/stalker/anomaly/WarHud$Row;)I

    move-result p2

    invoke-direct {p0, p1}, Lru/stalker/anomaly/WarHud;->score(Lru/stalker/anomaly/WarHud$Row;)I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

.method synthetic lambda$drawEnd$1$ru-stalker-anomaly-WarHud(Lru/stalker/anomaly/WarHud$Row;Lru/stalker/anomaly/WarHud$Row;)I
    .locals 0

    .line 1531
    invoke-direct {p0, p2}, Lru/stalker/anomaly/WarHud;->score(Lru/stalker/anomaly/WarHud$Row;)I

    move-result p2

    invoke-direct {p0, p1}, Lru/stalker/anomaly/WarHud;->score(Lru/stalker/anomaly/WarHud$Row;)I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 610
    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->have:Z

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 611
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/WarHud;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/WarHud;->getHeight()I

    move-result v0

    int-to-float v4, v0

    .line 612
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 613
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 614
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->busy:Ljava/util/List;

    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->engine:Lru/stalker/anomaly/WarHud$Engine;

    invoke-interface {v1}, Lru/stalker/anomaly/WarHud$Engine;->occupied()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 617
    :catchall_0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    const-string v7, "koltso"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    move-object v1, p0

    move-object v2, p1

    if-eqz v0, :cond_1

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawWall(Landroid/graphics/Canvas;FFJ)V

    .line 618
    :cond_1
    const-string p1, "serdce"

    iget-object v0, v1, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawHeartWorld(Landroid/graphics/Canvas;FFJ)V

    .line 619
    :cond_2
    const-string p1, "trofei"

    iget-object v0, v1, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawTags(Landroid/graphics/Canvas;FFJ)V

    .line 621
    :cond_3
    invoke-direct {p0, v3}, Lru/stalker/anomaly/WarHud;->layoutBar(F)V

    .line 622
    invoke-direct {p0, v2, v3, v5, v6}, Lru/stalker/anomaly/WarHud;->drawBar(Landroid/graphics/Canvas;FJ)V

    .line 623
    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawRadar(Landroid/graphics/Canvas;FFJ)V

    .line 624
    invoke-direct {p0, v2, v3, v5, v6}, Lru/stalker/anomaly/WarHud;->drawFeed(Landroid/graphics/Canvas;FJ)V

    .line 625
    iget-object p1, v1, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-boolean p1, v1, Lru/stalker/anomaly/WarHud;->outside:Z

    if-eqz p1, :cond_4

    iget-boolean p1, v1, Lru/stalker/anomaly/WarHud;->alive:Z

    if-eqz p1, :cond_4

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawOutside(Landroid/graphics/Canvas;FFJ)V

    .line 626
    :cond_4
    iget-boolean p1, v1, Lru/stalker/anomaly/WarHud;->hMine:Z

    if-eqz p1, :cond_5

    iget-boolean p1, v1, Lru/stalker/anomaly/WarHud;->alive:Z

    if-eqz p1, :cond_5

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawCarrierHint(Landroid/graphics/Canvas;FFJ)V

    :cond_5
    move-object v1, p0

    .line 627
    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawBanners(Landroid/graphics/Canvas;FFJ)V

    const/4 p1, 0x0

    .line 628
    iput-boolean p1, v1, Lru/stalker/anomaly/WarHud;->kitShown:Z

    .line 629
    iget-boolean p1, v1, Lru/stalker/anomaly/WarHud;->alive:Z

    if-nez p1, :cond_6

    iget-boolean p1, v1, Lru/stalker/anomaly/WarHud;->inProgress:Z

    if-eqz p1, :cond_6

    iget p1, v1, Lru/stalker/anomaly/WarHud;->phase:I

    const/4 v0, 0x4

    if-eq p1, v0, :cond_6

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawDeath(Landroid/graphics/Canvas;FFJ)V

    move p1, v4

    goto :goto_0

    :cond_6
    move p1, v4

    .line 630
    iget-object v0, v1, Lru/stalker/anomaly/WarHud;->mode:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, v1, Lru/stalker/anomaly/WarHud;->phase:I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_7

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v4, p1, v0

    const/4 v7, 0x1

    invoke-direct/range {v1 .. v7}, Lru/stalker/anomaly/WarHud;->drawKits(Landroid/graphics/Canvas;FFJZ)V

    .line 631
    :cond_7
    :goto_0
    iget-boolean v0, v1, Lru/stalker/anomaly/WarHud;->showBoard:Z

    if-eqz v0, :cond_8

    invoke-direct {p0, v2, v3, p1}, Lru/stalker/anomaly/WarHud;->drawBoard(Landroid/graphics/Canvas;FF)V

    .line 632
    :cond_8
    invoke-direct {p0}, Lru/stalker/anomaly/WarHud;->endVisible()Z

    move-result v0

    if-eqz v0, :cond_9

    move v4, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/WarHud;->drawEnd(Landroid/graphics/Canvas;FFJ)V

    :cond_9
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 518
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/WarHud;->isShowingModal()Z

    move-result p1

    return p1

    .line 519
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 520
    invoke-direct {p0}, Lru/stalker/anomaly/WarHud;->endVisible()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 521
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->endClose:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_1

    iput-boolean v2, p0, Lru/stalker/anomaly/WarHud;->endHidden:Z

    :cond_1
    return v2

    .line 524
    :cond_2
    iget-boolean v1, p0, Lru/stalker/anomaly/WarHud;->showBoard:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    .line 525
    iput-boolean v3, p0, Lru/stalker/anomaly/WarHud;->showBoard:Z

    .line 526
    invoke-virtual {p0}, Lru/stalker/anomaly/WarHud;->invalidate()V

    return v2

    .line 529
    :cond_3
    iget-boolean v1, p0, Lru/stalker/anomaly/WarHud;->kitShown:Z

    if-eqz v1, :cond_5

    move v1, v3

    :goto_0
    const/4 v4, 0x5

    if-ge v1, v4, :cond_5

    .line 531
    iget-object v4, p0, Lru/stalker/anomaly/WarHud;->kitRect:[Landroid/graphics/RectF;

    aget-object v4, v4, v1

    invoke-virtual {v4, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 532
    iput v1, p0, Lru/stalker/anomaly/WarHud;->kit:I

    .line 533
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "kit"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 534
    :try_start_0
    iget-object p1, p0, Lru/stalker/anomaly/WarHud;->engine:Lru/stalker/anomaly/WarHud$Engine;

    invoke-interface {p1, v1}, Lru/stalker/anomaly/WarHud$Engine;->kit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 535
    :catchall_0
    invoke-virtual {p0}, Lru/stalker/anomaly/WarHud;->invalidate()V

    return v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 538
    :cond_5
    iget-object v1, p0, Lru/stalker/anomaly/WarHud;->bar:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 539
    iput-boolean v2, p0, Lru/stalker/anomaly/WarHud;->showBoard:Z

    .line 540
    invoke-virtual {p0}, Lru/stalker/anomaly/WarHud;->invalidate()V

    return v2

    :cond_6
    return v3
.end method

.method start()V
    .locals 2

    .line 180
    iget-boolean v0, p0, Lru/stalker/anomaly/WarHud;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 181
    iput-boolean v0, p0, Lru/stalker/anomaly/WarHud;->running:Z

    .line 182
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->engine:Lru/stalker/anomaly/WarHud$Engine;

    iget v1, p0, Lru/stalker/anomaly/WarHud;->kit:I

    invoke-interface {v0, v1}, Lru/stalker/anomaly/WarHud$Engine;->kit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    :catchall_0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/WarHud;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x0

    .line 187
    iput-boolean v0, p0, Lru/stalker/anomaly/WarHud;->running:Z

    .line 188
    iget-object v0, p0, Lru/stalker/anomaly/WarHud;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/WarHud;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method
